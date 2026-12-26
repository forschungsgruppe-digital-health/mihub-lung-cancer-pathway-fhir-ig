#!/usr/bin/env node
// Reads the workflow definitions from input/fsh/instances and writes the tables
// of their steps for the module pages.
//
//   node scripts/pathway-steps.mjs
//
// The IG Publisher does not show the extension with the data element in the
// text of a PlanDefinition, so a reader could not see what a step needs and
// produces. The tables are in input/includes/steps-<module>-<language>.md. They
// mark an input or output that mappings/step-data-elements.csv calls a proposal.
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
    proposalNote: "\\* Vorschlag aus der Reihenfolge der Schritte. Weder der Katalog noch das BPMN-Modell nennt das Datenelement an dieser Stelle.",
  },
  en: {
    head: ["No.", "Step", "Follows", "Participant", "Condition or remark", "Inputs", "Outputs"],
    request: "(request)",
    requestNote: "(request): this is the request for the examination or service, not its result.",
    proposalNote: "\\* Proposal from the order of the steps. Neither the catalogue nor the BPMN model names the data element at this place.",
  },
};

/** Arguments of a RuleSet call. Double brackets protect a text with a comma. */
export function args(call) {
  return [...call.matchAll(/\s*(?:\[\[(.*?)\]\]|([^,]+))(?:,|$)/g)].map((m) => (m[1] ?? m[2]).trim().replace(/^"(.*)"$/s, "$1").replace(/\\"/g, '"'));
}

/** Workflow definitions with their steps, read from the calls of the RuleSets in pathway-steps.fsh. */
export function readWorkflows(fsh) {
  const out = [];
  for (const block of fsh.split(/^(?=Instance: )/m)) {
    if (!/^InstanceOf: MiHUB_PR_Pathway_WorkflowDefinition$/m.test(block)) continue;
    const plan = { id: block.match(/^Instance: (\S+)/)[1], model: null, steps: [] };
    for (const [, rule, call, target] of block.matchAll(/^\* (?:insert (\w+)\((.*)\)|action\[=\]\.definitionCanonical = ".*?\/(\w+\/[\w-]+)")$/gm)) {
      const a = call === undefined ? [] : args(call); const step = plan.steps.at(-1);
      if (target) step.definition = target.replace("/", "-");
      else if (rule === "BpmnModel") plan.model = a[0];
      else if (rule === "Step") plan.steps.push({ id: a[0], title: { de: a[1], en: a[2] }, note: { de: "", en: "" }, tasks: [], actors: [], next: [], inputs: [], outputs: [] });
      else if (rule === "Note") step.note = { de: a[0], en: a[1] };
      else if (rule === "BpmnTask") step.tasks.push({ model: a[0], id: a[1] });
      else if (rule === "Actor") step.actors.push({ de: a[1], en: a[2] });
      else if (rule === "Before" || rule === "BeforeWithin") step.next.push(a[0]);
      else if (rule === "DataInput") step.inputs.push({ element: `${a[0]}.${a[1]}`, type: a[2], label: a[3] });
      else if (rule === "DataOutput") step.outputs.push({ element: `${a[0]}.${a[1]}`, type: a[2], label: a[3] });
      else if (rule === "DataRequest") step[`${a[0]}s`].push({ element: `${a[1]}.${a[2]}`, label: a[3], request: true });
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

/** Markdown table of the steps in one language. "Follows" holds the numbers of the steps before. A column that is empty for all steps is left out. */
export function table({ model, steps }, lang, basis = []) {
  const text = TEXT[lang]; const notes = new Set();
  const proposals = new Set(basis.filter((b) => b.model === model && b.basis === "proposal").map((b) => `${b.step} ${b.direction} ${b.module}.${b.element}`));
  const data = (s, direction) => s[`${direction}s`].map((x) => {
    const proposal = proposals.has(`${s.id} ${direction} ${x.element}`);
    if (x.request) notes.add(text.requestNote);
    if (proposal) notes.add(text.proposalNote);
    return `${x.label}${x.request ? ` ${text.request}` : ""}${proposal ? " \\*" : ""}`;
  }).join("<br/>");
  const rows = steps.map((s, i) => [
    String(i + 1), s.definition ? `[${s.title[lang]}](${s.definition}.html)` : s.title[lang],
    steps.flatMap((before, k) => (before.next.includes(s.id) ? [k + 1] : [])).join(", "), s.actors.map((x) => x[lang]).join("<br/>"), s.note[lang], data(s, "input"), data(s, "output"),
  ]);
  const used = text.head.map((_, i) => i).filter((i) => rows.some((r) => r[i]));
  const line = (cells) => `| ${used.map((i) => cells[i]).join(" | ")} |`;
  const lines = [line(text.head), line(text.head.map(() => "---")), ...rows.map(line)];
  return `${lines.join("\n")}\n{: .grid}\n${[...notes].sort().map((n) => `\n${n}\n`).join("")}`;
}

/** File name and content of every table. The module is the third part of the id mihub-pd-<module>-... */
export function tables(fsh, basis = readBasis()) {
  return readWorkflows(fsh).flatMap((plan) => Object.keys(TEXT).map((lang) => [`input/includes/steps-${plan.id.split("-")[2]}-${lang}.md`, table(plan, lang, basis)]));
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  for (const [file, text] of tables(readInstances())) { fs.writeFileSync(path.join(root, file), text); console.log(file); }
}
