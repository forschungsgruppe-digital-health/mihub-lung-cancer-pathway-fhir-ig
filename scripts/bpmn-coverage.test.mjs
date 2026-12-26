import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import test from "node:test";
import { fileURLToPath } from "node:url";
import { tasksOf, toCsv } from "./extract-bpmn-tasks.mjs";
import { args, readInstances, readWorkflows, table, tables } from "./pathway-steps.mjs";

// Compares the workflow definitions with the BPMN models they come from. The
// tasks of the models are in mappings/bpmn-tasks.csv. The steps are read from
// the calls of the RuleSets in input/fsh/rulesets/pathway-steps.fsh.
const root = path.join(path.dirname(fileURLToPath(import.meta.url)), "..");
const [head, ...lines] = fs.readFileSync(path.join(root, "mappings/bpmn-tasks.csv"), "utf8").trim().split("\n");
const tasks = lines.map((l) => Object.fromEntries(l.split(";").map((v, i) => [head.split(";")[i], v])));
const models = new Map();
for (const t of tasks) models.set(t.model, [...(models.get(t.model) ?? []), t]);

// Names that a step does not repeat, with the title it has instead.
const RENAMED = {
  Activity_16dcpgg: "Angebot von Palliativberatung und -versorgung", // spelling mistake in the model
  Task_0piaoow: "Rückmeldung an MASTER Dresden senden", // the model names an e-mail address
};
// The overarching model names only the network as a whole, no participant.
const NETWORK = "Versorgungsnetzwerk Lungenkrebs (CCCN)";

const instances = readInstances();
const workflows = readWorkflows(instances);

const letters = (s) => s.toLowerCase().replace(/[^\p{L}\p{N}]/gu, "");
/** All pairs "a > b" where a lies before b. */
const pairs = (edges) => {
  const next = new Map(); const out = new Set();
  for (const [a, b] of edges) next.set(a, [...(next.get(a) ?? []), b]);
  for (const start of next.keys()) {
    const open = [...next.get(start)]; const seen = new Set();
    while (open.length) { const n = open.pop(); if (!seen.has(n)) { seen.add(n); out.add(`${start} > ${n}`); open.push(...(next.get(n) ?? [])); } }
  }
  return [...out].sort();
};

test("every model has one workflow definition", () => {
  assert.deepEqual(workflows.map((w) => w.model).sort(), [...models.keys()].sort());
});

for (const { model, steps } of workflows) {
  const byId = new Map(models.get(model).map((t) => [t.element_id, t]));

  test(`${model}: every task of the model is in exactly one step`, () => {
    const used = steps.flatMap((s) => s.tasks);
    assert.deepEqual(used.filter((t) => t.model !== model), []);
    assert.deepEqual(used.map((t) => t.id).sort(), [...byId.keys()].sort());
  });

  test(`${model}: title and participants of a step match its tasks`, () => {
    for (const s of steps) {
      const own = s.tasks.map((t) => byId.get(t.id));
      for (const t of own) assert.ok(letters(s.title.de).startsWith(letters(RENAMED[t.element_id] ?? t.name)), `${s.id}: "${s.title.de}" is not "${t.name}"`);
      assert.deepEqual(s.actors.map((x) => x.de).toSorted(), own.map((t) => t.participant).filter((p) => p !== NETWORK).toSorted(), s.id);
    }
  });

  test(`${model}: the steps have the order of the tasks`, () => {
    const step = new Map(steps.flatMap((s) => s.tasks.map((t) => [t.id, s.id])));
    const edges = [...byId.values()].flatMap((t) => t.next.split(" ").filter(Boolean).map((n) => [t.element_id, n]));
    const expected = edges.map((e) => e.map((id) => step.get(id)));
    assert.deepEqual(pairs(steps.flatMap((s) => s.next.map((n) => [s.id, n]))), pairs(expected));
  });

  // A way back has no place in the order of the steps (rule C14). It is text in
  // the description of the step it leaves or of the step it leads to.
  test(`${model}: every way back is in the description of a step`, () => {
    const step = new Map(steps.flatMap((s) => s.tasks.map((t) => [t.id, s])));
    for (const t of byId.values()) {
      for (const target of t.back.split(" ").filter(Boolean)) {
        const both = [step.get(t.element_id), step.get(target)];
        assert.ok(both.some((s) => /Rücksprung|wechselseitig/.test(s.note.de) && /[Rr]eturn|mutual/.test(s.note.en)), `${both.map((s) => s.id).join(" > ")}: no description of the way back`);
      }
    }
  });
}

test("the tables of the module pages are up to date", () => {
  for (const [file, text] of tables(instances)) assert.equal(fs.readFileSync(path.join(root, file), "utf8"), text, `${file}: run node scripts/pathway-steps.mjs`);
});

test("table numbers the steps and names the steps before", () => {
  const step = (id, next) => ({ id, title: { de: id }, note: { de: "" }, actors: [], next, inputs: [], outputs: [] });
  const lines = table({ steps: [step("a", ["b", "c"]), step("b", ["c"]), step("c", [])] }, "de").split("\n");
  assert.deepEqual(lines.slice(0, 5), ["| Nr. | Schritt | Folgt auf |", "| --- | --- | --- |", "| 1 | a |  |", "| 2 | b | 1 |", "| 3 | c | 1, 2 |"]);
});

