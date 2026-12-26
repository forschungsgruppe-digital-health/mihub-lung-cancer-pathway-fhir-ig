import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { readBasis, readInstances, readWorkflows } from "./pathway-steps.mjs";

// Inputs and outputs of the pathway steps are data elements of the logical
// models and nothing else. The publisher does not check the fragment of the
// address, so this test does. Each one has a basis: the catalogue names the step
// for the element (mappings/catalogue-steps.csv), or a row of
// mappings/step-data-elements.csv names the place in the BPMN model or calls the
// entry a proposal.
const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const read = (dir) => {
  const abs = path.join(root, "input/fsh", dir);
  return fs.readdirSync(abs).filter((f) => f.endsWith(".fsh")).map((f) => fs.readFileSync(path.join(abs, f), "utf8")).join("\n");
};
const readCsv = (file) => {
  const [head, ...lines] = fs.readFileSync(path.join(root, "mappings", file), "utf8").trim().split("\n");
  return lines.map((l) => Object.fromEntries(l.split(";").map((v, i) => [head.split(";")[i], v])));
};

const models = new Map();
let model;
for (const line of read("logicals").split("\n")) {
  const head = line.match(/^Logical: MiHUB(\w+)DataElements$/);
  if (head) models.set((model = head[1]), new Map());
  const element = line.match(/^\* (\w+) \d+\.\.[\d*]+ \S+ "((?:[^"\\]|\\.)*)"/);
  if (element) models.get(model).set(element[1], element[2]);
}
const instances = readInstances();
const workflows = readWorkflows(instances);
const uses = workflows.flatMap((w) => w.steps.flatMap((s) => ["input", "output"].flatMap((direction) => s[`${direction}s`].map((x) => ({ ...x, model: w.model, step: s.id, tasks: s.tasks.map((t) => t.id), direction })))));
const place = (u) => `${u.model} ${u.step} ${u.direction} ${u.element}`;

// Elements that the catalogue assigns only to an event no step stands next to.
const WITHOUT_STEP = ["lung-cancer-aftercare-pathway Aftercare.screeningProgramEnrolment"];

test("every input and output is a data element of a logical model with the same label", () => {
  assert.ok(uses.length > 0);
  for (const u of uses) {
    const [module, element] = u.element.split(".");
    assert.ok(models.has(module), `no logical model for ${module}`);
    assert.equal(u.label, models.get(module).get(element), place(u));
  }
});

test("no input or output bypasses the RuleSets", () => {
  const raw = read("instances").match(/^\* action\S*\.(input|output)\[\+\].*$/gm);
  assert.equal(raw, null);
  assert.equal(uses.length, instances.match(/^\* insert Data(Input|Output|Request)\(/gm).length);
});

test("an element has the same types at every step, except for a request", () => {
  const found = new Map();
  for (const u of uses.filter((x) => !x.request)) found.set(place(u), { element: u.element, types: [...(found.get(place(u))?.types ?? []), u.type] });
  const types = new Map();
  for (const [at, f] of found) {
    assert.deepEqual(f.types, types.get(f.element) ?? f.types, at);
    types.set(f.element, f.types);
  }
});

test("every step that the catalogue names for an element has it as input or output", () => {
  const steps = new Set(uses.flatMap((u) => u.tasks.map((t) => `${u.model} ${t} ${u.element}`)));
  const inModel = new Set(uses.map((u) => `${u.model} ${u.element}`));
  const tasks = new Set(readCsv("bpmn-tasks.csv").map((t) => `${t.model} ${t.element_id}`));
  for (const r of readCsv("catalogue-steps.csv")) {
    const element = `${r.module}.${r.element}`;
    if (tasks.has(`${r.model} ${r.element_id}`)) assert.ok(steps.has(`${r.model} ${r.element_id} ${element}`), `${r.model} "${r.label}": ${element} is missing`);
    // A decision or an event is no step. Its element belongs to a step next to it.
    else if (!WITHOUT_STEP.includes(`${r.model} ${element}`)) assert.ok(inModel.has(`${r.model} ${element}`), `${r.model} "${r.label}": ${element} is missing`);
  }
});

test("every other input and output has a row with its basis", () => {
  const named = new Set(readCsv("catalogue-steps.csv").map((r) => `${r.model} ${r.element_id} ${r.module}.${r.element}`));
  const rows = readBasis().map((r) => ({ ...r, element: `${r.module}.${r.element}` }));
  const given = new Set(rows.map(place));
  assert.equal(given.size, rows.length, "a row occurs twice");
  for (const u of uses) assert.ok(given.has(place(u)) || u.tasks.some((t) => named.has(`${u.model} ${t} ${u.element}`)), `${place(u)}: no basis`);
  const existing = new Set(uses.map(place));
  for (const r of rows) {
    assert.ok(existing.has(place(r)), `${place(r)}: no such input or output`);
    assert.ok(["catalogue", "model", "proposal"].includes(r.basis), `${place(r)}: basis "${r.basis}"`);
    assert.ok(r.evidence, `${place(r)}: no evidence`);
  }
});
