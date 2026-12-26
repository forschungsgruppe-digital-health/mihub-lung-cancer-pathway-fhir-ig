# Conventions

`node scripts/convention-check.mjs` checks the rules marked C1 to C14. Run SUSHI first.

## Identifiers (C8, C9)

| Thing | Rule | Example |
| --- | --- | --- |
| Package id and id of the IG | `de.mihub.<slug>` | `de.mihub.lung-cancer-pathway` |
| Canonical | `https://mihub.digital/fhir/<slug>` (C3) | |
| Resource id | `mihub-<kind>-<module>-<name>`, lowercase, at most 64 characters | `mihub-pr-screening-smoking-status` |
| Resource name | English, `MiHUB_<KIND>_<Module>_<Name>` | `MiHUB_PR_Screening_SmokingStatus` |
| Logical model | `MiHUB<Module><Name>` in UpperCamelCase without separators. Id, name and the last part of `url` and `type` are the same word | `MiHUBScreeningDataElements` |

Kinds: `pr` profile, `ext` extension, `vs` ValueSet, `cs` CodeSystem, `cm` ConceptMap, `sm` StructureMap, `pd` PlanDefinition, `ad` ActivityDefinition, `qst` Questionnaire, `cps` CapabilityStatement, `od` OperationDefinition, `exa` example and every other instance.

### Why logical models differ

The id of a logical model becomes the first part of every element path. The invariant `eld-20` of FHIR allows only letters and digits there. An id with hyphens gives one warning per element.

| Source | Identifier of a logical model | Hyphens in the element path |
| --- | --- | --- |
| EHDS models of Xt-EHR (`xtehr.eu.ehds.models` 1.0.0) | `EHDSCarePlan`. Id, name, `url` and `type` end with the same word | no |
| HL7 Europe, the FHIR side of the EEHRxF (`hl7.fhir.eu.laboratory` 0.1.1, `hl7.fhir.eu.hdr` 0.1.0-ballot, `cancer-common` 1.0.0-ballot) | `LabReport`, `CancerStage`. The final guides hold no models of their own and use the EHDS models | no |
| xShare (`hl7-eu/xshare-careplan` 0.1.0) | `CarePlanXShare` | no |
| Medical Informatics Initiative | `mii-lm-<module>`. Several modules set `type` to a separate word such as `Person` | partly |
| gematik | no common pattern, for example `GEM-ERP-LOG-MedicationDispense` and `VSDDatensatzGKV` | partly |
| KBV MIO | the nine packages checked hold no logical models | |

The rule follows the European pattern. The prefix `MiHUB` takes the place of `EHDS`. Checked on 2026-12-25 in the packages of https://packages.fhir.org and in the repositories of the publishers.

A resource whose canonical lies outside the canonical of the IG needs an entry under `special-url` in `sushi-config.yaml`.

## Versions (C2, C5, C13)

SemVer. Pre-releases are `-alpha.N`, `-ballot.N` and `-rc.N` and nothing else, so that versions sort correctly. Release Please writes the version. While the major version is 0, a breaking change raises the minor version.

Dependencies carry exact versions. `current`, `latest`, `dev` and `x` ranges fail the check.

Every artifact states its version algorithm (SemVer) through the extension `artifact-versionAlgorithm`. The RuleSets `Publisher` and `PublisherInstance` set it.

Every PlanDefinition and ActivityDefinition carries `url`, `version`, `title` and `description` (C13). That is the minimum of the shareable profiles of CRMI. The guide does not depend on CRMI. `insert DefinitionVersion` sets the version, and Release Please raises it.

## Order of the steps of a pathway (C14)

`relatedAction` states the order of the steps, branchings and branches. `before-start` leads on to the named action. `before-end` stands for a message to a step that begins in another way. [ADR 0005](adr/0005-branchings-in-the-workflow-definitions.md) holds the reasons and the rules for reading. The ids are unique, every `actionId` names an existing action, and the order has no cycle, neither through a branch nor through a message. The FHIR validator 6.5.7 reports a repeated id, but accepts an unknown `actionId` and a cycle. Tested on 2026-12-25. Describe a repetition in the text of the step or branch or as the timing of the step, not as a way back.

## Pathway definitions and BPMN models

`scripts/extract-bpmn-tasks.mjs` writes two tables from a checkout of the models. Do not edit them by hand.