test("table marks a request and a proposal and explains the marks", () => {
  const steps = [{ id: "a", title: { en: "a" }, note: { en: "" }, actors: [], next: [], inputs: [{ element: "M.x", label: "X" }], outputs: [{ element: "M.y", label: "Y", request: true }, { element: "M.x", label: "X" }] }];
  const basis = [{ model: "m", step: "a", direction: "input", module: "M", element: "x", basis: "proposal" }, { model: "m", step: "a", direction: "output", module: "M", element: "x", basis: "model" }];
  const lines = table({ model: "m", steps }, "en", basis).trimEnd().split("\n");
  assert.equal(lines[2], "| 1 | a | X \\* | Y (request)<br/>X |");
  assert.deepEqual(lines.slice(3).map((l) => l.slice(0, 11)), ["{: .grid}", "", "(request): ", "", "\\* Proposal"]);
  assert.equal(table({ model: "other", steps: [{ ...steps[0], outputs: [] }] }, "en", basis).split("\n").length, 5);
});

test("args splits a call and keeps commas in double brackets", () => {
  assert.deepEqual(args('indication, [["Prüfen (§3, 4)"]], [[Erste Praxis]], <=, 14'), ["indication", "Prüfen (§3, 4)", "Erste Praxis", "<=", "14"]);
});

test("tasksOf skips gateways, follows messages and links and reads names", () => {
  const xml = `<definitions><collaboration><participant id="P1" name="Praxis" processRef="A" /><participant id="P2" name="Radiologie" processRef="B" />
    <messageFlow id="m" sourceRef="t2" targetRef="t3" /></collaboration>
    <process id="A"><laneSet><lane id="l" name="Erst&#10;befunder"><flowNodeRef>t1</flowNodeRef></lane></laneSet>
    <task id="t1" name="A &#38; B"><outgoing>f1</outgoing></task><exclusiveGateway id="g" /><bpmn2:userTask id="t2" name="C" />
    <intermediateThrowEvent id="e1" name="weiter"><linkEventDefinition /></intermediateThrowEvent>
    <intermediateCatchEvent id="e2" name="weiter"><linkEventDefinition /></intermediateCatchEvent>
    <sequenceFlow id="f1" sourceRef="t1" targetRef="g" /><sequenceFlow id="f2" sourceRef="g" targetRef="t2" /><sequenceFlow id="f3" sourceRef="g" targetRef="e1" /><sequenceFlow id="f4" sourceRef="e2" targetRef="t4" />
    <task id="t4" name="D" /></process><process id="B"><callActivity id="t3" name="E" /></process></definitions>`;
  assert.deepEqual(tasksOf(xml), [
    { id: "t1", name: "A & B", participant: "Erst befunder", next: ["t2", "t4"], back: [] },
    { id: "t2", name: "C", participant: "Praxis", next: ["t3"], back: [] },
    { id: "t4", name: "D", participant: "Praxis", next: [], back: [] },
    { id: "t3", name: "E", participant: "Radiologie", next: [], back: [] },
  ]);
});

test("tasksOf goes through a sub-process, stops at an empty pool and separates the ways back", () => {
  const xml = `<definitions><collaboration><participant id="P1" name="Praxis" processRef="A" /><participant id="P2" name="Klinik" />
    <messageFlow id="m1" sourceRef="t1" targetRef="P2" /><messageFlow id="m2" sourceRef="P2" targetRef="t4" /></collaboration>
    <process id="A"><laneSet><lane id="l" name="Labor"><flowNodeRef>sub</flowNodeRef></lane></laneSet>
    <task id="t1" name="A" /><subProcess id="sub" name="S"><startEvent id="s" /><task id="t2" name="B" /><task id="t3" name="C" /><endEvent id="e" />
    <sequenceFlow id="f1" sourceRef="s" targetRef="t2" /><sequenceFlow id="f2" sourceRef="t2" targetRef="t3" /><sequenceFlow id="f3" sourceRef="t3" targetRef="e" /></subProcess>
    <task id="t4" name="D" /><sequenceFlow id="f4" sourceRef="t1" targetRef="sub" /><sequenceFlow id="f5" sourceRef="sub" targetRef="t4" /><sequenceFlow id="f6" sourceRef="t4" targetRef="t1" /></process></definitions>`;
  assert.deepEqual(tasksOf(xml, ["t4 > t1"]), [
    { id: "t1", name: "A", participant: "Praxis", next: ["t2"], back: [] },
    { id: "t2", name: "B", participant: "Labor", next: ["t3"], back: [] },
    { id: "t3", name: "C", participant: "Labor", next: ["t4"], back: [] },
    { id: "t4", name: "D", participant: "Praxis", next: [], back: ["t1"] },
  ]);
  assert.throws(() => tasksOf(xml, ["t2 > t1"]), /t2 > t1/);
});

test("toCsv refuses a field with a separator", () => {
  assert.throws(() => toCsv([{ model: "m", version: "v", id: "t", name: "a;b", participant: "p", next: [], back: [] }]), /separator/);
});
