#!/usr/bin/env node
// Generates the logical models of the guide from the catalogue of data
// elements, repository mihub-lung-cancer-pathway-data-elements (CC BY 4.0).
//
//   node scripts/generate-logical-models.mjs --catalog <checkout> --source-version <tag>
//
// The script reads catalog/data-dictionary.csv of the checkout and writes one
// FSH file per mapped phase to input/fsh/logicals. It takes name, label,
// definition, data type and cardinality of each element. It takes no codes.
// Codes need a check of their licence first, see docs/logical-models.md.
// It also writes the mappings to European specifications, oncology profiles and
// modules of the MII core data set to input/fsh/mappings. Their sources are
// catalog/mappings.csv of the checkout and mappings/european-models.csv of this
// repository. mappings/mapping-remarks.csv limits entries that hold only in part.
// It writes the tasks, decisions and events of the BPMN models that the catalogue
// names for an element to mappings/catalogue-steps.csv. Their source are the
// YAML files of the elements, because the catalogue has no table of them.
// The generated files are not edited by hand. Change the catalogue instead.
import fs from "node:fs";
import path from "node:path";
import { execFileSync } from "node:child_process";
import { fileURLToPath } from "node:url";

// Phase of the catalogue -> module of the guide. A phase that is missing here
// is skipped and reported. The phase "surveillance" is the monitoring during
// systemic therapy and belongs to the module treatment for the time being.
// Id and name are the same word without hyphens, rule C8 of docs/conventions.md.
const model = (module, Module, de, en) => ({
  module,
  id: `MiHUB${Module}DataElements`,
  title: `Datenelemente ${de}`,
  titleEn: `Data elements of ${en}`,
  description: `Logisches Modell der Datenelemente ${de} aus dem Katalog der Datenelemente Lungenkrebs. Alle Elemente sind Autorenentwürfe und nicht klinisch geprüft.`,
  descriptionEn: `Logical model of the data elements of ${en} from the catalogue of lung cancer data elements. All elements are author drafts and not clinically reviewed.`,
});

export const PHASES = {
  followup: model("aftercare", "Aftercare", "der Nachsorge", "aftercare"),
  initialentry: model("entry", "Entry", "des Einstiegs", "the initial entry"),
  palliative: model("palliative", "Palliative", "der Palliativversorgung", "palliative care"),
  primarycare: model("primarycare", "PrimaryCare", "der hausärztlichen Versorgung", "primary care"),
  screening: model("screening", "Screening", "der Früherkennung", "early detection"),
  surveillance: model("treatment", "Treatment", "der Verlaufskontrolle unter Therapie", "monitoring during therapy"),
};
// Specifications that get a mapping in the logical models. A row belongs to the
// specification whose base its profile URL starts with. Other rows are ignored.
const DRAFT = "Vorläufige Zuordnung, nicht fachlich geprüft. Sie nennt die verwandte Stelle und behauptet keine Gleichheit.";
export const SPECIFICATIONS = [
  { id: "ehds", suffix: "EHDS", base: "http://www.xt-ehr.eu/fhir/models", title: "Logische Modelle des EHDS (Xt-EHR) 1.0.0" },
  { id: "eu-imaging", suffix: "EuImaging", base: "http://hl7.eu/fhir/imaging", title: "HL7 Europe Imaging Report 1.0.0-ballot" },
  { id: "eu-ccm", suffix: "EuCancerCommon", base: "http://hl7.eu/fhir/cancer-common", title: "HL7 Europe Common Cancer Model 1.0.0-ballot" },
  { id: "ips", suffix: "IPS", base: "http://hl7.org/fhir/uv/ips", title: "International Patient Summary 2.0.1" },
  { id: "mii-onko", suffix: "MIIOnkologie", base: "https://www.medizininformatik-initiative.de/fhir/ext/modul-onko", title: "MII-Kerndatensatz, Modul Onkologie 2026.0.3" },
  { id: "mii-bildgebung", suffix: "MIIBildgebung", base: "https://www.medizininformatik-initiative.de/fhir/ext/modul-bildgebung", title: "MII-Kerndatensatz, Modul Bildgebung 2027.0.0" },
  { id: "mii-symptom", suffix: "MIISymptom", base: "https://www.medizininformatik-initiative.de/fhir/modul-symptom", title: "MII-Kerndatensatz, Modul Symptom 2027.0.0" },
  { id: "mii-pro", suffix: "MIIPRO", base: "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro", title: "MII-Kerndatensatz, Modul PRO 2026.7.0" },
  { id: "mii-lungenfunktion", suffix: "MIILungenfunktion", base: "https://www.medizininformatik-initiative.de/fhir/modul-lungenfunktion", title: "MII-Kerndatensatz, Modul Lungenfunktion 2027.0.0" },
  { id: "mii-dokument", suffix: "MIIDokument", base: "https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument", title: "MII-Kerndatensatz, Modul Dokument 2027.0.1" },
  { id: "mcode", suffix: "MCODE", base: "http://hl7.org/fhir/us/mcode", title: "mCODE 4.0.0" },
];

