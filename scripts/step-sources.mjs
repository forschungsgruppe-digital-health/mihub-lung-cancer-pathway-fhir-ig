#!/usr/bin/env node
// Writes the sources of the pathway steps from mappings/step-sources.csv into the
// workflow definitions and into the tables of the module pages.
//
//   node scripts/step-sources.mjs
//
// A row of the CSV is one place in a guideline or regulation at one step. The
// column origin tells whether the BPMN model names the place or whether it is a
// proposal from the comparison with the source. Change the CSV and not the lines
// "insert Source..." and "insert ProposedSource" of a workflow definition. The
// tables are in input/includes/sources-<module>-<language>.md.
// scripts/step-sources.test.mjs fails when one of the files is out of date.
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { readInstances, readWorkflows } from "./pathway-steps.mjs";

const root = path.join(path.dirname(fileURLToPath(import.meta.url)), "..");

// The sources in the order in which a step names them. A regulation gets one
// citation per place, because its places have addresses of their own and because
// a text must not hold two section signs, see pathway-steps.fsh.
export const SOURCES = {
  lukrfruherkv: { rule: "SourceLuKrFruehErkV", regulation: true, name: { de: "LuKrFrühErkV", en: "LuKrFrühErkV" } },
  "kfe-rl": { rule: "SourceKfeRl", regulation: true, name: { de: "KFE-RL", en: "KFE-RL" } },
  "s3-lung-cancer": { rule: "SourceS3Lung", version: "5.1", name: { de: "S3-Leitlinie Lungenkarzinom", en: "S3 guideline on lung cancer" } },
  "s3-palliative-care": { rule: "SourceS3Palliative", version: "3.1", name: { de: "S3-Leitlinie Palliativmedizin", en: "S3 guideline on palliative care" } },
  "onkopedia-nsclc": { rule: "SourceOnkopediaNsclc", name: { de: "Onkopedia NSCLC", en: "Onkopedia NSCLC" } },
};
const LAW = "BJNR0A20A0024"; // page with the whole LuKrFrühErkV
const TEXT = {
  de: {
    chapter: "Kapitel", table: "Tabelle", section: "Abschnitt", "whole guideline": "gesamte Leitlinie", "whole regulation": "gesamte Verordnung",
    suspended: "ausgesetzt", missing: "gibt es in der Leitlinie nicht",
    head: ["Nr.", "Schritt", "Im BPMN-Modell genannt", "Vorschlag aus dem Abgleich"],
    note: "Zahlen ohne Zusatz sind Nummern von Empfehlungen. In Klammern steht der Empfehlungsgrad der Leitlinie: A starke Empfehlung, B Empfehlung, 0 offene Empfehlung, EK Expertenkonsens, ST Statement. „Ausgesetzt“ heißt, dass die Leitlinie die Stelle gerade überarbeitet.",
  },
  en: {
    chapter: "Chapter", table: "Table", section: "Section", "whole guideline": "whole guideline", "whole regulation": "whole regulation",
    suspended: "suspended", missing: "does not exist in the guideline",
    head: ["No.", "Step", "Named in the BPMN model", "Proposal from the comparison"],
    note: "Numbers without a word are recommendations. The grade of the guideline is in brackets: A strong recommendation, B recommendation, 0 open recommendation, EK expert consensus, ST statement. “Suspended” means that the guideline is revising this place.",
  },
};

export function readSources() {
  const [head, ...lines] = fs.readFileSync(path.join(root, "mappings/step-sources.csv"), "utf8").trim().split("\n");
  return lines.map((l) => Object.fromEntries(l.split(";").map((v, i) => [head.split(";")[i], v])));
}

/** Splits a place into its kind and its number, for example chapter and 6.2. A bare number is a recommendation. */
function parts(place) {
  const [, kind, number] = place.match(/^(chapter|table|section) (.+)$/) ?? [null, /^\d/.test(place) ? "recommendation" : "other", place];
  return { kind, number };
}
const byNumber = (a, b) => {
  const [x, y] = [a, b].map((r) => parts(r.place).number.split(".").map(Number));
  return x.map((v, i) => v - (y[i] ?? 0)).find((d) => d) ?? x.length - y.length;
};
const ofKind = (rows, kind) => { const found = rows.filter((r) => parts(r.place).kind === kind); return ["section", "other"].includes(kind) ? found : found.sort(byNumber); };

/** "8.8, 8.9 und 8.13 bis 8.17". Three or more numbers in a row become a range. */
function numbers(rows) {
  const list = rows.map((r) => parts(r.place).number); const out = [];
  const follows = (a, b) => { const [x, y] = [a, b].map((n) => n.split(".")); return x.length === y.length && x.slice(0, -1).join() === y.slice(0, -1).join() && Number(y.at(-1)) === Number(x.at(-1)) + 1; };
  for (let i = 0; i < list.length;) {
    let k = i; while (k + 1 < list.length && follows(list[k], list[k + 1])) k++;
    if (k - i >= 2) out.push(`${list[i]} bis ${list[k]}`); else out.push(...list.slice(i, k + 1));
    i = k + 1;
  }
  return out.length > 1 ? `${out.slice(0, -1).join(", ")} und ${out.at(-1)}` : out[0];
}

