#!/usr/bin/env node
// Writes mappings/bpmn-tasks.csv and mappings/bpmn-branches.csv from the BPMN
// models of the repository mihub-lung-cancer-pathway (CC BY-SA 4.0).
//
//   node scripts/extract-bpmn-tasks.mjs --models <checkout>/models --source-version <tag>
//
// bpmn-tasks.csv holds every task of the implemented models with its id, name
// and participant. bpmn-branches.csv holds every way out of a gateway that has
// several, and every event that starts a sequence and gets no message inside the
// model (kind "start"). These columns tell what follows:
//
//   next     tasks, gateways with several ways out, and events behind an
//            event-based gateway that wait for a message. Joining gateways, other
//            events, links and the border of a subprocess are skipped.
//   message  tasks that get a message and have a sequence flow of their own. The
//            message does not start them.
//   back     what follows only through a way back, see WAYS_BACK
//   end      the end event
//
// scripts/bpmn-coverage.test.mjs compares the workflow definitions with both
// tables. They are not edited by hand.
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

const KINDS = { exclusiveGateway: "exclusive", parallelGateway: "parallel", inclusiveGateway: "inclusive", eventBasedGateway: "event-based" };

/** Flow nodes of one model by id and the flows that leave them. Reads the XML that bpmn-js writes. */
function readModel(xml) {
  const participants = new Map(); const lanes = new Map(); const nodes = new Map(); const leaving = new Map();
  const links = new Map(); const stack = []; const laneStack = [];
  const connect = (from, to, name = "", message = false) => leaving.set(from, [...(leaving.get(from) ?? []), { from, to, name, message }]);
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
    else if (tag === "sequenceFlow" || tag === "messageFlow") connect(a.sourceRef, a.targetRef, clean(a.name), tag === "messageFlow");
    else if (tag === "linkEventDefinition") {
      const event = nodes.get(stack.at(-1).id); const name = event.name.toLowerCase(); const link = links.get(name) ?? { from: [], to: [] };
      (stack.at(-1).tag === "intermediateCatchEvent" ? link.to : link.from).push(event.id); links.set(name, link);
    } else if (process && a.id && /([tT]ask|Activity|Gateway|Event|subProcess)$/.test(tag)) nodes.set(a.id, { id: a.id, tag, name: clean(a.name), process, parent: stack.findLast((s) => s.tag === "subProcess")?.id });
    if (!empty) stack.push({ tag, id: a.id });
  }
  for (const { from, to } of links.values()) for (const f of from) for (const t of to) connect(f, t);

  // The flow enters a subprocess at its start and leaves it at its end.
  const after = new Map([...nodes.values()].filter((n) => n.tag === "subProcess").map((n) => [n.id, leaving.get(n.id) ?? []]));
  for (const n of nodes.values()) {
    if (n.tag === "subProcess") { leaving.set(n.id, []); for (const x of nodes.values()) if (x.parent === n.id && x.tag === "startEvent") connect(n.id, x.id); }
    else if (n.tag === "endEvent" && n.parent) leaving.set(n.id, after.get(n.parent));
  }
  const participantOf = (n) => lanes.get(n.id) ?? (n.parent ? participantOf(nodes.get(n.parent)) : participants.get(n.process) ?? "");
  return { nodes, leaving: (id) => leaving.get(id) ?? [], participantOf };
}

