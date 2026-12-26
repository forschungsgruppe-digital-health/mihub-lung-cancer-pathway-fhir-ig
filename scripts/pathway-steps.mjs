#!/usr/bin/env node
// Reads the workflow definitions from input/fsh/instances and writes the tables
// of their steps for the module pages.
//
//   node scripts/pathway-steps.mjs
//
// The IG Publisher does not show the extension with the data element in the
// text of a PlanDefinition, so a reader could not see what a step needs and
// produces. The tables are in input/includes/steps-<module>-<language>.md.
// scripts/bpmn-coverage.test.mjs fails when they are out of date.
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const root = path.join(path.dirname(fileURLToPath(import.meta.url)), "..");
const TEXT = {
  de: { head: ["Nr.", "Schritt", "Folgt auf", "Ausführend", "Bedingung oder Hinweis", "Eingaben", "Ausgaben"] },
  en: { head: ["No.", "Step", "Follows", "Participant", "Condition or remark", "Inputs", "Outputs"] },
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
      else if (rule === "DataInput") step.inputs.push(a[3]);
      else if (rule === "DataOutput") step.outputs.push(a[3]);
    }
    out.push(plan);
  }
  return out;
}

export function readInstances() {
  const dir = path.join(root, "input/fsh/instances");
  return fs.readdirSync(dir).filter((f) => f.endsWith(".fsh")).map((f) => fs.readFileSync(path.join(dir, f), "utf8")).join("\n");
}

/** Markdown table of the steps in one language. "Follows" holds the numbers of the steps before. A column that is empty for all steps is left out. */
export function table({ steps }, lang) {
  const rows = steps.map((s, i) => [
    String(i + 1), s.definition ? `[${s.title[lang]}](${s.definition}.html)` : s.title[lang],
    steps.flatMap((before, k) => (before.next.includes(s.id) ? [k + 1] : [])).join(", "), s.actors.map((x) => x[lang]).join("<br/>"), s.note[lang], s.inputs.join("<br/>"), s.outputs.join("<br/>"),
  ]);
  const used = TEXT[lang].head.map((_, i) => i).filter((i) => rows.some((r) => r[i]));
  const line = (cells) => `| ${used.map((i) => cells[i]).join(" | ")} |`;
  return [line(TEXT[lang].head), line(TEXT[lang].head.map(() => "---")), ...rows.map(line)].join("\n") + "\n{: .grid}\n";
}

/** File name and content of every table. The module is the third part of the id mihub-pd-<module>-... */
export function tables(fsh) {
  return readWorkflows(fsh).flatMap((plan) => Object.keys(TEXT).map((lang) => [`input/includes/steps-${plan.id.split("-")[2]}-${lang}.md`, table(plan, lang)]));
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  for (const [file, text] of tables(readInstances())) { fs.writeFileSync(path.join(root, file), text); console.log(file); }
}
