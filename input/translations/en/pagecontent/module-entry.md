The module **Initial entry** (short name `entry`) is a draft. It contains the sequence of the sub-pathway with its activities and [profiles](#profiles) for nine of the twelve data elements. Profiles for the X-ray, the CT and the result of the first imaging are still missing.

| | |
| --- | --- |
| Short name in identifiers | `entry`, for example `mihub-pr-entry-<name>` |
| Source | BPMN model [`lung-cancer-initial-entry-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-initial-entry-pathway.bpmn) of the patient pathway, release v0.7.0-rc.3 |
| Scope | From symptoms noticed or an incidental finding to referral into the clinical setting or the end of the work-up. |
| Status of the artifacts | `draft` |
| Planned status in version 1.0.0 | for trial use, once the model is accepted |

### Artifacts

| Artifact | Kind | Content |
| --- | --- | --- |
| [Sequence of the initial entry](PlanDefinition-mihub-pd-entry-workflow.html) | Workflow definition | All 23 tasks of the BPMN model as steps. Every step points to its activity definition. |
| [Data elements of the initial entry](StructureDefinition-MiHUBEntryDataElements.html) | Logical model | 12 data elements of the phase `initialentry` from the [catalogue of lung cancer data elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). The page [Logical models](logical-models.html) names its state. The model is generated from the catalogue and contains name, label, definition, data type and cardinality. Codes are not taken over yet. The labels and definitions of the elements are in German only. |

All data elements are author drafts and not clinically reviewed.

### Sequence

Steps, branchings, participants and order come from the BPMN model. A test compares the sequence with the model on every change. The column "Follows" holds the numbers of the steps and branchings before. The page [Pathway frame](module-pathway.html#order-and-branchings) explains how to read the branchings. Inputs and outputs are data elements of the catalogue. Their labels are in German only. The page [Pathway frame](module-pathway.html#inputs-and-outputs) describes how they are assigned. The conditions and the direction of the data are a proposal made by the AI. A clinical review is pending.

{% include steps-entry-en.md %}

### Guidelines and regulations

For each step the table names the places that the BPMN model states and further ones that the comparison with the source proposes. The page [Pathway frame](module-pathway.html#guidelines-and-regulations) names the versions and the method. A clinical review is pending.

{% include sources-entry-en.md %}

Findings of the comparison:

- For a nodule the S3 guideline recommends follow-up CTs from 5 mm to below 8 mm (6.33) and the pathological clarification above 8 mm (6.42). It does not name exactly 8 mm. The model starts the clarification at 8 mm.
- The model does not distinguish subsolid nodules (6.38 to 6.40). A PET-CT for a risk of malignancy above 10 percent (6.41) has no step of its own.
- The model does not show the way to surgery or radiotherapy without a biopsy before (6.43, 6.44).

### Profiles

The profiles cover the data from the first presentation and the basic laboratory tests to the outcome of the work-up. The examples describe a [synthetic person](Patient-mihub-exa-entry-patient.html) who presents with a cough.

| Data element | Profile | Example |
| --- | --- | --- |
| `pathwayEntryRoute` | [Route into the lung cancer pathway](StructureDefinition-mihub-pr-entry-route.html) | [Observation](Observation-mihub-exa-entry-route.html) |
| `presentingSymptom` | [Symptom at the first presentation](StructureDefinition-mihub-pr-entry-presenting-symptom.html) | [Observation](Observation-mihub-exa-entry-symptom-cough.html) |
| `initialClinicalEvaluation` | [Initial clinical evaluation](StructureDefinition-mihub-pr-entry-clinical-evaluation.html) | [Observation](Observation-mihub-exa-entry-clinical-evaluation.html) |
| `ecogPerformanceStatusInitialEntry` | [ECOG status at the first presentation](StructureDefinition-mihub-pr-entry-ecog-status.html) | [Observation](Observation-mihub-exa-entry-ecog-1.html) |
| `familyHistoryOfCancer` | [Cancer in the family](StructureDefinition-mihub-pr-entry-family-member-cancer.html) | [FamilyMemberHistory](FamilyMemberHistory-mihub-exa-entry-family-member-father.html) |
| `familyHistoryOfCancer` | [Statement on the family history](StructureDefinition-mihub-pr-entry-family-history.html) | [Observation](Observation-mihub-exa-entry-family-history-unknown.html) |
| `occupationalHistory` | [Occupational history](StructureDefinition-mihub-pr-entry-occupational-history.html) | [Observation](Observation-mihub-exa-entry-occupational-history.html) |
| `occupationalCarcinogenExposure` | [Occupational exposure to a lung carcinogen](StructureDefinition-mihub-pr-entry-carcinogen-exposure.html) | [Observation](Observation-mihub-exa-entry-carcinogen-asbestos.html) |
| `baselineLaboratoryPanel` | [Basic laboratory tests at the first work-up](StructureDefinition-mihub-pr-entry-laboratory-report.html) | [DiagnosticReport](DiagnosticReport-mihub-exa-entry-laboratory-report.html) |
| `initialEntryOutcome` | [Outcome of the outpatient work-up](StructureDefinition-mihub-pr-entry-outcome.html) | [Observation](Observation-mihub-exa-entry-outcome-referral.html) |

- The disease of a relative and a statement on the whole family have two profiles, because `FamilyMemberHistory` always demands a relationship. Name, date of birth and date of death of the relative are excluded. Text fields must not contain them either.
- The basic laboratory tests derive from ISiK 6.0.0. For each group of laboratory tests, the report refers to an observation according to `ISiKLaboruntersuchung`, and this observation refers to its single values. The [selection of the groups](ValueSet-mihub-vs-entry-laboratory-group.html) lists the groups that the catalogue names. The laboratory report of the MII core data set 2027.0.1 has the same structure. It also demands the order, the time of the release and the issuer of the report number.
- An entry that follows the profile for symptoms also fulfils the profile `finding-observation` of the MII module Symptom 2027.0.0. That profile has no further requirements.

### Open points

- Symptoms, findings of the examination, types of tumour and agents at work are text. The catalogue names codes of SNOMED CT for them. They come into the guide as soon as they are checked against the 2026 release of the Global Patient Set. Until then the initial clinical evaluation, the statements on the family, the emergency admission and the discharge from the follow-up have codes of this guide as well.
- The ECOG status has the LOINC code 89262-0 of the catalogue and a number as value. LOINC lists this code as a rating and has the code 89247-1 for the number, which mCODE uses. The MII module Oncology demands a coded value. The catalogue has to decide which one applies.
- The profiles for the X-ray, the CT and the result of the first imaging wait for the MII module Imaging 2027.0.0. It cannot be loaded yet, because two packages are missing.
- The onset of the symptoms is text in `note`. Whether it needs a field of its own is open in the catalogue.
- The catalogue has no value yet for an unknown entry route and none for "no exposure at work known".
- For data on relatives and on the occupation, the catalogue lists as open on which legal basis they are collected and who may read them.
- The catalogue has no document of its own for the feedback to the practice and for the recommendation to pulmonology or a centre. The steps name the findings and the recommended management instead.
- The way through the emergency department ends in the model without a further task.

The list of all artifacts is under [Artifacts](artifacts.html).