/** German text of the places in a citation of the workflow definition. */
function citedPlaces(rows, { version }) {
  const text = [];
  const chapters = ofKind(rows, "chapter"); const recommendations = ofKind(rows, "recommendation"); const tables = ofKind(rows, "table");
  if (chapters.length) text.push(`Kapitel ${numbers(chapters)}`);
  if (recommendations.length) text.push(`${recommendations.length > 1 ? "Empfehlungen" : "Empfehlung"} ${numbers(recommendations)}`);
  if (tables.length) text.push(`${tables.length > 1 ? "Tabellen" : "Tabelle"} ${numbers(tables)}`);
  for (const r of ofKind(rows, "section")) text.push(`Abschnitt ${parts(r.place).number}`);
  for (const r of ofKind(rows, "other")) text.push(TEXT.de[r.place] ?? r.place);
  const suspended = rows.filter((r) => r.status === "suspended").sort(byNumber);
  if (suspended.length) text.push(`${text.pop()} (${suspended.length < rows.length ? `${numbers(suspended)} ` : ""}in Version ${version} ausgesetzt)`);
  return text.join(", ");
}

/** Lines of the workflow definition for the sources of one step. A place that the guideline does not have is not cited. */
export function sourceCalls(rows) {
  const lines = [];
  for (const origin of ["model", "proposal"]) {
    for (const [id, source] of Object.entries(SOURCES)) {
      const own = rows.filter((r) => r.source === id && r.origin === origin && r.status !== "missing");
      for (const group of source.regulation ? own.map((r) => [r]) : own.length ? [own] : []) {
        const page = id === "lukrfruherkv" ? `${group[0].place.startsWith("§") ? `__${group[0].place.match(/\d+/)[0]}` : LAW}, ` : "";
        lines.push(`* insert ${source.rule}(${page}[[${citedPlaces(group, source)}]])`);
        if (origin === "proposal") lines.push("* insert ProposedSource");
      }
    }
  }
  return lines;
}

/** Text of a file with the source lines of every step taken from the rows. They follow the ids of the BPMN tasks. */
export function withSources(fsh, rows) {
  const out = []; let model; let step; let open = false;
  const close = () => { if (open) out.push(...sourceCalls(rows.filter((r) => r.model === model && r.step === step))); open = false; };
  for (const line of fsh.split("\n")) {
    if (/^\* insert (Source\w+\(|ProposedSource$)/.test(line)) continue;
    if (!line.startsWith("* insert BpmnTask(")) close();
    model = line.match(/^\* insert BpmnModel\(([\w-]+)\)/)?.[1] ?? model;
    step = line.match(/^\* insert Step\(([\w-]+),/)?.[1] ?? step;
    if (line.startsWith("* insert BpmnTask(")) open = true;
    out.push(line);
  }
  return out.join("\n");
}

/** Section of a regulation in words. The IG Publisher drops two section signs in one cell, because it reads the text between them as a conformance statement. */
const inWords = {
  de: (place) => place.replace("§", "Paragraf"),
  en: (place) => place.replace("§", "section").replace(/ Abs\. (\d+) und (\d+)/, " ($1) and ($2)").replace(/ Abs\. (\d+)/, " ($1)").replace("Satz", "sentence").replace("Nr.", "no."),
};

/** Places of one origin in a cell of the table, one line per source. */
function cell(rows, lang) {
  const text = TEXT[lang];
  const mark = (r) => { const m = [r.grade, text[r.status]].filter(Boolean).join(", "); return `${parts(r.place).number}${m ? ` (${m})` : ""}`; };
  return Object.entries(SOURCES).flatMap(([id, source]) => {
    const own = rows.filter((r) => r.source === id); if (!own.length) return [];
    const places = ["chapter", "table", "section"].flatMap((kind) => { const found = ofKind(own, kind); return found.length ? [`${text[kind]} ${found.map(mark).join(", ")}`] : []; });
    const recommendations = ofKind(own, "recommendation").map(mark); const others = ofKind(own, "other").map((r) => text[r.place] ?? inWords[lang](r.place));
    return [`${source.name[lang]}: ${[...recommendations, ...places, ...others].join(", ")}`];
  }).join("<br/>");
}

/** Markdown table with the sources of the steps in one language. The numbers are those of the table of the steps. */
export function sourceTable({ model, steps }, lang, rows) {
  const { head, note } = TEXT[lang];
  const lines = steps.flatMap((s, i) => {
    const own = rows.filter((r) => r.model === model && r.step === s.id);
    return own.length ? [`| ${i + 1} | ${s.title[lang]} | ${["model", "proposal"].map((o) => cell(own.filter((r) => r.origin === o), lang)).join(" | ")} |`] : [];
  });
  return lines.length ? `| ${head.join(" | ")} |\n| ${head.map(() => "---").join(" | ")} |\n${lines.join("\n")}\n{: .grid}\n\n${note}\n` : null;
}

/** File name and content of every table. A workflow without sources has none. */
export function sourceTables(fsh, rows = readSources()) {
  return readWorkflows(fsh).flatMap((plan) => Object.keys(TEXT).flatMap((lang) => {
    const text = sourceTable(plan, lang, rows);
    return text ? [[`input/includes/sources-${plan.id.split("-")[2]}-${lang}.md`, text]] : [];
  }));
}

/** File name and content of every file with workflow definitions. */
export function workflowFiles(rows = readSources()) {
  const dir = "input/fsh/instances";
  return fs.readdirSync(path.join(root, dir)).filter((f) => f.endsWith(".fsh")).flatMap((f) => {
    const text = fs.readFileSync(path.join(root, dir, f), "utf8");
    return text.includes("insert BpmnTask(") ? [[`${dir}/${f}`, withSources(text, rows)]] : [];
  });
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  for (const [file, text] of [...workflowFiles(), ...sourceTables(readInstances())]) { fs.writeFileSync(path.join(root, file), text); console.log(file); }
}
