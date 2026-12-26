#!/usr/bin/env node
// Writes mappings/bpmn-tasks.csv from the BPMN models of the repository
// mihub-lung-cancer-pathway (CC BY-SA 4.0).
//
//   node scripts/extract-bpmn-tasks.mjs --models <checkout>/models --source-version <tag>
//
// The table lists every task of the implemented models with its id, name and
// participant, and the tasks that follow directly. Gateways and events between
// two tasks are skipped. Message flows and link events count as order.
// scripts/bpmn-coverage.test.mjs compares the workflow definitions with it.
// The table is not edited by hand.
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

/** Models the guide implements as workflow definitions. */
export const MODELS = ["lung-cancer-overarching-pathway", "lung-cancer-initial-entry-pathway", "lung-cancer-screening-pathway"];

const ENTITIES = { amp: "&", lt: "<", gt: ">", quot: '"', apos: "'" };
const decode = (s) => s.replace(/&(?:#(\d+)|#x([0-9a-f]+)|(\w+));/gi, (all, dec, hex, name) => (dec ? String.fromCodePoint(+dec) : hex ? String.fromCodePoint(parseInt(hex, 16)) : ENTITIES[name] ?? all));
const clean = (s = "") => decode(s).replace(/\s+/g, " ").trim();

/** Tasks of one model in the order of the file. Reads the XML that bpmn-js writes. */
export function tasksOf(xml) {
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
      const event = nodes.get(stack.at(-1).id); const link = links.get(event.name) ?? { from: [], to: [] };
      (stack.at(-1).tag === "intermediateCatchEvent" ? link.to : link.from).push(event.id); links.set(event.name, link);
    } else if (process && a.id && /([tT]ask|Activity|Gateway|Event|subProcess)$/.test(tag)) nodes.set(a.id, { id: a.id, tag, name: clean(a.name), process });
    if (!empty) stack.push({ tag, id: a.id });
  }
  for (const { from, to } of links.values()) for (const f of from) for (const t of to) connect(f, t);

  const isTask = (id) => /([tT]ask|Activity|subProcess)$/.test(nodes.get(id)?.tag ?? "");
  const following = (id) => {
    const seen = new Set(); const out = new Set(); const open = [...(next.get(id) ?? [])];
    while (open.length) {
      const n = open.pop();
      if (seen.has(n)) continue;
      seen.add(n);
      if (isTask(n)) out.add(n); else open.push(...(next.get(n) ?? []));
    }
    return [...out].sort();
  };
  return [...nodes.values()].filter((n) => isTask(n.id)).map((n) => ({ id: n.id, name: n.name, participant: lanes.get(n.id) ?? participants.get(n.process) ?? "", next: following(n.id) }));
}

/** One line per task. No field of the models holds a semicolon, the function checks it. */
export function toCsv(rows) {
  const line = (cells) => {
    const bad = cells.find((c) => /[;\n]/.test(c));
    if (bad !== undefined) throw new Error(`a field holds a separator: ${bad}`);
    return cells.join(";");
  };
  return [line(["model", "version", "element_id", "name", "participant", "next"]), ...rows.map((r) => line([r.model, r.version, r.id, r.name, r.participant, r.next.join(" ")]))].join("\n") + "\n";
}

function main() {
  const arg = (name) => { const i = process.argv.indexOf(`--${name}`); return i > 0 ? process.argv[i + 1] : undefined; };
  const models = arg("models"); const version = arg("source-version");
  if (!models || !version) { console.error("usage: extract-bpmn-tasks.mjs --models <dir> --source-version <tag>"); process.exit(2); }
  const rows = MODELS.flatMap((model) => tasksOf(fs.readFileSync(path.join(models, `${model}.bpmn`), "utf8")).map((t) => ({ model, version, ...t })));
  const file = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "mappings/bpmn-tasks.csv");
  fs.writeFileSync(file, toCsv(rows));
  console.log(`${path.relative(process.cwd(), file)}: ${rows.length} tasks`);
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) main();
