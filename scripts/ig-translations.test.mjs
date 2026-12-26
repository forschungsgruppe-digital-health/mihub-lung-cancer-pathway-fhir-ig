import assert from "node:assert/strict";
import test from "node:test";
import { english, MARKER, readPo, withTitles } from "./ig-translations.mjs";

const PO = `# comment\n#: ImplementationGuide.title\nmsgid "Leitfaden \\"A\\""\nmsgstr "Guide \\"A\\""\n`;

test("english reads the English translation of an element", () => {
  const translation = (lang, content) => ({ url: "http://hl7.org/fhir/StructureDefinition/translation", extension: [{ url: "lang", valueCode: lang }, { url: "content", valueString: content }] });
  assert.equal(english({ extension: [translation("fr", "x"), translation("en", "Plan")] }), "Plan");
  assert.equal(english({ extension: [translation("fr", "x")] }), undefined);
  assert.equal(english(undefined), undefined);
});

test("readPo reads entries with quotation marks", () => {
  assert.deepEqual([...readPo(PO)], [['Leitfaden "A"', 'Guide "A"']]);
});

test("withTitles writes a sorted block, keeps the entries above it and does not grow", () => {
  const titles = new Map([["Zweites", "Second"], ["Erstes", "First"], ['Leitfaden "A"', "Other"]]);
  const once = withTitles(PO, titles);
  assert.ok(once.startsWith(PO.trimEnd()));
  assert.deepEqual([...readPo(once.split(MARKER)[1])], [["Erstes", "First"], ["Zweites", "Second"]]);
  assert.equal(withTitles(once, titles), once);
  assert.equal(withTitles(once, new Map()), PO);
});
