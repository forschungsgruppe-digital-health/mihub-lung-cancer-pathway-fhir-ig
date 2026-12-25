import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import test from "node:test";
import { fileURLToPath } from "node:url";
import { applyCase, issuesByFile, judge } from "./negative-examples.mjs";

const root = path.join(path.dirname(fileURLToPath(import.meta.url)), "..");

test("applyCase changes a copy and refuses an unknown element", () => {
  const example = { code: { text: "x" }, action: [{ id: "a" }] };
  assert.deepEqual(applyCase(example, { remove: ["code"], set: { "action.0.id": "b" } }), { action: [{ id: "b" }] });
  assert.equal(example.action[0].id, "a");
  assert.throws(() => applyCase(example, { remove: ["method"] }), /no element "method"/);
  assert.throws(() => applyCase(example, { set: { "action.1.id": "c" } }), /no element/);
});

test("issuesByFile reads one outcome and a bundle", () => {
  const outcome = (file) => ({ resourceType: "OperationOutcome", extension: [{ url: "http://hl7.org/fhir/StructureDefinition/operationoutcome-file", valueString: `/tmp/${file}` }], issue: [{ severity: "error", details: { text: "t" } }] });
  assert.deepEqual(issuesByFile(outcome("a.json")).get("a.json"), [{ severity: "error", text: "t" }]);
  const both = issuesByFile({ resourceType: "Bundle", entry: [{ resource: outcome("a.json") }, { resource: outcome("b.json") }] });
  assert.deepEqual([...both.keys()], ["a.json", "b.json"]);
  const offline = outcome("c.json");
  offline.issue.push({ severity: "error", details: { text: "'en' was not found [No server available]" } });
  assert.deepEqual(issuesByFile(offline).get("c.json"), [{ severity: "error", text: "t" }]);
});

test("judge accepts the expected issue and nothing else", () => {
  const expect = { severity: "error", text: "method" };
  const error = (text) => ({ severity: "error", text });
  assert.equal(judge([error("Observation.method: minimum required = 1"), { severity: "warning", text: "dom-6" }], expect), null);
  assert.match(judge([], expect), /expected error/);
  assert.match(judge([{ severity: "warning", text: "method" }], expect), /expected error/);
  assert.match(judge([error("method"), error("code")], expect), /unexpected errors/);
  assert.match(judge(undefined, expect), /reports nothing/);
});

test("every profile has a negative example and every invariant is named in a case", () => {
  const cases = JSON.parse(fs.readFileSync(path.join(root, "tests/negative/cases.json"), "utf8"));
  const fsh = (dir) => fs.readdirSync(path.join(root, "input/fsh", dir)).filter((f) => f.endsWith(".fsh")).map((f) => fs.readFileSync(path.join(root, "input/fsh", dir, f), "utf8")).join("\n");
  const profiles = fsh("profiles");
  const instanceOf = Object.fromEntries([...fsh("instances").matchAll(/^Instance: (\S+)\nInstanceOf: (\S+)/gm)].map((m) => [m[1], m[2]]));
  const tested = new Set(cases.map((c) => instanceOf[c.base.replace(/^[A-Za-z]+-/, "")]));
  const names = [...profiles.matchAll(/^Profile: (\S+)/gm)].map((m) => m[1]);
  assert.deepEqual(names.filter((n) => !tested.has(n)), []);
  for (const [, key] of profiles.matchAll(/^Invariant: (\S+)/gm)) assert.ok(cases.some((c) => c.expect.text.includes(key)), key);
});
