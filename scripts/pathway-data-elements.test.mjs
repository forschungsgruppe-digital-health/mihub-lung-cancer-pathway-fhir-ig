import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

// Inputs and outputs of the pathway steps are data elements of the logical
// models and nothing else. The publisher does not check the fragment of the
// address, so this test does.
const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const read = (dir) => {
  const abs = path.join(root, "input/fsh", dir);
  return fs.readdirSync(abs).filter((f) => f.endsWith(".fsh")).map((f) => fs.readFileSync(path.join(abs, f), "utf8")).join("\n");
};

const models = new Map();
let model;
for (const line of read("logicals").split("\n")) {
  const head = line.match(/^Logical: MiHUB(\w+)DataElements$/);
  if (head) models.set((model = head[1]), new Map());
  const element = line.match(/^\* (\w+) \d+\.\.[\d*]+ \S+ "((?:[^"\\]|\\.)*)"/);
  if (element) models.get(model).set(element[1], element[2]);
}
const uses = [...read("instances").matchAll(/^\* insert Data(?:Input|Output)\((\w+), (\w+), \w+, \[\["(.*)"\]\]\)$/gm)];

test("every input and output is a data element of a logical model with the same label", () => {
  assert.ok(uses.length > 0);
  for (const [, module, element, label] of uses) {
    assert.ok(models.has(module), `no logical model for ${module}`);
    assert.equal(models.get(module).get(element), label, `${module}.${element}`);
  }
});

test("no input or output bypasses the RuleSets", () => {
  const raw = read("instances").match(/^\* action\S*\.(input|output)\[\+\].*$/gm);
  assert.equal(raw, null);
});
