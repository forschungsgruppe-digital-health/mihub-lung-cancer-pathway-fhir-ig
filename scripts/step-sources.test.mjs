import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { readInstances, readWorkflows } from "./pathway-steps.mjs";
import { SOURCES, readSources, sourceCalls, sourceTables, workflowFiles } from "./step-sources.mjs";

// The sources of the steps are in mappings/step-sources.csv. The workflow
// definitions and the tables of the module pages are written from it.
const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const read = (file) => fs.readFileSync(path.join(root, file), "utf8");
const rows = readSources();
const name = (r) => `${r.model} ${r.step}: ${r.source} ${r.place}`;

test("every source belongs to a step of a workflow definition and occurs there once", () => {
  const steps = new Set(readWorkflows(readInstances()).flatMap((w) => w.steps.map((s) => `${w.model} ${s.id}`)));
  for (const r of rows) assert.ok(steps.has(`${r.model} ${r.step}`), name(r));
  assert.equal(new Set(rows.map(name)).size, rows.length, "a source occurs twice at a step");
});

test("a recommendation has grade, status and page, and a proposal says what it is about", () => {
  for (const r of rows) {
    assert.ok(r.source in SOURCES, name(r));
    assert.match(r.origin, /^(model|proposal)$/, name(r));
    assert.match(r.status, /^(|reviewed|modified|new|suspended|missing)$/, name(r));
    const recommendation = r.source.startsWith("s3-") && /^\d+\.\d+$/.test(r.place) && r.status !== "missing";
    assert.match(r.grade, recommendation ? /^(A|B|0|[AB]\/[B0]|EK|ST)$/ : /^$/, name(r));
    assert.match(r.page, recommendation ? /^\d+$/ : /^$/, name(r));
    if (r.origin === "proposal" || r.status === "missing") assert.notEqual(r.remark, "", name(r));
  }
});

test("a citation holds one section sign at most", () => {
  for (const r of rows) for (const line of sourceCalls([r])) assert.ok(line.split("§").length <= 2, line);
});

test("a cell of the tables holds one section sign at most", () => {
  for (const [file, text] of sourceTables(readInstances())) for (const cell of text.split("|")) assert.ok(cell.split("§").length <= 2, `${file}: ${cell}`);
});

test("the workflow definitions and the tables are up to date", () => {
  const tables = sourceTables(readInstances());
  for (const [file, text] of [...workflowFiles(), ...tables]) assert.equal(read(file), text, `${file}: run node scripts/step-sources.mjs`);
  const files = fs.readdirSync(path.join(root, "input/includes")).filter((f) => f.startsWith("sources-"));
  assert.deepEqual(files.sort(), tables.map(([file]) => path.basename(file)).sort());
});