- `mappings/bpmn-tasks.csv` lists the tasks of all nine BPMN models with name and participant.
- `mappings/bpmn-branches.csv` has one row per way out of a gateway with more than one way out, and one per start event that no other participant triggers. `kind` is the type of the gateway or `start`. `label` is the text at the way out, `event` the event that chooses it and `end` the end event it leads to.

Three columns of both tables name what follows. `next` holds the next tasks, gateways and awaited events. `message` holds tasks that receive a message but begin in another way. `back` holds the targets of the flows that lead back. The table `WAYS_BACK` in the script names these flows.

`scripts/bpmn-coverage.test.mjs` compares the workflow definitions with both tables:

- Every task is in exactly one step. Title and participant of the step match the task. A sub-process is not a step. Its tasks are steps, and their text names the sub-process.
- Every gateway with more than one way out is one branching with the same choice, participant and label, and every way out is one branch. A gateway whose ways out all lead to one step is no branching. The constants `GATEWAYS` and `NO_LABEL` in the test hold the titles for a gateway or a way out without a label.
- Steps, branchings and branches have the order, messages and events of the model. A time limit may name a later step than the next one.
- The end of a branch has the name of the end event. A way back is text and not in the order. The text of the branch that goes back starts with "Rücksprung:". The way back of a task is in the text of the step that it leaves or enters.

Every input and output needs a basis:

- `mappings/catalogue-steps.csv` holds the references of the catalogue to tasks, gateways and events of the models. `scripts/generate-logical-models.mjs` writes it. Do not edit it by hand.
- `mappings/step-data-elements.csv` holds every entry that does not rest on a reference to the task itself. The column `basis` is `catalogue` for an element at a gateway or event next to the step, `model` for a data object or message of the model and `proposal` for everything else. Edit it by hand.

`scripts/pathway-data-elements.test.mjs` checks that every input and output is an element of a logical model and has a basis, and that no reference of the catalogue is missing. A step that only asks for an examination uses the RuleSet `DataRequest`.

`mappings/step-sources.csv` holds the places in guidelines and regulations at the steps. The column `origin` tells whether the model names the place (`model`) or the comparison with the source proposes it (`proposal`). A row can hold the grade, the status and the page. The remark of a proposal says in own words what the place is about. Do not copy the text of a guideline. After a change run `node scripts/step-sources.mjs`. It writes the lines `insert Source...` of the workflow definitions and the tables `input/includes/sources-*.md`. `scripts/step-sources.test.mjs` fails when they do not match the file.

State the steps and branchings with the RuleSets in `input/fsh/rulesets/pathway-steps.fsh`. The tests read these calls. Place a branching after the last action that leads to it. The numbers in the tables follow this position. After a change run `node scripts/pathway-steps.mjs`. It writes the tables of the module pages to `input/includes/steps-*.md`, one for the steps and one for the branchings.

## Negative examples

A profile that accepts everything passes the build. `tests/negative/cases.json` therefore holds one change per rule that turns a valid example into an invalid one, with the message the validator must report. Every profile needs at least one case and every invariant is named in a case. `scripts/negative-examples.test.mjs` checks both.

```bash
node scripts/negative-examples.mjs --validator validator_cli.jar --package output/package.tgz
```

The job `Negative examples` in `ig-build.yml` runs the same command.

## Questionnaires

A question names the data element it asks for through `insert ScreeningElement(<element>)`. `scripts/questionnaire.test.mjs` checks the names and that the questionnaire asks for every output of the steps it belongs to. The list `notAsked` in the test names the exceptions.

`tests/questionnaire/smoking-cases.json` holds the cases for the calculation of duration and pack-years. The validator evaluates the expressions of the built package. The job `Negative examples` runs the same command.

```bash
node scripts/questionnaire-calculation.mjs --validator validator_cli.jar --package output/package.tgz
```

## Data profiles

- A profile follows one data element of the catalogue or a few that belong together. Definition, cardinality and target resource come from the catalogue. The table on the module page names element, profile and example.
- The code is the standard code that the catalogue names. A code of SNOMED CT also has to be in the allowlist. Without such a code it is a code of `MiHUB_CS_<Module>_DataElement`, which is the name of the element. The profile fixes a pattern, so an instance can carry a standard code as well.
- A value that the catalogue codes with SNOMED CT is text until its codes are in the allowlist. Until then the element has no binding. In a short list of answers a code of the guide stands in for the missing one.
- A binding is `required` only when the catalogue calls the list of values complete or the choice belongs to the structure of the profile.
- Data without an element in FHIR R4 use an extension of HL7 where one fits. The guide defines its own extension only when there is none.
- Steps of a workflow name the profile of each input and output. An element with two profiles, such as `familyHistoryOfCancer`, has two entries at a step.
- `scripts/data-profiles.test.mjs` compares the tables of the module pages with the profiles, the examples and the steps. The page `profiles.md` lists every profile.

