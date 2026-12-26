import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import test from "node:test";
import { fileURLToPath } from "node:url";
import { readInstances, readWorkflows } from "./pathway-steps.mjs";
import { combined, differences, expressions, response } from "./questionnaire-calculation.mjs";

const root = path.join(path.dirname(fileURLToPath(import.meta.url)), "..");
const read = (file) => fs.readFileSync(path.join(root, file), "utf8");
const elements = new Set([...read("input/fsh/logicals/screening.fsh").matchAll(/^\* (\w+) \d+\.\.[\d*]+ /gm)].map((m) => m[1]));
const asked = new Set([...read("input/fsh/instances/screening-questionnaire.fsh").matchAll(/^\s*\* insert ScreeningElement\((\w+)\)$/gm)].map((m) => m[1]));

test("every question refers to a data element of the logical model", () => {
  assert.ok(asked.size > 0);
  assert.deepEqual([...asked].filter((e) => !elements.has(e)), []);
});

// The episode is a record of the system and no answer. The consent to the use of the
// data is an open point of the page module-screening.md.
const notAsked = ["screeningEpisode", "screeningDataUseConsent"];

test("the questionnaire asks for every output of the steps it belongs to", () => {
  const { steps } = readWorkflows(readInstances()).find((p) => p.id === "mihub-pd-screening-workflow");
  const missing = new Set();
  for (const id of ["eligibility", "counselling", "smoking-cessation", "result-consent"]) {
    const { outputs } = steps.find((s) => s.id === id);
    assert.ok(outputs.length > 0, id);
    for (const { element } of outputs) if (!asked.has(element.split(".")[1])) missing.add(element.split(".")[1]);
  }
  assert.deepEqual([...missing], notAsked);
});

const calculated = (expression) => [{ url: "http://x/sdc-questionnaire-calculatedExpression", valueExpression: { expression } }];
const questionnaire = {
  extension: [
    { url: "http://x/variable", valueExpression: { name: "a", expression: "%resource.id" } },
    { url: "http://x/variable", valueExpression: { name: "b", expression: "%a + 1" } },
    { url: "http://x/targetConstraint", extension: [{ url: "expression", valueExpression: { expression: "%b = 1" } }] },
  ],
  item: [{ linkId: "smoking", item: [{ linkId: "smoking.duration", extension: calculated("%b * 2") }, { linkId: "smoking.pack-years", extension: calculated("%a") }] }],
};

test("expressions writes out variables that use other variables", () => {
  assert.deepEqual(expressions(questionnaire), { years: "((%resource.id) + 1) * 2", packYears: "(%resource.id)", timeline: "((%resource.id) + 1) = 1" });
  assert.match(combined(expressions(questionnaire), [3]), /^'\[' & \(\(\(%resource\.entry\[3\]\.resource\.id\)/);
});

test("differences names every value that is wrong", () => {
  const cases = [{ name: "x", years: 28, packYears: 30, timeline: true }, { name: "y", years: null, packYears: null, timeline: true }];
  assert.deepEqual(differences(cases, "log\n[28;30.0;true][;;true]"), []);
  assert.deepEqual(differences(cases, "[28;31;true][0;;false]"), ["x: packYears is 31, expected 30", "y: years is 0, expected null", "y: timeline is false, expected true"]);
  assert.deepEqual(differences(cases, "[28;30;true]"), ["expected 2 results, got 1"]);
});

test("response states the month only when the case has one", () => {
  const { item } = response({ check: "2026-11-02", periods: [["1990-03", null, 20]], pauses: [["2005", "2007"]] }, "c");
  assert.deepEqual(item[1].item.map((g) => g.item.map((i) => [i.linkId, Object.values(i.answer[0])[0]])), [
    [["smoking.period.start-year", 1990], ["smoking.period.start-month", 3], ["smoking.period.cigarettes", 20]],
    [["smoking.interruption.start-year", 2005], ["smoking.interruption.end-year", 2007]],
  ]);
});
