import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import test from "node:test";
import { fileURLToPath } from "node:url";
import { elementsOf, toCsv } from "./extract-bpmn-tasks.mjs";
import { args, readInstances, readWorkflows, table, tables } from "./pathway-steps.mjs";

// Compares the workflow definitions with the BPMN models they come from. The
// tasks of the models are in mappings/bpmn-tasks.csv, the ways out of their
// gateways and their start events in mappings/bpmn-branches.csv. The steps and
// branchings are read from the calls of the RuleSets in
// input/fsh/rulesets/pathway-steps.fsh.
const root = path.join(path.dirname(fileURLToPath(import.meta.url)), "..");
const LISTS = ["next", "message", "back"];
const read = (file) => {
  const [head, ...lines] = fs.readFileSync(path.join(root, "mappings", file), "utf8").trim().split("\n").map((l) => l.split(";"));
  return lines.map((l) => Object.fromEntries(l.map((v, i) => [head[i], LISTS.includes(head[i]) ? v.split(" ").filter(Boolean) : v])));
};
const tasks = read("bpmn-tasks.csv"); const branches = read("bpmn-branches.csv");

// Names that a step does not repeat, with the title it has instead.
const RENAMED = {
  Activity_16dcpgg: "Angebot von Palliativberatung und -versorgung", // spelling mistake in the model
  Task_0piaoow: "Rückmeldung an MASTER Dresden senden", // the model names an e-mail address
};
// The overarching model names only the network as a whole, no participant.
const NETWORK = "Versorgungsnetzwerk Lungenkrebs (CCCN)";
// What a branching selects after a gateway, and its title where the gateway has no name.
const GATEWAYS = {
  exclusive: ["exactly-one", "Verzweigung ohne Beschriftung im Modell"],
  "event-based": ["exactly-one", "Warten auf eines von mehreren Ereignissen"],
  parallel: ["all", "Parallele Zweige"],
  inclusive: ["one-or-more", "Ein oder mehrere Zweige"],
};
// A branch without a label in the model, next to one with a label.
const NO_LABEL = "(im Modell ohne Beschriftung)";

const instances = readInstances();
const workflows = readWorkflows(instances);

const letters = (s) => s.toLowerCase().replace(/</g, "unter").replace(/≥|>=/g, "mindestens").replace(/[^\p{L}\p{N}]/gu, "");
const unique = (list) => [...new Set(list)].sort();

test("every model has one workflow definition", () => {
  assert.deepEqual(workflows.map((w) => w.model).sort(), unique(tasks.map((t) => t.model)));
});

