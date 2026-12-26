#!/usr/bin/env node
// Reads the workflow definitions from input/fsh/instances and writes the tables
// of their steps and branchings for the module pages.
//
//   node scripts/pathway-steps.mjs
//
// The IG Publisher shows neither the extension with the data element nor
// relatedAction in the text of a PlanDefinition, so a reader could not see what a
// step needs and produces and what follows it. The tables are in
// input/includes/steps-<module>-<language>.md. They mark an input or output that
// mappings/step-data-elements.csv calls a proposal.
// scripts/bpmn-coverage.test.mjs fails when they are out of date.
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const root = path.join(path.dirname(fileURLToPath(import.meta.url)), "..");
const TEXT = {
  de: {
    head: ["Nr.", "Schritt", "Folgt auf", "Ausführend", "Bedingung oder Hinweis", "Eingaben", "Ausgaben"],
    request: "(Anforderung)",
    requestNote: "(Anforderung): Gemeint ist die Anforderung der Untersuchung oder Leistung, nicht ihr Ergebnis.",
    branchings: "Verzweigungen des Ablaufs:",
    branchingHead: ["Nr.", "Verzweigung", "Auswahl", "Folgt auf", "Ausführend", "Zweige"],
    behavior: { "exactly-one": "genau ein Zweig", all: "alle Zweige gleichzeitig", "one-or-more": "ein oder mehrere Zweige" },
    firstEvent: "genau ein Zweig, nach dem ersten Ereignis",
    from: "aus", messageFrom: "Nachricht aus", messageTo: "Nachricht an", goOn: "weiter mit",
    proposalNote: "\\* Vorschlag aus der Reihenfolge der Schritte. Weder der Katalog noch das BPMN-Modell nennt das Datenelement an dieser Stelle.",
  },
  en: {
    head: ["No.", "Step", "Follows", "Participant", "Condition or remark", "Inputs", "Outputs"],
    request: "(request)",
    requestNote: "(request): this is the request for the examination or service, not its result.",
    branchings: "Branchings of the sequence:",
    branchingHead: ["No.", "Branching", "Selection", "Follows", "Participant", "Branches"],
    behavior: { "exactly-one": "exactly one branch", all: "all branches at the same time", "one-or-more": "one or more branches" },
    firstEvent: "exactly one branch, by the first event",
    from: "from", messageFrom: "message from", messageTo: "message to", goOn: "go on with",
    proposalNote: "\\* Proposal from the order of the steps. Neither the catalogue nor the BPMN model names the data element at this place.",
  },
};

