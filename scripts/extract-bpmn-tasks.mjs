#!/usr/bin/env node
// Writes mappings/bpmn-tasks.csv from the BPMN models of the repository
// mihub-lung-cancer-pathway (CC BY-SA 4.0).
//
//   node scripts/extract-bpmn-tasks.mjs --models <checkout>/models --source-version <tag>
//
// The table lists every task of the implemented models with its id, name and
// participant, and the tasks that follow directly. Gateways and events between
// two tasks are skipped. Message flows and link events count as order. A
// subprocess is no task: its tasks take its place in the order. The column
// "back" holds the tasks that follow only through a way back, see WAYS_BACK.
// scripts/bpmn-coverage.test.mjs compares the workflow definitions with it.
// The table is not edited by hand.
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

/** Models the guide implements as workflow definitions. */
export const MODELS = [
  "lung-cancer-overarching-pathway", "lung-cancer-initial-entry-pathway", "lung-cancer-screening-pathway",
  "lung-cancer-diagnostic-pathway", "lung-cancer-treatment-planning-pathway", "lung-cancer-treatment-pathway",
  "lung-cancer-aftercare-pathway", "lung-cancer-palliative-care-pathway", "lung-cancer-study-inclusion-pathway",
];

/** Flows that lead back, as "source > target". They have no place in the order of the steps (rule C14). */
export const WAYS_BACK = {
  "lung-cancer-overarching-pathway": [
    "Gateway_1lvn7rg > Gateway_0r2rbhc", // planning needs further diagnostics
    "Gateway_057o3a9 > Gateway_16sz6ia", // aftercare suspects metastases or a recurrence
  ],
  "lung-cancer-diagnostic-pathway": [
    "Gateway_1kkb3ic > Gateway_1u1qp2g", // patient: further diagnostic steps
    "Gateway_0fq75gu > Gateway_1iau4e9", // department: further examinations
  ],
  "lung-cancer-treatment-pathway": [
    "Gateway_Fortsetzen > Gateway_SysMerge", // systemic therapy goes on
    "Gateway_Weiter > Gateway_Loop", "Gateway_Pat_Weiter > Gateway_Pat_Loop", "Gateway_HA_Weiter > Gateway_HA_Loop", // next phase or line of therapy
    "Activity_Studie > Activity_Pat_Einwilligung", // messages in both directions, the consent comes first
  ],
  "lung-cancer-aftercare-pathway": [
    "Activity_1oo5nju > Gateway_0g6v69y", // next aftercare appointment
    "Activity_vs_best > Gateway_vs_xm", // confirmatory diagnostics
  ],
  "lung-cancer-palliative-care-pathway": [
    "Event_0iasulb > Activity_063e0pm", // re-evaluation
    "Event_11tjyob > Activity_16dcpgg", // the offer is repeated at the next contact
  ],
  "lung-cancer-study-inclusion-pathway": [
    "Gateway_1rip2ad > Gateway_170h2zv", // new material from the own centre
    "Activity_0mcux5n > Gateway_1nmb6kh", // new material from the referring physician
  ],
};

