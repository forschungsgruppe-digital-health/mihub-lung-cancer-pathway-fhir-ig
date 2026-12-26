import test from "node:test";
import assert from "node:assert/strict";
import { elementPaths, parseCsv, readElements, generate, renderModel, renderSteps, stepReferences } from "./generate-logical-models.mjs";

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

test("elementPaths keeps paths and drops codes, values and links", () => {
  const text = "Observation.component:Tumor_Verlauf.valueCodeableConcept = R; Observation.code (SNOMED 1234567 (alt), Observation.method); Observation.value[x] https://example.org/Observation.focus; Procedure.bodySite";
  assert.deepEqual(elementPaths(text, "Observation"), ["Observation.component:Tumor_Verlauf.valueCodeableConcept", "Observation.code", "Observation.value[x]"]);
  assert.deepEqual(elementPaths("EHDSPatient.name", "EHDSPatient"), ["EHDSPatient.name"]);
  assert.deepEqual(elementPaths("no path", "Observation"), []);
});

test("generate writes the mappings of the chosen specifications", () => {
  const csv = [HEADER, "a.v1;followup;A;aName;Def a;string;0..1", "b.v1;followup;B;bName;Def b;string;0..1", "c.v1;palliative;C;cName;Def c;string;0..1"].join("\n");
  const catalog = ["id;name;phase;position;standard;profile_or_url;resource;path;notes",
    "a.v1;aName;followup;1;mcode;http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-x;Observation (X);Observation.valueInteger = 1;n",
    "a.v1;aName;followup;2;mcode;http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-y;Extension;-;n",
    "a.v1;aName;followup;3;fhir-r4-base;http://hl7.org/fhir/StructureDefinition/Observation;Observation;Observation.code;n"].join("\n");
  const own = ["phase;name;profile_or_url;path", "followup;bName;http://www.xt-ehr.eu/fhir/models/StructureDefinition/EHDSPatient;EHDSPatient.name", "followup;aName;http://www.xt-ehr.eu/fhir/models/StructureDefinition/EHDSCarePlan;EHDSCarePlan"].join("\n");
  const { mappings } = generate(csv, SOURCE, [catalog, own]);
  assert.deepEqual(Object.keys(mappings), ["aftercare.fsh"]);
  const fsh = mappings["aftercare.fsh"];
  assert.match(fsh, /Mapping: MiHUBAftercareDataElementsToMCODE\nSource: MiHUBAftercareDataElements\nTarget: "https:\/\/hl7\.org\/fhir\/us\/mcode"/);
  assert.match(fsh, /\* aName -> "mcode-x: Observation\.valueInteger"\n\* aName -> "mcode-y"/);
  assert.match(fsh, /\* aName -> "EHDSCarePlan"\n\* bName -> "EHDSPatient\.name"/);
  assert.doesNotMatch(fsh, /Observation\.code/);
  assert.throws(() => generate(csv, SOURCE, [own.replace("bName", "xName")]), /no such element/);
});

test("generate writes the mappings to the modules of the MII core data set with their remarks", () => {
  const csv = [HEADER, "a.v1;followup;A;aName;Def a;string;0..1"].join("\n");
  const mii = "https://www.medizininformatik-initiative.de/fhir";
  const row = (url) => `a.v1;aName;followup;1;mii;${url};Observation;Observation.component:percentPredicted.valueQuantity = LOINC 1;n`;
  const catalog = ["id;name;phase;position;standard;profile_or_url;resource;path;notes",
    row(`${mii}/modul-lungenfunktion/StructureDefinition/mii-pr-x`),
    row(`${mii}/ext/modul-pro/StructureDefinition/mii-pr-y`),
    row(`${mii}/core/modul-prozedur/StructureDefinition/Procedure`)].join("\n");
  const remark = `phase;name;profile_or_url;comment\nfollowup;aName;${mii}/ext/modul-pro/StructureDefinition/mii-pr-y;"Nur für ""A""."\n`;
  const fsh = generate(csv, SOURCE, [catalog], remark).mappings["aftercare.fsh"];
  assert.match(fsh, /Target: "https:\/\/www\.medizininformatik-initiative\.de\/fhir\/modul-lungenfunktion"/);
  assert.match(fsh, /\* aName -> "mii-pr-x: Observation\.component:percentPredicted\.valueQuantity"$/m);
  assert.match(fsh, /\* aName -> "mii-pr-y: Observation\.component:percentPredicted\.valueQuantity" "Nur für \\"A\\"\."$/m);
  assert.deepEqual(fsh.match(/^Id: .*$/gm), ["Id: mii-pro", "Id: mii-lungenfunktion"]);
  assert.throws(() => generate(csv, SOURCE, [catalog], remark.replace("mii-pr-y", "mii-pr-z")), /remark without a mapping/);
});

test("stepReferences reads the entries, also with a label in two lines or in quotes", () => {
  const yaml = ["care_process:", "  trigger: x", "  pathway_refs:", "  - model: lung-a.bpmn", "    element_id: Activity_1", "    label: Befunde besprechen und", "      weiter", "  - model: lung-b.bpmn", "    element_id: Gateway_2", "    label: 'Weiter: ''ja''?'", "  notes: n", "evidence:", "  - model: other", ""].join("\n");
  const refs = [{ model: "lung-a", element_id: "Activity_1", label: "Befunde besprechen und weiter" }, { model: "lung-b", element_id: "Gateway_2", label: "Weiter: 'ja'?" }];
  assert.deepEqual(stepReferences(yaml), refs);
  assert.deepEqual(stepReferences("care_process:\n  trigger: x\n"), []);
  assert.throws(() => stepReferences(yaml.replace("    element_id: Activity_1\n", "")), /unexpected entry/);
  assert.equal(renderSteps([{ id: "b", phase: "followup", name: "bName" }, { id: "a", phase: "otherphase", name: "aName" }], () => yaml).split("\n")[1], "Aftercare;bName;lung-a;Activity_1;Befunde besprechen und weiter");
});
