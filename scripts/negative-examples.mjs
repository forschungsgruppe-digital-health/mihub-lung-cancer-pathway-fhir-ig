#!/usr/bin/env node
// Negative examples: every case in tests/negative/cases.json breaks one rule of
// a profile, and the FHIR validator has to report it. A profile that accepts
// everything passes every other check of the build. This one finds it.
//
//   node scripts/negative-examples.mjs --validator <validator_cli.jar> --package <package.tgz>
//
// A case is one change to an example of the package, so the cases follow the
// examples and need no copy of them. Build the guide first, the package is
// output/package.tgz. The examples themselves run along and must have no error. The validator runs without a
// terminology server, because the cases test structure only. --home sets another
// home for the package cache: the validator 6.5.7 clears ~/.fhir/packages when
// the cache has another layout.
import { spawnSync } from "node:child_process";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { fileURLToPath } from "node:url";

/** Applies the change of a case to a copy of the example. Paths use dots. */
export function applyCase(example, { set = {}, remove = [] }) {
  const out = structuredClone(example);
  const parent = (dotted, isNew = false) => {
    const keys = dotted.split("."); const last = keys.pop();
    const node = keys.reduce((n, k) => n?.[k], out);
    if (!node || (!isNew && !(last in node))) throw new Error(`the example has no element "${dotted}"`);
    return [node, last];
  };
  for (const p of remove) { const [node, key] = parent(p); delete node[key]; }
  for (const [p, value] of Object.entries(set)) { const [node, key] = parent(p, true); node[key] = value; }
  return out;
}

// The validator cannot look up some codes without a terminology server, for
// example the language code of a translation. It reports them as errors and
// names the reason. The build with a terminology server checks these codes.
const NO_SERVER = "No server available";

/** Issues by file name from the output of the validator: a Bundle, or one OperationOutcome. */
export function issuesByFile(output) {
  const outcomes = output.resourceType === "Bundle" ? output.entry.map((e) => e.resource) : [output];
  return new Map(outcomes.map((o) => {
    const file = o.extension?.find((e) => e.url.endsWith("/operationoutcome-file"))?.valueString ?? "";
    return [path.basename(file), (o.issue ?? []).map((i) => ({ severity: i.severity, text: i.details?.text ?? i.diagnostics ?? "" })).filter((i) => !i.text.includes(NO_SERVER))];
  }));
}

/** Returns what is wrong with a case, or null. A case breaks one rule: any other error is wrong too. */
export function judge(issues, expect) {
  if (!issues) return "the validator reports nothing about it";
  const hit = (i) => i.severity === expect.severity && i.text.includes(expect.text);
  if (!issues.some(hit)) return `expected ${expect.severity} "${expect.text}", got ${JSON.stringify(issues.filter((i) => i.severity === "error").map((i) => i.text))}`;
  const other = issues.filter((i) => ["error", "fatal"].includes(i.severity) && !hit(i));
  return other.length ? `unexpected errors: ${JSON.stringify(other.map((i) => i.text))}` : null;
}

function main() {
  const root = path.join(path.dirname(fileURLToPath(import.meta.url)), "..");
  const arg = (name) => { const i = process.argv.indexOf(`--${name}`); return i > 0 ? process.argv[i + 1] : undefined; };
  const validator = arg("validator"); const pkg = arg("package"); const home = arg("home");
  if (!validator || !pkg) { console.error("usage: negative-examples.mjs --validator <jar> --package <package.tgz> [--home <dir>]"); process.exit(2); }

  const cases = JSON.parse(fs.readFileSync(path.join(root, "tests/negative/cases.json"), "utf8"));
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "negative-"));
  const tar = spawnSync("tar", ["-xzf", path.resolve(pkg), "-C", dir], { encoding: "utf8" });
  if (tar.status !== 0) { console.error(`error: cannot unpack ${pkg}: ${tar.stderr}`); process.exit(1); }
  const example = (base) => {
    const file = ["package/examples", "package"].map((d) => path.join(dir, d, `${base}.json`)).find((f) => fs.existsSync(f));
    if (!file) throw new Error(`${pkg} has no example ${base}`);
    return JSON.parse(fs.readFileSync(file, "utf8"));
  };
  const write = (file, json) => { fs.writeFileSync(path.join(dir, file), JSON.stringify(json, null, 2)); return path.join(dir, file); };
  const bases = [...new Set(cases.map((c) => c.base))];
  const files = [
    ...bases.map((b) => write(`original-${b}.json`, example(b))),
    ...cases.map((c, i) => write(`case-${i}.json`, applyCase(example(c.base), c))),
  ];
  const report = path.join(dir, "report.json");
  const run = spawnSync("java", [...(home ? [`-Duser.home=${path.resolve(home)}`] : []), "-Xmx4g", "-jar", validator, ...files, "-version", "4.0.1", "-ig", pkg, "-tx", "n/a", "-output", report], { encoding: "utf8", maxBuffer: 1 << 28 });
  if (!fs.existsSync(report)) { console.error(`${run.stdout ?? ""}\n${run.stderr ?? ""}\nerror: the validator wrote no report`); process.exit(1); }

  const issues = issuesByFile(JSON.parse(fs.readFileSync(report, "utf8")));
  let failed = 0;
  const say = (name, problem) => { if (problem) failed += 1; console.log(`${problem ? "FAIL" : "ok  "} ${name}${problem ? `: ${problem}` : ""}`); };
  for (const b of bases) {
    const errors = (issues.get(`original-${b}.json`) ?? [{ severity: "error", text: "no report" }]).filter((i) => ["error", "fatal"].includes(i.severity));
    say(`${b} is valid`, errors.length ? JSON.stringify(errors.map((e) => e.text)) : null);
  }
  cases.forEach((c, i) => say(c.name, judge(issues.get(`case-${i}.json`), c.expect)));
  console.log(`${cases.length} negative examples and ${bases.length} originals, ${failed} failed`);
  process.exit(failed ? 1 : 0);
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) main();