// Data types of the catalogue that the generator accepts, and their FSH form.
const TYPES = {
  boolean: "boolean",
  code: "code",
  CodeableConcept: "CodeableConcept",
  date: "date",
  dateTime: "dateTime",
  decimal: "decimal",
  integer: "integer",
  Period: "Period",
  Quantity: "Quantity",
  Reference: "Reference(Resource)",
  string: "string",
};

// Parses CSV with a semicolon as separator and double quotes as in RFC 4180.
export function parseCsv(text) {
  const rows = [];
  let row = [];
  let field = "";
  let quoted = false;
  for (let i = 0; i < text.length; i++) {
    const c = text[i];
    if (quoted) {
      if (c === '"' && text[i + 1] === '"') {
        field += '"';
        i++;
      } else if (c === '"') quoted = false;
      else field += c;
    } else if (c === '"') quoted = true;
    else if (c === ";") {
      row.push(field);
      field = "";
    } else if (c === "\n" || c === "\r") {
      if (c === "\r" && text[i + 1] === "\n") i++;
      row.push(field);
      field = "";
      if (row.length > 1 || row[0] !== "") rows.push(row);
      row = [];
    } else field += c;
  }
  if (field !== "" || row.length) {
    row.push(field);
    rows.push(row);
  }
  return rows;
}

// The header of the catalogue marks columns with "*" and "+". Both are dropped.
export function readElements(csvText) {
  const [header, ...rows] = parseCsv(csvText.replace(/^\uFEFF/, ""));
  const cols = header.map((h) => h.replace(/[*+]$/, ""));
  return rows.map((r) => Object.fromEntries(cols.map((c, i) => [c, r[i] ?? ""])));
}

