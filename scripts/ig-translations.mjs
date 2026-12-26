#!/usr/bin/env node
// English titles of the artifacts for headings, breadcrumbs and the list of
// artifacts. The IG Publisher takes these from the name of the resource in the
// ImplementationGuide. It translates that name with the .po file of the guide
// only and does not look at the translated title of the artifact.
//
//   node scripts/ig-translations.mjs     after SUSHI, writes the entries
//
// The entries of the title, the pages and the examples are kept by hand above
// the marker. The block below the marker comes from the English titles in the
// FSH sources. Rule C7 of convention-check.mjs finds a missing or old entry.
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

export const MARKER = "# Written by scripts/ig-translations.mjs. Do not edit below this line.";
const TRANSLATION = "http://hl7.org/fhir/StructureDefinition/translation";
const GENERATED = "fsh-generated/resources";

/** The English text of a primitive element, for example json._title. */
export function english(primitive) {
  for (const e of primitive?.extension ?? []) {
    if (e.url !== TRANSLATION) continue;
    const part = (url) => { const x = e.extension?.find((p) => p.url === url); return x && Object.entries(x).find(([k]) => k.startsWith("value"))?.[1]; };
    if (part("lang") === "en") return part("content");
  }
  return undefined;
}

/** The entries of a .po file: msgid to msgstr. Reads one line per string, as in this repository. */
export function readPo(text) {
  const quoted = (key) => new RegExp(`^${key} ("(?:[^"\\\\]|\\\\.)*")$`);
  const out = new Map(); let id;
  for (const line of text.split("\n")) {
    const mId = line.match(quoted("msgid")); const mStr = line.match(quoted("msgstr"));
    if (mId) id = JSON.parse(mId[1]);
    else if (mStr && id !== undefined) { out.set(id, JSON.parse(mStr[1])); id = undefined; }
  }
  return out;
}

/** Texts of the ImplementationGuide that need an entry. `titles` are the English titles of the artifacts. */
export function guideTexts(root, igId) {
  const read = (file) => JSON.parse(fs.readFileSync(path.join(root, GENERATED, file), "utf8"));
  const ig = read(`ImplementationGuide-${igId}.json`);
  const texts = new Set([ig.title, ig.description]); const titles = new Map();
  const pages = (p) => { if (p?.title) texts.add(p.title); (p?.page ?? []).forEach(pages); };
  // The publisher adds the first page itself, see toc.html. Its title is not ours.
  (ig.definition?.page?.page ?? []).forEach(pages);
  for (const r of ig.definition?.resource ?? []) {
    const file = `${r.reference.reference.replace("/", "-")}.json`;
    const title = fs.existsSync(path.join(root, GENERATED, file)) ? english(read(file)._title) : undefined;
    texts.add(r.name);
    if (title) titles.set(r.name, title);
    // An example has no translated description of its own.
    else if (r.description) texts.add(r.description);
  }
  texts.delete(undefined);
  return { texts, titles };
}

/** The .po file with a new block below the marker. */
export function withTitles(po, titles) {
  const manual = po.split(MARKER)[0].trimEnd();
  const known = readPo(manual);
  const entries = [...titles].filter(([de]) => !known.has(de)).sort(([a], [b]) => (a < b ? -1 : 1))
    .map(([de, en]) => `#: ImplementationGuide.definition.resource.name\nmsgid ${JSON.stringify(de)}\nmsgstr ${JSON.stringify(en)}\n`);
  return entries.length ? `${manual}\n\n${MARKER}\n\n${entries.join("\n")}` : `${manual}\n`;
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  const root = path.join(path.dirname(fileURLToPath(import.meta.url)), "..");
  const file = fs.readdirSync(path.join(root, "input/translations/en")).find((f) => /^ImplementationGuide-.+\.po$/.test(f));
  const target = path.join(root, "input/translations/en", file);
  const { titles } = guideTexts(root, file.replace(/^ImplementationGuide-|\.po$/g, ""));
  fs.writeFileSync(target, withTitles(fs.readFileSync(target, "utf8"), titles));
  console.log(`${titles.size} titles in ${file}`);
}