const ENTITIES = { amp: "&", lt: "<", gt: ">", quot: '"', apos: "'" };
const decode = (s) => s.replace(/&(?:#(\d+)|#x([0-9a-f]+)|(\w+));/gi, (all, dec, hex, name) => (dec ? String.fromCodePoint(+dec) : hex ? String.fromCodePoint(parseInt(hex, 16)) : ENTITIES[name] ?? all));
const clean = (s = "") => decode(s).replace(/\s+/g, " ").trim();

/** Tasks of one model in the order of the file. Reads the XML that bpmn-js writes. */
export function tasksOf(xml, waysBack = []) {
  const participants = new Map(); const lanes = new Map(); const nodes = new Map(); const next = new Map();
  const links = new Map(); const stack = []; const laneStack = [];
  const connect = (from, to) => next.set(from, [...(next.get(from) ?? []), to]);
  let process = null; let text = "";
  for (const m of xml.replace(/<!--[\s\S]*?-->/g, "").matchAll(/<(\/?)(?:[\w.-]+:)?([\w.-]+)((?:\s+[\w:.-]+="[^"]*")*)\s*(\/?)>|([^<]+)/g)) {
    if (m[5] !== undefined) { text = m[5]; continue; }
    const [, close, tag, rest, empty] = m;
    if (close) {
      if (tag === "flowNodeRef") lanes.set(text.trim(), laneStack.at(-1));
      if (tag === "lane") laneStack.pop();
      if (tag === "process") process = null;
      stack.pop(); continue;
    }
    const a = Object.fromEntries([...rest.matchAll(/([\w:.-]+)="([^"]*)"/g)].map((x) => [x[1], x[2]]));
    if (tag === "participant") participants.set(a.processRef, clean(a.name));
    else if (tag === "process") process = a.id;
    else if (tag === "lane") { if (!empty) laneStack.push(clean(a.name)); }
    else if (tag === "sequenceFlow" || tag === "messageFlow") connect(a.sourceRef, a.targetRef);
    else if (tag === "linkEventDefinition") {
      const event = nodes.get(stack.at(-1).id); const name = event.name.toLowerCase(); const link = links.get(name) ?? { from: [], to: [] };
      (stack.at(-1).tag === "intermediateCatchEvent" ? link.to : link.from).push(event.id); links.set(name, link);
    } else if (process && a.id && /([tT]ask|Activity|Gateway|Event|subProcess)$/.test(tag)) nodes.set(a.id, { id: a.id, tag, name: clean(a.name), process, parent: stack.findLast((s) => s.tag === "subProcess")?.id });
    if (!empty) stack.push({ tag, id: a.id });
  }
  for (const { from, to } of links.values()) for (const f of from) for (const t of to) connect(f, t);

  const leaving = new Map([...nodes.values()].filter((n) => n.tag === "subProcess").map((n) => [n.id, next.get(n.id)]));
  // The flow enters a subprocess at its start and leaves it at its end.
  for (const n of nodes.values()) {
    if (n.tag === "subProcess") next.set(n.id, [...nodes.values()].filter((x) => x.parent === n.id && x.tag === "startEvent").map((x) => x.id));
    else if (n.tag === "endEvent" && n.parent) next.set(n.id, leaving.get(n.parent) ?? []);
  }
  const participantOf = (n) => lanes.get(n.id) ?? (n.parent ? participantOf(nodes.get(n.parent)) : participants.get(n.process) ?? "");

  const isTask = (id) => /([tT]ask|Activity)$/.test(nodes.get(id)?.tag ?? "");
  // A pool without a process is not in the model. A message to it ends there.
  const following = (id, skip) => {
    const seen = new Set(); const out = new Set(); const open = [[id, true]];
    while (open.length) {
      const [from, first] = open.pop();
      if (!first && isTask(from)) { out.add(from); continue; }
      for (const n of next.get(from) ?? []) if (nodes.has(n) && !seen.has(n) && !skip.includes(`${from} > ${n}`)) { seen.add(n); open.push([n, false]); }
    }
    return [...out].sort();
  };
  for (const w of waysBack) { const [from, to] = w.split(" > "); if (!next.get(from)?.includes(to)) throw new Error(`the model has no flow ${w}`); }
  return [...nodes.values()].filter((n) => isTask(n.id)).map((n) => {
    const forward = following(n.id, waysBack);
    return { id: n.id, name: n.name, participant: participantOf(n), next: forward, back: following(n.id, []).filter((x) => !forward.includes(x)) };
  });
}

/** One line per task. No field of the models holds a semicolon, the function checks it. */
export function toCsv(rows) {
  const line = (cells) => {
    const bad = cells.find((c) => /[;\n]/.test(c));
    if (bad !== undefined) throw new Error(`a field holds a separator: ${bad}`);
    return cells.join(";");
  };
  return [line(["model", "version", "element_id", "name", "participant", "next", "back"]), ...rows.map((r) => line([r.model, r.version, r.id, r.name, r.participant, r.next.join(" "), r.back.join(" ")]))].join("\n") + "\n";
}

function main() {
  const arg = (name) => { const i = process.argv.indexOf(`--${name}`); return i > 0 ? process.argv[i + 1] : undefined; };
  const models = arg("models"); const version = arg("source-version");
  if (!models || !version) { console.error("usage: extract-bpmn-tasks.mjs --models <dir> --source-version <tag>"); process.exit(2); }
  const rows = MODELS.flatMap((model) => tasksOf(fs.readFileSync(path.join(models, `${model}.bpmn`), "utf8"), WAYS_BACK[model]).map((t) => ({ model, version, ...t })));
  const file = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "mappings/bpmn-tasks.csv");
  fs.writeFileSync(file, toCsv(rows));
  console.log(`${path.relative(process.cwd(), file)}: ${rows.length} tasks`);
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) main();
