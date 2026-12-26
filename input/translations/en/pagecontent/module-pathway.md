The module **Pathway frame** (short name `pathway`) is a draft.

| | |
| --- | --- |
| Short name in identifiers | `pathway`, for example `mihub-pr-pathway-<name>` |
| Source | BPMN model [`lung-cancer-overarching-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-overarching-pathway.bpmn) of the patient pathway, release v0.7.0-rc.3 |
| Scope | From access to care to the end of care, no lung carcinoma, screening cycle ended or no participation. |
| Status of the artifacts | `draft` |
| Planned status in version 1.0.0 | for trial use, once the model is accepted |

### Artifacts

| Artifact | Kind | Content |
| --- | --- | --- |
| [Pathway definition](StructureDefinition-mihub-pr-pathway-pathway-definition.html) | Profile on `PlanDefinition` | Pathway as the list of its sub-pathways, without an order |
| [Workflow definition](StructureDefinition-mihub-pr-pathway-workflow-definition.html) | Profile on `PlanDefinition` | Steps of a pathway or sub-pathway with order, participants, time limits, inputs, outputs and sources |
| [Activity definition](StructureDefinition-mihub-pr-pathway-activity-definition.html) | Profile on `ActivityDefinition` | Single activity of the pathway |
| [Data element](StructureDefinition-mihub-ext-pathway-data-element.html) | Extension on `DataRequirement` | Reference of an input or output to an element of the logical models |
| [Pathway instance](StructureDefinition-mihub-pr-pathway-care-plan.html) | Profile on `CarePlan` | Pathway of a person |
| [Pathway task](StructureDefinition-mihub-pr-pathway-task.html) | Profile on `Task` | Task in the pathway of a person |
| [Lung cancer patient pathway](PlanDefinition-mihub-pd-pathway-lung-cancer.html) | Pathway definition | The eight sub-pathways with a reference to their sequence |
| [Sequence of the patient pathway](PlanDefinition-mihub-pd-pathway-lung-cancer-workflow.html) | Workflow definition | The 13 tasks of the overarching model as steps |
| [Pathway instance](CarePlan-mihub-exa-pathway-care-plan.html) and [Pathway task](Task-mihub-exa-pathway-task.html) | Examples | Synthetic, a person in the screening |

### Structure

The pathway, its sequence and its activities are separate artifacts. The separation follows CPG-on-FHIR.

1. The **pathway definition** names the sub-pathways and points to their sequence.
2. The **workflow definition** holds the steps. In `action.documentation` every step carries the id of its task in the BPMN model and, where known, the legal basis or the guideline.
3. The **activity definition** describes what is to be done in a step. In the pathway of a person it becomes a [pathway task](StructureDefinition-mihub-pr-pathway-task.html).

Only `relatedAction` with the relationship `before-start` states the order. Conditions and ways back are text in the description of the step and not machine-readable.

### State of the sub-pathways

The frame covers all sub-pathways of the pathway model. Their sequences are drafts, even where the model is accepted. The acceptance applies to the BPMN model and not to its implementation in FHIR.

| Sub-pathway | Steps | Activity definitions | State of the BPMN model |
| --- | --- | --- | --- |
| [Initial entry](module-entry.html) | 23 | yes | accepted on 16 November 2026 |
| [Early detection](module-screening.html) | 27 | yes | accepted on 16 November 2026 |
| [Diagnostics](module-diagnostic.html) | 28 | yes | under acceptance, version of 3 December 2026 |
| [Treatment planning](module-planning.html) | 18 | yes | under acceptance, version of 3 December 2026 |
| [Treatment](module-treatment.html) | 22 | yes | under acceptance, version of 3 December 2026 |
| [Study inclusion](study-inclusion.html) | 67 | no | from the earlier project MiHUBx, no acceptance intended |
| [Aftercare](module-aftercare.html) | 25 | yes | under review, no acceptance yet, version of 15 December 2026 |
| [Palliative care](module-palliative.html) | 17 | yes | unfinished draft without acceptance |

### Overarching sequence

Steps, participants and order come from the BPMN model. The column "Follows" holds the numbers of the steps before. Inputs and outputs are data elements of the catalogue. They appear only where the model names a matching data object. Their labels are in German only. A test compares the sequence with the model on every change. The authors assigned the direction of the data, the conditions and the sources. A clinical review is pending. The model names only the care network as the participant, so the participants are missing.

{% include steps-pathway-en.md %}

The waiting time for the diagnostic work-up of less than two weeks is a time limit in the sequence. It comes from the model.

The following data objects of the model have no data element in the catalogue: treatment plan, structured care plan, recommendations of the molecular tumour board and patient information material. For the follow-up plan the data element only states whether a plan exists.

### Relation to CPG-on-FHIR and CRMI

The profiles are lean on purpose. They take over the separation and most required elements of CPG-on-FHIR 2.0.0 and the minimum of the shareable profiles of CRMI 2.0.0. They do not derive from them, and the guide depends on neither package. The mapping is on the tab "Mappings" of the profiles. This decision is provisional.

The list of all artifacts is under [Artifacts](artifacts.html).
