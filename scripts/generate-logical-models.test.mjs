import test from "node:test";
import assert from "node:assert/strict";
import { parseCsv, readElements, generate, renderModel } from "./generate-logical-models.mjs";

const HEADER = "id*;phase*;label_de*;name*;definition_de*;datatype*;cardinality*";
const SOURCE = { version: "v1.2.3", commit: "a".repeat(40) };

test("parseCsv handles quotes, doubled quotes, separators and line breaks in a field", () => {
  const rows = parseCsv('a;"b;c";"d ""e"""\r\nf;"g\nh";i\n');
  assert.deepEqual(rows, [
    ["a", "b;c", 'd "e"'],
    ["f", "g\nh", "i"],
  ]);
});

test("readElements drops the markers of the header", () => {
  const [e] = readElements(`${HEADER}\nx.v1;followup;Label;someName;Definition;integer;0..1\n`);
  assert.deepEqual(e, { id: "x.v1", phase: "followup", label_de: "Label", name: "someName", definition_de: "Definition", datatype: "integer", cardinality: "0..1" });
});

test("generate writes one model per mapped phase and reports the others", () => {
  const csv = [HEADER, "a.v1;followup;B;bName;Def b;dateTime;0..*", 'c.v1;followup;"A ""x""";aName;"Def; a";Reference;1..1', "d.v1;palliative;P;pName;Def p;boolean;0..1", "e.v1;otherphase;Q;qName;Def q;string;0..1"].join("\n");
  const { files, skipped } = generate(csv, SOURCE);
  assert.deepEqual(Object.keys(files).sort(), ["aftercare.fsh", "palliative.fsh"]);
  assert.deepEqual(skipped, { otherphase: 1 });
  const fsh = files["aftercare.fsh"];
  assert.match(fsh, /^\/\/ GENERATED/);
  assert.match(fsh, /v1\.2\.3, commit a{40}/);
  assert.match(fsh, /^Logical: MiHUBAftercareDataElements\nId: MiHUBAftercareDataElements$/m);
  assert.ok(fsh.indexOf("* aName") < fsh.indexOf("* bName"), "elements are sorted by name");
  assert.match(fsh, /\* aName 1\.\.1 Reference\(Resource\) "A \\"x\\"" "Def; a"/);
  assert.match(fsh, /\* bName 0\.\.\* dateTime "B" "Def b"/);
});

test("renderModel refuses unknown types, cardinalities, names and duplicates", () => {
  const e = { id: "a.v1", name: "aName", label_de: "A", definition_de: "D", datatype: "integer", cardinality: "0..1" };
  assert.throws(() => renderModel("followup", [{ ...e, datatype: "Money" }], SOURCE), /unknown data type/);
  assert.throws(() => renderModel("followup", [{ ...e, cardinality: "2..3" }], SOURCE), /unknown cardinality/);
  assert.throws(() => renderModel("followup", [{ ...e, name: "a-name" }], SOURCE), /not a valid element name/);
  assert.throws(() => renderModel("followup", [e, e], SOURCE), /occurs twice/);
  assert.throws(() => renderModel("followup", [{ ...e, definition_de: "" }], SOURCE), /missing/);
});