for (const { model, steps, branchings } of workflows) {
  const own = (rows) => rows.filter((r) => r.model === model);
  const byId = new Map(own(tasks).map((t) => [t.element_id, t]));
  const starts = own(branches).filter((b) => b.kind === "start");
  const waysOut = Map.groupBy(own(branches).filter((b) => b.kind !== "start"), (b) => b.element_id);

  // The step, branching or branch that stands for an element of the model.
  const actions = new Map([
    ...steps.flatMap((s) => s.tasks.map((t) => [t.id, s.id])),
    ...branchings.flatMap((b) => [[b.gateway.id, b.id], ...b.branches.flatMap((x) => x.events.map((e) => [e, x.id]))]),
  ]);
  // The ways out of a gateway that all lead to one step are no branches.
  for (const [id, ways] of waysOut) {
    const targets = unique(ways.flatMap((w) => LISTS.flatMap((l) => w[l])).map((t) => actions.get(t)));
    if (targets.length === 1 && ways.every((w) => !w.end)) { actions.set(id, targets[0]); waysOut.delete(id); }
  }
  const actionsOf = (elements, not = []) => unique(elements.map((e) => actions.get(e) ?? `no action for ${e}`)).filter((a) => !not.includes(a));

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

  test(`${model}: every gateway with several ways out is one branching`, () => {
    assert.deepEqual(branchings.filter((b) => b.gateway.model !== model), []);
    assert.deepEqual(branchings.map((b) => b.gateway.id).sort(), [...waysOut.keys()].sort());
  });

  test(`${model}: a branching matches its gateway`, () => {
    for (const b of branchings) {
      const ways = waysOut.get(b.gateway.id); const [{ kind, name, participant }] = ways;
      const [behavior, title] = GATEWAYS[kind];
      assert.equal(b.behavior, behavior, b.id);
      assert.equal(letters(b.title.de), letters(name || title), b.id);
      assert.deepEqual(b.actors.map((x) => x.de), [participant].filter((p) => p !== NETWORK), b.id);
      // An end is text: "Ende: " and the name of the event, or the name alone if it
      // begins with that word. So is a way back, because rule C14 forbids cycles.
      const expected = ways.map((w) => [letters(w.label), w.event, actionsOf(w.next), actionsOf(w.message), letters(w.end).replace(/^(ende)?(?=.)/, "ende") || (w.back.length ? "back" : "")]);
      const found = b.branches.map((x) => [
        x.title.de.endsWith(NO_LABEL) ? "" : letters(x.title.de), x.events.join(" "), unique(x.next), unique(x.messages),
        x.note.de.startsWith("Rücksprung: ") && x.note.en.startsWith("Return: ") ? "back" : letters(x.note.de),
      ]);
      assert.deepEqual(found.map(String).sort(), expected.map(String).sort(), b.id);
    }
  });

  test(`${model}: the steps have the order of the tasks`, () => {
    const next = new Map([...steps, ...branchings.flatMap((b) => [{ id: b.id, next: b.branches.map((x) => x.id) }, ...b.branches])].map((x) => [x.id, x.next]));
    const reaches = (from, to) => next.get(from).some((n) => n === to || reaches(n, to));
    for (const s of steps) {
      const own = s.tasks.map((t) => byId.get(t.id));
      const expected = actionsOf(own.flatMap((t) => t.next), [s.id]);
      // A time limit can span several steps. Without it the order has to be the same.
      const spanning = s.limited.filter((n) => !expected.includes(n));
      for (const n of spanning) assert.ok(expected.some((e) => e === n || reaches(e, n)), `${s.id}: ${n} does not follow`);
      assert.deepEqual(unique(s.next.filter((n) => !spanning.includes(n))), expected, s.id);
      assert.deepEqual(unique(s.messages), actionsOf(own.flatMap((t) => t.message), [s.id, ...expected]), s.id);
    }
  });

  test(`${model}: every start event is at the action that it starts`, () => {
    const found = [...steps, ...branchings].flatMap((a) => a.events.map((e) => `${e} > ${a.id}`));
    assert.deepEqual(found.sort(), starts.flatMap((s) => actionsOf(s.next).map((a) => `${s.element_id} > ${a}`)).sort());
  });

  // The way back of a task is in the description of the step it leaves or of the
  // one it leads to. If it leads to a gateway, that is the step it leaves.
  test(`${model}: every way back of a task is in the description of a step`, () => {
    for (const t of byId.values()) {
      for (const target of t.back) {
        const both = steps.filter((s) => [actions.get(t.element_id), actions.get(target)].includes(s.id));
        assert.ok(both.some((s) => /Rücksprung|wechselseitig/.test(s.note.de) && /[Rr]eturn|mutual/.test(s.note.en)), `${both.map((s) => s.id).join(" > ")}: no description of the way back`);
      }
    }
  });
}

test("the tables of the module pages are up to date", () => {
  for (const [file, text] of tables(instances)) assert.equal(fs.readFileSync(path.join(root, file), "utf8"), text, `${file}: run node scripts/pathway-steps.mjs`);
});

test("table numbers the steps and names the steps before", () => {
  const step = (id, next, messages = []) => ({ id, title: { de: id }, note: { de: "" }, actors: [], next, messages, inputs: [], outputs: [] });
  const lines = table({ steps: [step("a", ["b", "c"]), step("b", ["c"]), step("c", [])] }, "de").split("\n");
  assert.deepEqual(lines.slice(0, 5), ["| Nr. | Schritt | Folgt auf |", "| --- | --- | --- |", "| 1 | a |  |", "| 2 | b | 1 |", "| 3 | c | 1, 2 |"]);
  assert.equal(table({ steps: [step("a", ["c"]), step("b", [], ["c"]), step("c", [])] }, "de").split("\n")[4], "| 3 | c | 1, Nachricht aus 2 |");
});