const fshString = (s) => s.replace(/\s+/g, " ").trim().replace(/\\/g, "\\\\").replace(/"/g, '\\"');

export function renderModel(phase, elements, source) {
  const m = PHASES[phase];
  const lines = [
    "// GENERATED by scripts/generate-logical-models.mjs. Do not edit by hand.",
    `// Source: mihub-lung-cancer-pathway-data-elements ${source.version}, commit ${source.commit}`,
    "// https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements (CC BY 4.0)",
    `// Phase of the catalogue: ${phase}. Elements: ${elements.length}. Codes are not taken over.`,
    `Logical: ${m.id}`,
    `Id: ${m.id}`,
    `Title: "${fshString(m.title)}"`,
    `Description: "${fshString(m.description)}"`,
    "* insert Publisher",
    `* insert Translation(^title, en, "${fshString(m.titleEn)}")`,
    `* insert Translation(^description, en, [["${fshString(m.descriptionEn)}"]])`,
    "* ^status = #draft",
    "* ^experimental = true",
  ];
  const seen = new Set();
  for (const e of [...elements].sort((a, b) => a.name.localeCompare(b.name, "en"))) {
    if (!/^[a-z][A-Za-z0-9]*$/.test(e.name)) throw new Error(`${e.id}: name "${e.name}" is not a valid element name`);
    if (seen.has(e.name)) throw new Error(`${e.id}: name "${e.name}" occurs twice in phase ${phase}`);
    seen.add(e.name);
    const type = TYPES[e.datatype];
    if (!type) throw new Error(`${e.id}: unknown data type "${e.datatype}"`);
    if (!/^[01]\.\.(1|\*)$/.test(e.cardinality)) throw new Error(`${e.id}: unknown cardinality "${e.cardinality}"`);
    if (!e.label_de || !e.definition_de) throw new Error(`${e.id}: label or definition is missing`);
    lines.push(`// ${e.id}`);
    lines.push(`* ${e.name} ${e.cardinality} ${type} "${fshString(e.label_de)}" "${fshString(e.definition_de)}"`);
  }
  return lines.join("\n") + "\n";
}

// Element paths in a path column of the catalogue. The column is prose with
// values, codes and remarks around the paths. Only paths of the resource or model
// that the profile constrains are kept, so no code or display text gets through.
export function elementPaths(text, root) {
  let t = text.replace(/https?:\/\/\S+/g, " ");
  for (let before; before !== t; ) [before, t] = [t, t.replace(/\([^()]*\)/g, " ")];
  const found = t.match(/(?<![\w.])[A-Z][A-Za-z]*(\.[a-z][A-Za-z0-9]*(\[x\])?(:[A-Za-z][\w-]*)?)+/g) ?? [];
  return [...new Set(found.filter((f) => f.split(".")[0] === root))];
}

// The validator reports canonicals under http://hl7.org/fhir that it cannot
// resolve as errors, and these packages are no dependencies. The mapping
// therefore names the address of the specification page, which uses https.
const targetOf = (base) => base.replace("http://hl7.org/", "https://hl7.org/");

const remarkKey = (row) => `${row.phase} ${row.name} ${row.profile_or_url}`;

export function renderMappings(phase, elements, rows, source, remarks = new Map()) {
  const m = PHASES[phase];
  const names = new Set(elements.map((e) => e.name));
  const byId = Object.fromEntries(elements.map((e) => [e.id, e.name]));
  const blocks = [];
  for (const spec of SPECIFICATIONS) {
    const rules = new Set();
    for (const row of rows) {
      if (row.phase !== phase || !row.profile_or_url.startsWith(`${spec.base}/StructureDefinition/`)) continue;
      const name = row.id ? byId[row.id] : row.name;
      if (!names.has(name)) throw new Error(`mapping of "${row.name}": no such element in phase ${phase}`);
      const target = row.profile_or_url.split("/").pop();
      const paths = elementPaths(row.path, row.resource ? row.resource.split(/\W/)[0] : target);
      // A model repeats its name in the path. A profile does not.
      const map = row.resource ? [target, paths.join(", ")].filter(Boolean).join(": ") : (paths[0] ?? target);
      const key = remarkKey({ ...row, name });
      const remark = remarks.get(key);
      if (remark) remark.used = true;
      rules.add(`* ${name} -> "${fshString(map)}"${remark ? ` "${fshString(remark.comment)}"` : ""}`);
    }
    if (!rules.size) continue;
    blocks.push([`Mapping: ${m.id}To${spec.suffix}`, `Source: ${m.id}`, `Target: "${targetOf(spec.base)}"`, `Id: ${spec.id}`, `Title: "${spec.title}"`, `Description: "${DRAFT}"`, ...[...rules].sort()].join("\n"));
  }
  if (!blocks.length) return null;
  const head = [
    "// GENERATED by scripts/generate-logical-models.mjs. Do not edit by hand.",
    `// Source: mihub-lung-cancer-pathway-data-elements ${source.version}, commit ${source.commit}, catalog/mappings.csv (CC BY 4.0)`,
    "// Source: mappings/european-models.csv and mappings/mapping-remarks.csv of this repository",
  ].join("\n");
  return `${head}\n\n${blocks.join("\n\n")}\n`;
}

// Entries of care_process.pathway_refs of one element file. A label can go on in
// the next line, and quotes protect a label with a colon.
export function stepReferences(yamlText) {
  const block = yamlText.match(/^  pathway_refs:\n((?:  (?:- |  ).*\n)*)/m)?.[1] ?? "";
  return block.split(/^  - /m).slice(1).map((entry) => {
    const field = (name) => entry.match(new RegExp(`(?:^|\\n    )${name}: ((?:.|\\n      )*)`))?.[1].replace(/\n\s+/g, " ").replace(/^'(.*)'$/, "$1").replace(/''/g, "'").replace(/^"(.*)"$/, "$1");
    const ref = { model: field("model")?.replace(/\.bpmn$/, ""), element_id: field("element_id"), label: field("label") };
    if (Object.values(ref).some((v) => !v || v.includes(";"))) throw new Error(`unexpected entry of pathway_refs: ${entry}`);
    return ref;
  });
}

/** Table of the step references of all elements. The order is that of the elements, which are sorted by id. */
export function renderSteps(elements, yamlOf) {
  const rows = elements.filter((e) => PHASES[e.phase]).sort((a, b) => a.id.localeCompare(b.id, "en"))
    .flatMap((e) => stepReferences(yamlOf(e)).map((r) => [PHASES[e.phase].id.slice("MiHUB".length, -"DataElements".length), e.name, r.model, r.element_id, r.label]));
  return [["module", "element", "model", "element_id", "label"], ...rows].map((r) => r.join(";")).join("\n") + "\n";
}

export function generate(csvText, source, mappingTexts = [], remarkText = "") {
  const byPhase = {};
  for (const e of readElements(csvText)) (byPhase[e.phase] ??= []).push(e);
  const rows = mappingTexts.flatMap(readElements);
  const remarks = new Map((remarkText ? readElements(remarkText) : []).map((r) => [remarkKey(r), { comment: r.comment }]));
  const files = {};
  const mappings = {};
  const skipped = {};
  for (const [phase, elements] of Object.entries(byPhase)) {
    if (!PHASES[phase]) {
      skipped[phase] = elements.length;
      continue;
    }
    const name = `${PHASES[phase].module}.fsh`;
    files[name] = renderModel(phase, elements, source);
    const mapping = renderMappings(phase, elements, rows, source, remarks);
    if (mapping) mappings[name] = mapping;
  }
  const unused = [...remarks].filter(([, r]) => !r.used).map(([key]) => key);
  if (unused.length) throw new Error(`remark without a mapping: ${unused.join(", ")}`);
  return { files, mappings, skipped };
}

function main(argv) {
  const arg = (name) => {
    const i = argv.indexOf(name);
    return i >= 0 ? argv[i + 1] : undefined;
  };
  const catalog = arg("--catalog");
  const version = arg("--source-version");
  if (!catalog || !version) {
    console.error("usage: generate-logical-models.mjs --catalog <checkout> --source-version <tag> [--out <dir>]");
    process.exit(2);
  }
  const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
  const out = path.resolve(arg("--out") ?? path.join(root, "input/fsh"));
  const git = (...a) => execFileSync("git", ["-C", catalog, ...a], { encoding: "utf8" }).trim();
  const commit = git("rev-parse", "HEAD");
  if (git("rev-parse", `${version}^{commit}`) !== commit) {
    console.error(`error: the checkout is not at ${version}`);
    process.exit(1);
  }
  if (git("status", "--porcelain", "--", "catalog", "elements")) {
    console.error("error: the directories catalog and elements of the checkout have local changes");
    process.exit(1);
  }
  const read = (dir, name) => fs.readFileSync(path.join(dir, name), "utf8");
  const mappingTexts = [read(catalog, "catalog/mappings.csv"), read(root, "mappings/european-models.csv")];
  const { files, mappings, skipped } = generate(read(catalog, "catalog/data-dictionary.csv"), { version, commit }, mappingTexts, read(root, "mappings/mapping-remarks.csv"));
  for (const [dir, set] of [["logicals", files], ["mappings", mappings]]) {
    fs.mkdirSync(path.join(out, dir), { recursive: true });
    for (const [name, text] of Object.entries(set)) {
      fs.writeFileSync(path.join(out, dir, name), text);
      console.log(`wrote ${path.relative(root, path.join(out, dir, name))}`);
    }
  }
  const folder = Object.fromEntries(fs.readdirSync(path.join(catalog, "elements")).map((d) => [d.replaceAll("-", ""), d]));
  const steps = renderSteps(readElements(read(catalog, "catalog/data-dictionary.csv")), (e) => read(catalog, `elements/${folder[e.phase]}/${e.name}.yaml`));
  const table = path.join(arg("--out") ? out : path.join(root, "mappings"), "catalogue-steps.csv");
  fs.writeFileSync(table, steps);
  console.log(`wrote ${path.relative(root, table)}`);
  for (const [phase, n] of Object.entries(skipped)) console.log(`skipped phase ${phase}: ${n} element(s), no module assigned`);
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) main(process.argv.slice(2));