/** Arguments of a RuleSet call. Double brackets protect a text with a comma. */
export function args(call) {
  return [...call.matchAll(/\s*(?:\[\[(.*?)\]\]|([^,]+))(?:,|$)/g)].map((m) => (m[1] ?? m[2]).trim().replace(/^"(.*)"$/s, "$1").replace(/\\"/g, '"'));
}

/** Workflow definitions with their steps and branchings, read from the calls of the RuleSets in pathway-steps.fsh. */
export function readWorkflows(fsh) {
  const out = [];
  const open = (id, de = "", en = "") => ({ id, title: { de, en }, note: { de: "", en: "" }, events: [], next: [], limited: [], messages: [] });
  for (const block of fsh.split(/^(?=Instance: )/m)) {
    if (!/^InstanceOf: MiHUB_PR_Pathway_WorkflowDefinition$/m.test(block)) continue;
    const plan = { id: block.match(/^Instance: (\S+)/)[1], model: null, steps: [], branchings: [] };
    let action; // the step or branching that was opened last
    for (const [, rule, call, target, direction, profile] of block.matchAll(/^\* (?:insert (\w+)\((.*)\)|action\[=\]\.definitionCanonical = ".*?\/(\w+\/[\w-]+)"|action\[=\]\.(input|output)\[=\]\.profile = Canonical\((\w+)\))$/gm)) {
      const a = call === undefined ? [] : args(call);
      if (target) action.definition = target.replace("/", "-");
      else if (profile) action[`${direction}s`].at(-1).profile = profile;
      else if (rule === "BpmnModel") plan.model = a[0];
      else if (rule === "Step") plan.steps.push(action = { ...open(...a), tasks: [], actors: [], inputs: [], outputs: [] });
      else if (rule === "Branching") plan.branchings.push(action = { ...open(a[0], a[2], a[3]), behavior: a[1], actors: [], branches: [] });
      else if (rule === "Branch" || rule === "UnnamedBranch") action.branches.push(open(...a));
      else if (rule === "BpmnTask") action.tasks.push({ model: a[0], id: a[1] });
      else if (rule === "BpmnGateway") action.gateway = { model: a[0], id: a[1] };
      else if (rule === "Actor") action.actors.push({ de: a[1], en: a[2] });
      else if (rule === "DataInput") action.inputs.push({ element: `${a[0]}.${a[1]}`, type: a[2], label: a[3] });
      else if (rule === "DataOutput") action.outputs.push({ element: `${a[0]}.${a[1]}`, type: a[2], label: a[3] });
      else if (rule === "DataRequest") action[`${a[0]}s`].push({ element: `${a[1]}.${a[2]}`, label: a[3], request: true });
      else {
        // The same for a step, a branching and, with a name that starts with Branch, a branch.
        const to = rule.startsWith("Branch") ? action.branches.at(-1) : action; const name = rule.replace(/^Branch/, "");
        if (name === "Note") to.note = { de: a[0], en: a[1] };
        else if (name === "StartEvent" || name === "Event") to.events.push(a[0]);
        else if (name === "SendsTo") to.messages.push(a[0]);
        else if (name === "Before" || name === "BeforeWithin") { to.next.push(a[0]); if (name === "BeforeWithin") to.limited.push(a[0]); }
      }
    }
    out.push(plan);
  }
  return out;
}

export function readInstances() {
  const dir = path.join(root, "input/fsh/instances");
  return fs.readdirSync(dir).filter((f) => f.endsWith(".fsh")).map((f) => fs.readFileSync(path.join(dir, f), "utf8")).join("\n");
}

/** Rows of mappings/step-data-elements.csv, the basis of every input and output that the catalogue does not assign to the step. */
export function readBasis() {
  const [head, ...lines] = fs.readFileSync(path.join(root, "mappings/step-data-elements.csv"), "utf8").trim().split("\n");
  return lines.map((l) => Object.fromEntries(l.split(";").map((v, i) => [head.split(";")[i], v])));
}

/** Lines of a Markdown table. A column that is empty in all rows is left out. */
function grid(head, rows) {
  const used = head.map((_, i) => i).filter((i) => rows.some((r) => r[i]));
  const line = (cells) => `| ${used.map((i) => cells[i]).join(" | ")} |`;
  return [line(head), line(head.map(() => "---")), ...rows.map(line), "{: .grid}"].join("\n");
}

/** Markdown tables of the steps and the branchings in one language. "Follows" holds what comes before: 3 is a step, V2 a branching and V2 (Yes) its branch. */
export function table({ model, steps, branchings = [] }, lang, basis = []) {
  const text = TEXT[lang]; const notes = new Set();
  const proposals = new Set(basis.filter((b) => b.model === model && b.basis === "proposal").map((b) => `${b.step} ${b.direction} ${b.module}.${b.element}`));
  // An element with two profiles has two entries at a step. The table names it once.
  const data = (s, direction) => [...new Set(s[`${direction}s`].map((x) => {
    const proposal = proposals.has(`${s.id} ${direction} ${x.element}`);
    if (x.request) notes.add(text.requestNote);
    if (proposal) notes.add(text.proposalNote);
    return `${x.label}${x.request ? ` ${text.request}` : ""}${proposal ? " \\*" : ""}`;
  }))].join("<br/>");

  const branches = branchings.flatMap((b) => b.branches);
  const number = new Map([
    ...steps.map((s, i) => [s.id, `${i + 1}`]),
    ...branchings.flatMap((b, i) => [[b.id, `V${i + 1}`], ...b.branches.map((x) => [x.id, x.title[lang] ? `V${i + 1} (${x.title[lang]})` : `V${i + 1}`])]),
  ]);
  const list = (word, ids) => (ids.length ? [`${word} ${[...new Set(ids.map((id) => number.get(id)))].join(", ")}`.trim()] : []);
  const from = (key, id) => [...steps, ...branches].filter((x) => x[key].includes(id)).map((x) => x.id);
  const follows = (x) => [...list("", from("next", x.id)), ...list(text.messageFrom, from("messages", x.id))].join(", ");
  const leadsTo = (some) => [...list(text.goOn, some.flatMap((x) => x.next)), ...list(text.messageTo, some.flatMap((x) => x.messages))].join(", ");

  const stepRows = steps.map((s, i) => [
    String(i + 1), s.definition ? `[${s.title[lang]}](${s.definition}.html)` : s.title[lang],
    follows(s), s.actors.map((x) => x[lang]).join("<br/>"), s.note[lang], data(s, "input"), data(s, "output"),
  ]);
  const branchingRows = branchings.map((b) => {
    const byEvent = b.branches.some((x) => x.events.length);
    // Parallel branches without a text differ only in what follows, so they share a line.
    const bare = b.branches.filter((x) => b.behavior === "all" && !x.title[lang] && !x.note[lang]);
    const lines = b.branches.filter((x) => !bare.includes(x)).map((x) => {
      const sender = list(text.from, from("next", x.id)).map((s) => ` (${s})`);
      const on = leadsTo([x]); const next = x.note[lang] ? on.replace(/^./, (c) => c.toUpperCase()) : on;
      return `${x.title[lang] ? `**${x.title[lang]}**${sender.join("")}: ` : ""}${[x.note[lang], next].filter(Boolean).join(" ")}`;
    });
    return [
      number.get(b.id), b.title[lang], byEvent ? text.firstEvent : text.behavior[b.behavior],
      [b.note[lang], follows(b)].filter(Boolean).join(" "), b.actors.map((x) => x[lang]).join("<br/>"), [leadsTo(bare), ...lines].filter(Boolean).join("<br/>"),
    ];
  });
  return [
    grid(text.head, stepRows), ...[...notes].sort(),
    ...(branchings.length ? [text.branchings, grid(text.branchingHead, branchingRows)] : []),
  ].join("\n\n") + "\n";
}

/** File name and content of every table. The module is the third part of the id mihub-pd-<module>-... */
export function tables(fsh, basis = readBasis()) {
  return readWorkflows(fsh).flatMap((plan) => Object.keys(TEXT).map((lang) => [`input/includes/steps-${plan.id.split("-")[2]}-${lang}.md`, table(plan, lang, basis)]));
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  for (const [file, text] of tables(readInstances())) { fs.writeFileSync(path.join(root, file), text); console.log(file); }
}