test("table numbers the branchings and tells what follows their branches", () => {
  const action = (id, en = "", more = {}) => ({ id, title: { en }, note: { en: "" }, actors: [], events: [], next: [], messages: [], inputs: [], outputs: [], ...more });
  const branchings = [
    action("q", "Ill?", { behavior: "exactly-one", note: { en: "Start: x." }, branches: [action("q-yes", "Yes", { next: ["p"] }), action("q-no", "No", { note: { en: "End: sent." }, next: ["w-e"], messages: ["b"] })] }),
    action("p", "Parallel", { behavior: "all", branches: [action("p-1", "", { next: ["a"] }), action("p-2", "", { next: ["b"] }), action("p-3", "", { note: { en: "End: x." } })] }),
    action("w", "Wait", { behavior: "exactly-one", branches: [action("w-e", "Answer", { events: ["e"], next: ["a"] }), action("w-f", "", { events: ["f"], next: ["b"] })] }),
  ];
  const lines = table({ steps: [action("a", "A", { next: ["w"] }), action("b", "B")], branchings }, "en").split("\n");
  assert.deepEqual(lines.slice(2, 4), ["| 1 | A | V2, V3 (Answer) |", "| 2 | B | V2, V3, message from V1 (No) |"]);
  assert.deepEqual(lines.slice(10, 13), [
    "| V1 | Ill? | exactly one branch | Start: x. | **Yes**: go on with V2<br/>**No**: End: sent. Go on with V3 (Answer), message to 2 |",
    "| V2 | Parallel | all branches at the same time | V1 (Yes) | go on with 1, 2<br/>End: x. |",
    "| V3 | Wait | exactly one branch, by the first event | 1 | **Answer** (from V1 (No)): go on with 1<br/>go on with 2 |",
  ]);
});

test("table marks a request and a proposal and explains the marks", () => {
  const steps = [{ id: "a", title: { en: "a" }, note: { en: "" }, actors: [], next: [], messages: [], inputs: [{ element: "M.x", label: "X" }], outputs: [{ element: "M.y", label: "Y", request: true }, { element: "M.x", label: "X" }] }];
  const basis = [{ model: "m", step: "a", direction: "input", module: "M", element: "x", basis: "proposal" }, { model: "m", step: "a", direction: "output", module: "M", element: "x", basis: "model" }];
  const lines = table({ model: "m", steps }, "en", basis).trimEnd().split("\n");
  assert.equal(lines[2], "| 1 | a | X \\* | Y (request)<br/>X |");
  assert.deepEqual(lines.slice(3).map((l) => l.slice(0, 11)), ["{: .grid}", "", "(request): ", "", "\\* Proposal"]);
  assert.equal(table({ model: "other", steps: [{ ...steps[0], outputs: [] }] }, "en", basis).split("\n").length, 5);
});

test("args splits a call and keeps commas in double brackets", () => {
  assert.deepEqual(args('indication, [["Prüfen (§3, 4)"]], [[Erste Praxis]], <=, 14'), ["indication", "Prüfen (§3, 4)", "Erste Praxis", "<=", "14"]);
});

const row = (id, name, participant, { next = [], message = [], back = [] } = {}) => ({ id, name, participant, next, message, back });
const branch = (id, kind, name, participant, { label = "", event = "", next = [], message = [], back = [], end = "" }) => ({ id, kind, name, participant, label, event, next, message, back, end });

test("elementsOf follows messages and links and reads names", () => {
  const xml = `<definitions><collaboration><participant id="P1" name="Praxis" processRef="A" /><participant id="P2" name="Radiologie" processRef="B" />
    <messageFlow id="m" sourceRef="t2" targetRef="t3" /></collaboration>
    <process id="A"><laneSet><lane id="l" name="Erst&#10;befunder"><flowNodeRef>t1</flowNodeRef></lane></laneSet>
    <task id="t1" name="A &#38; B"><outgoing>f1</outgoing></task><exclusiveGateway id="g" name="Frage" /><bpmn2:userTask id="t2" name="C" />
    <intermediateThrowEvent id="e1" name="weiter"><linkEventDefinition /></intermediateThrowEvent>
    <intermediateCatchEvent id="e2" name="weiter"><linkEventDefinition /></intermediateCatchEvent>
    <sequenceFlow id="f1" sourceRef="t1" targetRef="g" /><sequenceFlow id="f2" name="ja" sourceRef="g" targetRef="t2" /><sequenceFlow id="f3" sourceRef="g" targetRef="e1" /><sequenceFlow id="f4" sourceRef="e2" targetRef="t4" />
    <task id="t4" name="D" /></process><process id="B"><callActivity id="t3" name="E" /></process></definitions>`;
  assert.deepEqual(elementsOf(xml), {
    tasks: [row("t1", "A & B", "Erst befunder", { next: ["g"] }), row("t2", "C", "Praxis", { next: ["t3"] }), row("t4", "D", "Praxis"), row("t3", "E", "Radiologie")],
    branches: [branch("g", "exclusive", "Frage", "Praxis", { label: "ja", next: ["t2"] }), branch("g", "exclusive", "Frage", "Praxis", { next: ["t4"] })],
    starts: [],
  });
});

