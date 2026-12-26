import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import test from "node:test";
import { fileURLToPath } from "node:url";
import { readInstances, readWorkflows } from "./pathway-steps.mjs";

// The module pages have a table of data element, profile and example. It says which
// profile holds which data element. These tests compare it with the profiles, the
// examples and the steps of the workflow definitions.
const root = path.join(path.dirname(fileURLToPath(import.meta.url)), "..");
const read = (file) => fs.readFileSync(path.join(root, file), "utf8");
const fsh = (dir) => fs.readdirSync(path.join(root, "input/fsh", dir)).filter((f) => f.endsWith(".fsh")).map((f) => read(`input/fsh/${dir}/${f}`)).join("\n");
const profiles = new Map([...fsh("profiles").matchAll(/^Profile: (\S+)\nParent: .*\nId: (\S+)$/gm)].map((m) => [m[2], m[1]]));
const examples = new Map([...fsh("instances").matchAll(/^Instance: (\S+)\nInstanceOf: (\S+)$/gm)].map((m) => [m[1], m[2]]));
const elements = new Set([...fsh("logicals").matchAll(/^\* (\w+) \d+\.\.[\d*]+ /gm)].map((m) => m[1]));

const PAGES = { de: "input/pagecontent", en: "input/translations/en/pagecontent" };
const rows = (dir) => fs.readdirSync(path.join(root, dir)).filter((f) => f.startsWith("module-")).flatMap((page) =>
  [...read(`${dir}/${page}`).matchAll(/^\| (`\w+`(?:, `\w+`)*) \| \[[^\]]+\]\(StructureDefinition-([\w-]+)\.html\) \| \[[^\]]+\]\([A-Za-z]+-([\w-]+)\.html\) \|$/gm)]
    .map((m) => ({ page, elements: m[1].replaceAll("`", "").split(", "), profile: m[2], example: m[3] })));
const table = rows(PAGES.de);

test("the tables of the module pages name existing elements, profiles and examples", () => {
  assert.ok(table.length > 0);
  for (const r of table) {
    for (const e of r.elements) assert.ok(elements.has(e), `${r.page}: no data element ${e}`);
    assert.ok(profiles.has(r.profile), `${r.page}: no profile ${r.profile}`);
    assert.equal(examples.get(r.example), profiles.get(r.profile), `${r.page}: ${r.example} is no example of ${r.profile}`);
  }
  assert.deepEqual(rows(PAGES.en), table);
});

test("every input and output of a step names the profiles of its data element", () => {
  const expected = new Map();
  for (const r of table) for (const e of r.elements) expected.set(e, [...(expected.get(e) ?? []), profiles.get(r.profile)]);
  for (const w of readWorkflows(readInstances())) for (const s of w.steps) for (const direction of ["inputs", "outputs"]) {
    const found = new Map();
    for (const x of s[direction].filter((d) => !d.request)) { const e = x.element.split(".")[1]; found.set(e, [...(found.get(e) ?? []), x.profile]); }
    for (const [e, names] of found) assert.deepEqual(names, expected.get(e) ?? [undefined], `${w.id} ${s.id} ${direction} ${e}`);
  }
});

test("the page on the profiles lists every profile in both languages", () => {
  for (const dir of Object.values(PAGES)) {
    const text = read(`${dir}/profiles.md`);
    assert.deepEqual([...profiles.keys()].filter((id) => !text.includes(`(StructureDefinition-${id}.html)`)), [], dir);
  }
});