## Language (C4, C7)

German is the default language of the IG and the binding text. English is the translation. The page `translationinfo.md` names what exists in German only.

- German pages are in `input/pagecontent`. Every page has an English page of the same name in `input/translations/en/pagecontent`.
- The menu exists twice: `input/includes/menu.xml` and `input/translations/en/includes/menu.xml`.
- Title and description of the IG and the titles of the pages are translated in `input/translations/en/ImplementationGuide-<id>.po`. The `msgid` must equal the German text in `sushi-config.yaml`. The publisher finds the file by its name. It reports neither a wrong name nor a text without a translation, which is why the check looks for both.
- Titles and descriptions of artifacts are German. The RuleSet `Translation` adds the English text. The publisher does not use it for headings, breadcrumbs and the list of artifacts. It takes these from the `.po` file. Run `node scripts/ig-translations.mjs` after SUSHI when a title has changed. The script writes the English titles to the end of the file.
- An example has no field for a translated title. Add title and description of an example to the upper part of the `.po` file.
- Names of resources, ids and elements are English.

## Template (C6)

`ig.ini` names `ig-template-mihub` by the URL of a release tag. The same URL is listed under `trustedTemplates` in `.github/fhir-settings.json`. No branch, no `#current`, no local copy.

`input/includes/fragment-header.html` overrides the file of the same name in the template. It is an unchanged copy with the notice on AI generation and pending human review at the end. A new template version needs a new copy. Change the notice and the table on the start page when a review is finished.

`input/liquid/plandefinition-action.html` overrides a file of the base template `fhir2.base.template` 1.1.1 (checked on 2026-12-26). The original prints every nested action twice and leaves out `relatedAction`. The copy prints each branch once and names what follows an action. Delete it when the template does the same.

## Terminology and licences (C10, C11)

1. Check the licence of a code system before you use it. Record publisher, licence, source and what implementers need on the page `terminology.md`.
2. An artifact that uses codes of SNOMED CT, LOINC, ICD-10-GM, OPS or ICD-O-3 carries the notice of the publisher in `copyright`. The RuleSets `SnomedLicense`, `LoincLicense`, `Icd10GmSource`, `OpsSource` and `IcdO3Source` hold the wording. It belongs to the publishers. `copyright` is one field: for several code systems join the notices unchanged.
3. From SNOMED CT only codes of the Global Patient Set. Every SNOMED CT code in generated resources, in `input/resources` and in pages must be listed in `terminology/snomed-gps-allowlist.txt`. Filters and includes of the whole code system fail, because they cannot be checked against the list. For a concept outside the Global Patient Set use another code system or leave `TODO(MS)`.
4. Check the list against a release of the Global Patient Set before you add a code. Download the release from https://www.snomed.org/gps and keep it outside the repository. Then run `node scripts/convention-check.mjs --gps-file <path>/der2_Refset_GPSSimpleSnapshot_INT_<date>.txt`, or set `SNOMED_GPS_FILE`. The check fails on a listed code that is not an active member. The release of 2025-07-01 has 29,577 active members. Never commit the release or parts of it.
5. TNM (UICC) and Lung-RADS (ACR) have no open licence and no notice to copy. Both publishers ask for a permission request. Without a written permission an artifact binds to a category code only and names the edition. It contains no definitions, criteria, stage groupings or tables of these works.
6. No full content of code systems that require a licence in the repository. Refer to codes. Never commit `input-cache/` or a terminology cache.
7. Download conditions of third parties are accepted by the maintainer only and recorded in an ADR.

## Workflows (C12)

Actions and reusable workflows are pinned to a full commit SHA with the version as comment. No workflow refers to a repository of the Medical Informatics Initiative.

## Placeholders (C1)

No placeholder in double curly braces is left after `scripts/new-ig.mjs` has run.

## Open content

What is not known stays as `TODO(MS): ...` or `TODO(Partner: <short name>)`. Do not guess identifiers, codes, persons, licences or approvals. A module without confirmation by its domain experts stays in status `draft`.
