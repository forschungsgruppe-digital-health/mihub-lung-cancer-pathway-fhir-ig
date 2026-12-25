#!/usr/bin/env node
// Tests the calculation of the questionnaire of the eligibility check: every case
// in tests/questionnaire/smoking-cases.json holds the periods of a person and the
// expected years, pack-years and result of the check of the timeline.
//
//   node scripts/questionnaire-calculation.mjs --validator <validator_cli.jar> --package <package.tgz>
//
// The expressions come from the Questionnaire of the package, so the test needs no
// copy of them. The FHIR validator evaluates them. --home
// sets another home for the package cache, see scripts/negative-examples.mjs.
import { spawnSync } from "node:child_process";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { fileURLToPath } from "node:url";

const FILE = "Questionnaire-mihub-qst-screening-eligibility.json";

/** Answers of one case. A date is "2004" or "2004-12". */
export function response({ check, periods, pauses }, id) {
  const answer = (linkId, value) => ({ linkId, answer: [value] });
  const date = (prefix, text) => {
    if (!text) return [];
    const [year, month] = text.split("-").map(Number);
    return [answer(`${prefix}-year`, { valueInteger: year }), ...(month ? [answer(`${prefix}-month`, { valueInteger: month })] : [])];
  };
  const group = (linkId, [start, end, perDay]) => ({
    linkId,
    item: [...date(`${linkId}.start`, start), ...date(`${linkId}.end`, end), ...(perDay === undefined ? [] : [answer(`${linkId}.cigarettes`, { valueDecimal: perDay })])],
  });
  const smoking = [...periods.map((p) => group("smoking.period", p)), ...pauses.map((p) => group("smoking.interruption", p))];
  return {
    resourceType: "QuestionnaireResponse", id, status: "completed",
    item: [{ linkId: "person", item: [answer("person.check-date", { valueDate: check })] }, ...(smoking.length ? [{ linkId: "smoking", item: smoking }] : [])],
  };
}

/** Expressions of the questionnaire with their variables written out: years, packYears, timeline. */
export function expressions(questionnaire) {
  const part = (extension, url) => extension.find((e) => e.url.endsWith(url));
  const variables = questionnaire.extension.filter((e) => e.url.endsWith("/variable")).map((e) => e.valueExpression);
  // A variable uses only the variables above it.
  const inline = (text) => variables.reduceRight((t, v) => t.replaceAll(`%${v.name}`, `(${v.expression})`), text);
  const item = (linkId, items = questionnaire.item) => items.reduce((hit, i) => hit ?? (i.linkId === linkId ? i : item(linkId, i.item ?? [])), undefined);
  const calculated = (linkId) => inline(part(item(linkId).extension, "/sdc-questionnaire-calculatedExpression").valueExpression.expression);
  return {
    years: calculated("smoking.duration"), packYears: calculated("smoking.pack-years"),
    timeline: inline(part(part(questionnaire.extension, "/targetConstraint").extension, "expression").valueExpression.expression),
  };
}

const KEYS = ["years", "packYears", "timeline"];

/** One expression over some entries of a Bundle. The result has the form "[28;30;true][...]". */
export function combined(parts, entries) {
  const one = (i) => KEYS.map((k) => `(${parts[k].replaceAll("%resource", `%resource.entry[${i}].resource`)}).toString()`).join(" & ';' & ");
  return entries.map((i) => `'[' & ${one(i)} & ']'`).join(" & ");
}

/** Compares the result with the cases. Returns one line for each value that differs. */
export function differences(cases, result) {
  const rows = [...result.matchAll(/\[([^;\]]*);([^;\]]*);([^;\]]*)\]/g)].map((m) => m.slice(1));
  if (rows.length !== cases.length) return [`expected ${cases.length} results, got ${rows.length}`];
  const value = (text) => (text === "" ? null : JSON.parse(text));
  return cases.flatMap((c, i) => KEYS.flatMap((k, j) => (value(rows[i][j]) === c[k] ? [] : [`${c.name}: ${k} is ${rows[i][j] || "empty"}, expected ${c[k]}`])));
}

function main() {
  const root = path.join(path.dirname(fileURLToPath(import.meta.url)), "..");
  const arg = (name) => { const i = process.argv.indexOf(`--${name}`); return i > 0 ? process.argv[i + 1] : undefined; };
  const validator = arg("validator"); const pkg = arg("package"); const home = arg("home");
  if (!validator || !pkg) { console.error("usage: questionnaire-calculation.mjs --validator <jar> --package <package.tgz> [--home <dir>]"); process.exit(2); }

  const tar = spawnSync("tar", ["-xzOf", path.resolve(pkg), `package/${FILE}`], { encoding: "utf8", maxBuffer: 1 << 26 });
  if (tar.status !== 0) { console.error(`error: ${pkg} has no ${FILE}: ${tar.stderr}`); process.exit(1); }
  const cases = JSON.parse(fs.readFileSync(path.join(root, "tests/questionnaire/smoking-cases.json"), "utf8"));
  const file = path.join(fs.mkdtempSync(path.join(os.tmpdir(), "questionnaire-")), "answers.json");
  fs.writeFileSync(file, JSON.stringify({ resourceType: "Bundle", type: "collection", entry: cases.map((c, i) => ({ resource: response(c, `case-${i}`) })) }));

  const parts = expressions(JSON.parse(tar.stdout));
  // Linux allows 128 KiB for one argument. Six cases stay well below.
  const chunks = []; for (let i = 0; i < cases.length; i += 6) chunks.push(cases.slice(i, i + 6).map((_, k) => i + k));
  let output = "";
  for (const entries of chunks) {
    const run = spawnSync("java", [...(home ? [`-Duser.home=${path.resolve(home)}`] : []), "-jar", validator, file, "-version", "4.0.1", "-tx", "n/a", "-fhirpath", combined(parts, entries)], { encoding: "utf8", maxBuffer: 1 << 26 });
    if (run.error) { console.error(`error: ${run.error.message}`); process.exit(1); }
    output += run.stdout;
  }
  const wrong = differences(cases, output);
  if (wrong.length) { console.log(output.slice(-3000)); wrong.forEach((w) => console.error(`FAIL ${w}`)); process.exit(1); }
  console.log(`${cases.length} cases, all results as expected`);
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) main();