test("elementsOf goes through a sub-process, stops at an empty pool and separates the ways back", () => {
  const xml = `<definitions><collaboration><participant id="P1" name="Praxis" processRef="A" /><participant id="P2" name="Klinik" />
    <messageFlow id="m1" sourceRef="t1" targetRef="P2" /><messageFlow id="m2" sourceRef="P2" targetRef="t4" /></collaboration>
    <process id="A"><laneSet><lane id="l" name="Labor"><flowNodeRef>sub</flowNodeRef></lane></laneSet>
    <task id="t1" name="A" /><subProcess id="sub" name="S"><startEvent id="s" /><task id="t2" name="B" /><task id="t3" name="C" /><endEvent id="e" />
    <sequenceFlow id="f1" sourceRef="s" targetRef="t2" /><sequenceFlow id="f2" sourceRef="t2" targetRef="t3" /><sequenceFlow id="f3" sourceRef="t3" targetRef="e" /></subProcess>
    <task id="t4" name="D" /><sequenceFlow id="f4" sourceRef="t1" targetRef="sub" /><sequenceFlow id="f5" sourceRef="sub" targetRef="t4" /><sequenceFlow id="f6" sourceRef="t4" targetRef="t1" /></process></definitions>`;
  assert.deepEqual(elementsOf(xml, ["t4 > t1"]), {
    tasks: [row("t1", "A", "Praxis", { next: ["t2"] }), row("t2", "B", "Labor", { next: ["t3"] }), row("t3", "C", "Labor", { next: ["t4"] }), row("t4", "D", "Praxis", { back: ["t1"] })],
    branches: [], starts: [],
  });
  assert.throws(() => elementsOf(xml, ["t2 > t1"]), /t2 > t1/);
});

test("elementsOf reads start events, joins, ends, awaited events and messages to a running task", () => {
  const xml = `<definitions><collaboration><participant id="P1" name="Patient:in" processRef="A" /><participant id="P2" name="Praxis" processRef="B" />
    <messageFlow id="m1" sourceRef="t1" targetRef="s2" /><messageFlow id="m2" sourceRef="t2" targetRef="e1" /><messageFlow id="m3" sourceRef="t2" targetRef="t1" /></collaboration>
    <process id="A"><startEvent id="s1" name="Symptome" /><task id="t1" name="A" /><eventBasedGateway id="g1" />
    <intermediateCatchEvent id="e1" name="Antwort" /><intermediateCatchEvent id="e2" name="Frist" /><endEvent id="x1" name="Fertig" />
    <sequenceFlow id="f1" sourceRef="s1" targetRef="t1" /><sequenceFlow id="f2" sourceRef="t1" targetRef="g1" /><sequenceFlow id="f3" sourceRef="g1" targetRef="e1" /><sequenceFlow id="f4" sourceRef="g1" targetRef="e2" />
    <sequenceFlow id="f5" sourceRef="e1" targetRef="x1" /><sequenceFlow id="f6" sourceRef="e2" targetRef="t1" /></process>
    <process id="B"><startEvent id="s2" name="Anfrage" /><parallelGateway id="g2" /><task id="t2" name="B" /><task id="t3" name="C" /><parallelGateway id="g3" /><task id="t4" name="D" />
    <sequenceFlow id="f7" sourceRef="s2" targetRef="g2" /><sequenceFlow id="f8" sourceRef="g2" targetRef="t2" /><sequenceFlow id="f9" sourceRef="g2" targetRef="t3" />
    <sequenceFlow id="f10" sourceRef="t2" targetRef="g3" /><sequenceFlow id="f11" sourceRef="t3" targetRef="g3" /><sequenceFlow id="f12" sourceRef="g3" targetRef="t4" /></process></definitions>`;
  assert.deepEqual(elementsOf(xml, ["e2 > t1"]), {
    tasks: [
      row("t1", "A", "Patient:in", { next: ["g1", "g2"] }), row("t2", "B", "Praxis", { next: ["e1", "t4"], message: ["t1"] }),
      row("t3", "C", "Praxis", { next: ["t4"] }), row("t4", "D", "Praxis"),
    ],
    branches: [
      branch("g1", "event-based", "", "Patient:in", { label: "Antwort", event: "e1", end: "Fertig" }), branch("g1", "event-based", "", "Patient:in", { label: "Frist", event: "e2", back: ["t1"] }),
      branch("g2", "parallel", "", "Praxis", { next: ["t2"] }), branch("g2", "parallel", "", "Praxis", { next: ["t3"] }),
    ],
    starts: [branch("s1", "start", "Symptome", "Patient:in", { next: ["t1"] })],
  });
});

test("toCsv refuses a field with a separator", () => {
  assert.throws(() => toCsv([{ id: "t", name: "a;b", next: [] }]), /separator/);
  assert.equal(toCsv([{ id: "t", name: "a", next: ["b", "c"] }]), "element_id;name;next\nt;a;b c\n");
});
