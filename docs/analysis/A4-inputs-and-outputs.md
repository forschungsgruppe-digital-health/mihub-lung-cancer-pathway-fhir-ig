# A4 — Inputs and outputs of the steps

- Status: proposal, the clinical review is pending
- Date: 2026-12-26
- Sources: [catalogue of data elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements), branch `dev`, commit `5a1c64c128417afecfe3d8ef355b8d533964b5bf`. [BPMN models](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway) v0.7.0-rc.3.

## Question

Which data elements does each step of the pathway need, and which does it produce?

## Method

The catalogue names tasks, gateways and events of the BPMN models for 165 of its 175 elements. AI wrote the references of 109 elements, and the maintainer approved them on 2026-12-25. The catalogue rates 61 of them as certain, 29 as probable and 19 as coarse. Section 39 of its audit log holds the reasons.

1. `scripts/generate-logical-models.mjs` writes the references to `mappings/catalogue-steps.csv`. It has 356 rows. 297 name a task, 59 a gateway or an event.
2. Every element is an input or an output of the task that the catalogue names. The catalogue does not state the direction, so the guide assigns it. A step that collects, measures, assesses or decides produces the data. A step that reads, discusses or passes on the data needs it.
3. A step that asks for an examination or a service has the request as its output. The type of the entry is `ServiceRequest`. The step that performs the examination produces the result.
4. An element at a gateway or an event belongs to a step next to it.
5. Data objects and messages of the models add inputs and outputs that the catalogue does not name.
6. Where the order of the steps requires the data and neither source names it, the entry is a proposal. The tables of the guide mark it with an asterisk.

`mappings/step-data-elements.csv` holds the basis of every entry that does not rest on a reference to the task itself. `scripts/pathway-data-elements.test.mjs` checks that no reference of the catalogue is missing and that every other entry has a basis.

## Result

| Model | Steps | Steps with data | Inputs | Outputs | Requests among them | Catalogue, at the task | Catalogue, at a gateway or event | Data object of the model | Proposal |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Overarching pathway | 13 | 10 | 18 | 31 | 0 | 13 | 2 | 34 | 0 |
| Initial entry | 23 | 20 | 28 | 39 | 1 | 34 | 18 | 13 | 2 |
| Screening | 27 | 26 | 36 | 60 | 0 | 74 | 17 | 3 | 2 |
| Diagnostic work-up | 28 | 16 | 8 | 26 | 0 | 14 | 0 | 19 | 1 |
| Treatment planning | 18 | 9 | 10 | 7 | 0 | 6 | 0 | 8 | 3 |
| Treatment | 22 | 17 | 16 | 49 | 0 | 45 | 2 | 11 | 7 |
| Study inclusion | 67 | 11 | 8 | 5 | 0 | 0 | 0 | 12 | 1 |
| Aftercare | 25 | 24 | 38 | 83 | 20 | 76 | 13 | 27 | 5 |
| Palliative care | 17 | 13 | 18 | 25 | 0 | 31 | 9 | 2 | 1 |
| Sum | 240 | 146 | 180 | 325 | 21 | 293 | 61 | 129 | 22 |

164 of the 175 elements occur at a step. An element counts once per step and direction. `familyHistoryOfCancer` has two profiles and therefore two entries at each of its seven places.

## Elements without a step

| Element | Reason |
| --- | --- |
| `administrativeGender`, `birthYear`, `patientName`, `patientContactMasterData`, `responsiblePrimaryCarePhysician`, `coTreatingProviderContact` | Master data. The models have no task that records them |
| `decisionAidResponse` | The person fills in the decision aid. The model has no task for it |
| `participantExperienceFeedback` | The model has no survey of the participants |
| `screeningCaseConference` | The model has no case conference before the work-up |
| `structuredSurveillancePlan` | The treatment model has no task that creates the plan for the monitoring in stage IV |
| `screeningProgramEnrolment` | The catalogue names only an end event of the aftercare |

## Data objects of the models without a data element

| Model | Data objects |
| --- | --- |
| Diagnostic work-up, treatment planning | molecular status, consent to the CT and to the biopsy |
| Treatment planning | lung function before the treatment with its predicted postoperative values, decision of the person |
| Overarching pathway | structured care plan, patient information material |
| Study inclusion | consent, order form, tumour cell content, human genetic report, drug screening, shipment of the material, questionnaire on the quality of life |
| Screening | image data. The examination itself stands in for them |

The treatment plan and the recommendation of the molecular tumour board are covered by `tumorBoardDecision`.

## Findings on the models

Section 39.6 of the audit log of the catalogue lists places where a model seems to be incomplete or contradictory. In the aftercare model the two ways out of the gateway on further treatment look swapped, and the question about a recurrence is reached only after unremarkable imaging. The treatment model has a monitoring for immunotherapy only. It always ends with the transition to the aftercare, while the overarching model leads to the palliative care after a therapy that is not curative. In the palliative care model the dying phase follows only on a high complexity. The workflow definitions do not correct them.

## Open points

- The direction of every entry is a proposal of the AI.
- The type of an entry is that of the profile of this guide for the element. Without a profile it is the first FHIR resource that the catalogue maps the element to. For some elements another resource of the catalogue fits as well. `postTherapyComplication`, for example, is a `Procedure` there first and a `Condition` or an `AdverseEvent` after that. The data element is decisive and the type is a hint until a profile exists.
- The labels of the data elements exist in German only.

## Recommendation

Review the direction together with the clinical partners, one sub-pathway at a time. Start with the entries that the catalogue rates as coarse and with the 22 proposals. Add the missing data objects to the catalogue and not to this guide.

## Question

Which of the data objects without a data element does the catalogue need before the first validated draft?