/** Tasks, branches and start events of one model in the order of the file. */
export function elementsOf(xml, waysBack = []) {
  const { nodes, leaving, participantOf } = readModel(xml);
  const all = [...nodes.values()];
  for (const w of waysBack) { const [from, to] = w.split(" > "); if (!leaving(from).some((f) => f.to === to)) throw new Error(`the model has no flow ${w}`); }
  const isTask = (n) => /([tT]ask|Activity)$/.test(n.tag);
  const waysOut = (n) => (n.tag in KINDS ? leaving(n.id).filter((f) => !f.message) : []);
  const choosing = new Set(all.filter((n) => n.tag === "eventBasedGateway").flatMap(waysOut).map((f) => f.to));
  const reached = (message) => new Set(all.flatMap((n) => leaving(n.id)).filter((f) => f.message === message).map((f) => f.to));
  const messaged = reached(true); const flowing = reached(false);

  const follow = (flows) => {
    const found = { next: new Set(), message: new Set(), back: new Set(), end: new Set() };
    const seen = new Set(); const open = flows.map((f) => [f, false]);
    while (open.length) {
      const [f, returned] = open.pop(); const n = nodes.get(f.to);
      const back = returned || waysBack.includes(`${f.from} > ${f.to}`); const key = `${f.to} ${f.message} ${back}`;
      // A pool without a process is not in the model. A message to it ends there.
      if (!n || seen.has(key)) continue;
      seen.add(key);
      if (isTask(n) || waysOut(n).length > 1 || (f.message && choosing.has(n.id))) { found[back ? "back" : f.message && isTask(n) && flowing.has(n.id) ? "message" : "next"].add(n.id); continue; }
      if (n.tag === "endEvent" && !n.parent && !back) found.end.add(n.name);
      open.push(...leaving(n.id).map((x) => [x, back]));
    }
    const only = (key, ...others) => [...found[key]].filter((x) => !others.some((o) => found[o].has(x))).sort();
    return { next: only("next"), message: only("message", "next"), back: only("back", "next"), end: [...found.end].join(" / ") };
  };

  return {
    tasks: all.filter(isTask).map((n) => { const { end, ...rest } = follow(leaving(n.id)); return { id: n.id, name: n.name, participant: participantOf(n), ...rest }; }),
    branches: all.filter((n) => waysOut(n).length > 1).flatMap((n) => waysOut(n).map((f) => {
      const event = choosing.has(f.to) ? nodes.get(f.to) : undefined;
      return { id: n.id, kind: KINDS[n.tag], name: n.name, participant: participantOf(n), label: f.name || (event?.name ?? ""), event: event?.id ?? "", ...follow([f]) };
    })),
    starts: all.filter((n) => n.tag === "startEvent" && !n.parent && !messaged.has(n.id)).map((n) => ({ id: n.id, kind: "start", name: n.name, participant: participantOf(n), label: "", event: "", ...follow(leaving(n.id)) })),
  };
}

/** One line per row. The columns are the keys of the first row. No field of the models holds a semicolon, the function checks it. */
export function toCsv(rows) {
  const line = (cells) => {
    const bad = cells.find((c) => /[;\n]/.test(c));
    if (bad !== undefined) throw new Error(`a field holds a separator: ${bad}`);
    return cells.join(";");
  };
  const columns = Object.keys(rows[0]);
  return [line(columns.map((c) => (c === "id" ? "element_id" : c))), ...rows.map((r) => line(columns.map((c) => [r[c]].flat().join(" "))))].join("\n") + "\n";
}

function main() {
  const arg = (name) => { const i = process.argv.indexOf(`--${name}`); return i > 0 ? process.argv[i + 1] : undefined; };
  const models = arg("models"); const version = arg("source-version");
  if (!models || !version) { console.error("usage: extract-bpmn-tasks.mjs --models <dir> --source-version <tag>"); process.exit(2); }
  const tasks = []; const branches = [];
  for (const model of MODELS) {
    const found = elementsOf(fs.readFileSync(path.join(models, `${model}.bpmn`), "utf8"), WAYS_BACK[model]);
    tasks.push(...found.tasks.map((t) => ({ model, version, ...t })));
    branches.push(...[...found.starts, ...found.branches].map((b) => ({ model, version, ...b })));
  }
  for (const [name, rows] of [["bpmn-tasks.csv", tasks], ["bpmn-branches.csv", branches]]) {
    const file = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "mappings", name);
    fs.writeFileSync(file, toCsv(rows));
    console.log(`${path.relative(process.cwd(), file)}: ${rows.length} rows`);
  }
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) main();
