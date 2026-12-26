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
| [Workflow definition](StructureDefinition-mihub-pr-pathway-workflow-definition.html) | Profile on `PlanDefinition` | Steps and branchings of a pathway or sub-pathway with order, participants, time limits, inputs, outputs and sources |
| [Activity definition](StructureDefinition-mihub-pr-pathway-activity-definition.html) | Profile on `ActivityDefinition` | Single activity of the pathway |
| [Data element](StructureDefinition-mihub-ext-pathway-data-element.html) | Extension on `DataRequirement` | Reference of an input or output to an element of the logical models |
| [Selection of the branches](ValueSet-mihub-vs-pathway-branch-selection.html) | ValueSet | Which branches of a branching run |
| [Relationships in a sequence](ValueSet-mihub-vs-pathway-step-relationship.html) | ValueSet | Order and messages |
| [Pathway instance](StructureDefinition-mihub-pr-pathway-care-plan.html) | Profile on `CarePlan` | Pathway of a person |
| [Pathway task](StructureDefinition-mihub-pr-pathway-task.html) | Profile on `Task` | Task in the pathway of a person |
| [Lung cancer patient pathway](PlanDefinition-mihub-pd-pathway-lung-cancer.html) | Pathway definition | The eight sub-pathways with a reference to their sequence |
| [Sequence of the patient pathway](PlanDefinition-mihub-pd-pathway-lung-cancer-workflow.html) | Workflow definition | The 13 tasks and 11 branchings of the overarching model |
| [Pathway instance](CarePlan-mihub-exa-pathway-care-plan.html) and [Pathway task](Task-mihub-exa-pathway-task.html) | Examples | Synthetic, a person in the screening |

### Structure

The pathway, its sequence and its activities are separate artifacts. The separation follows CPG-on-FHIR.

1. The **pathway definition** names the sub-pathways and points to their sequence.
2. The **workflow definition** holds the steps and branchings. In `action.documentation` every step carries the id of its task in the BPMN model and, where known, the legal basis or the guideline. A branching carries the id of its gateway there. Inputs and outputs are in `action.input` and `action.output`.
3. The **activity definition** describes what is to be done in a step. In the pathway of a person it becomes a [pathway task](StructureDefinition-mihub-pr-pathway-task.html).

### Order and branchings

`relatedAction` states the order. A gateway of the BPMN model with more than one way out is an action of its own in the sequence, the branching. Its branches are actions inside it. `selectionBehavior` tells whether they run at the same time or are alternatives:

| Gateway in the BPMN model | `selectionBehavior` | Which branches run |
| --- | --- | --- |
| exclusive | `exactly-one` | exactly one |
| event-based | `exactly-one` | the one whose event happens first. The event is in `trigger`. |
| parallel | `all` | all at the same time |
| inclusive | `one-or-more` | one or more |

How to read a sequence:

- If an action names several others that follow, all of them begin.
- If an action follows several others, it waits for all that the sequence reaches. A branch that is not taken holds nothing up.
- `before-start` leads on to the next action. `before-end` stands for a message to a step that begins in another way. The message has to arrive before that step ends.
- A `trigger` at a step or branching names the event that starts the sequence there.
- The position of an action in the list has no meaning.

Conditions, ends and ways back are text in the descriptions. A system therefore cannot decide on its own which branch applies. Whether a branch without a following action ends or goes back is in the text only, too.

In the tables the branchings have the numbers V1, V2 and so on. "End: … Go on with …" means that the sequence ends for one participant with a message and goes on for another.

### State of the sub-pathways

The frame covers all sub-pathways of the pathway model. Their sequences are drafts, even where the model is accepted. The acceptance applies to the BPMN model and not to its implementation in FHIR.

| Sub-pathway | Steps | Branchings | Activity definitions | State of the BPMN model |
| --- | --- | --- | --- | --- |
| [Initial entry](module-entry.html) | 23 | 9 | yes | accepted on 16 November 2026 |
| [Early detection](module-screening.html) | 27 | 9 | yes | accepted on 16 November 2026 |
| [Diagnostics](module-diagnostic.html) | 28 | 19 | yes | under acceptance, version of 3 December 2026 |
| [Treatment planning](module-planning.html) | 18 | 8 | yes | under acceptance, version of 3 December 2026 |
| [Treatment](module-treatment.html) | 22 | 24 | yes | under acceptance, version of 3 December 2026 |
| [Study inclusion](study-inclusion.html) | 67 | 22 | no | from the earlier project MiHUBx, no acceptance intended |
| [Aftercare](module-aftercare.html) | 25 | 17 | yes | under review, no acceptance yet, version of 15 December 2026 |
| [Palliative care](module-palliative.html) | 17 | 9 | yes | unfinished draft without acceptance |

### Overarching sequence

Steps, branchings and order come from the BPMN model. A test compares the sequence with the model on every change. The column "Follows" holds the numbers of the steps and branchings before. The model names only the care network as the participant, so the participants are missing. The labels of the data elements are in German only. The conditions and the direction of the data are a proposal made by the AI. A clinical review is pending.

{% include steps-pathway-en.md %}

The waiting time for the diagnostic work-up of less than two weeks is a time limit in the sequence. It comes from the model.

### Inputs and outputs

Inputs and outputs are data elements of the catalogue. The assignment has three sources:

1. **Catalogue**: For 165 of the 175 data elements it names tasks, gateways or events of the BPMN models. An element at a gateway or an event belongs to the step next to it.
2. **BPMN model**: Data objects and messages of the model add what the catalogue does not name.
3. **Proposal**: Where the next step needs information that neither source names, the guide proposes it. These entries carry an asterisk in the tables.

The catalogue does not say whether a step needs or produces a data element. This direction is a proposal made by the AI. Where a step asks for an examination or a service, its output is the request (`ServiceRequest`).

164 of the 175 data elements occur in a sequence. Eleven have no step:

- Master data: gender, year of birth, name, contact data, responsible general practice and co-treating providers
- Screening: answers to the decision aid, feedback of the participants, interdisciplinary case conference
- Treatment: structured follow-up plan in stage IV
- Aftercare: transition to a screening programme, only an end event in the model

The other way round, some data objects of the models have no data element in the catalogue, for example the molecular status, the lung function before the treatment, the structured care plan, the patient information material and the documents of the study inclusion. For the follow-up plan the data element only states whether a plan exists.

### Guidelines and regulations

For each step the pages of the sub-pathways name the guidelines and regulations. Every place that a BPMN model states was compared with the source. Places that turned out to fit during the comparison were added. They have a column of their own and carry a note at `action.documentation` in the sequence. The AI prepared both. A clinical review is pending.

These versions were used, read on 26 December 2026:

| Source | Version |
| --- | --- |
| [S3 guideline on lung cancer](https://www.leitlinienprogramm-onkologie.de/leitlinien/lungenkarzinom), AWMF 020-007OL | version 5.1, July 2026 |
| [S3 guideline on palliative care](https://www.leitlinienprogramm-onkologie.de/leitlinien/palliativmedizin), AWMF 128-001OL | version 3.1, December 2026 |
| [Onkopedia, non-small cell lung carcinoma](https://www.onkopedia.com/de/onkopedia/guidelines/lungenkarzinom-nicht-kleinzellig-nsclc/@@guideline/html/index.html) | April 2025 |
| [Regulation on the early detection of lung cancer (LuKrFrühErkV)](https://www.gesetze-im-internet.de/lukrfr_herkv/BJNR0A20A0024.html) | 15 May 2024 |
| [Directive on the early detection of cancer (KFE-RL)](https://www.g-ba.de/richtlinien/17/), section D. III | 18 December 2025, in force since 12 March 2026 |

The tables name numbers only and do not replace the guideline. Many recommendations apply under conditions only, for example for a stage, a histology or a molecular finding.

{% include sources-pathway-en.md %}

Findings of the comparison:

- Version 5.1 of the S3 guideline on lung cancer suspends chapter 6.7 on the operability and chapter 15 on rehabilitation, because they are outdated. The model says so.
- The model names version 3.0 of the S3 guideline on palliative care. The current one is version 3.1.

### Relation to CPG-on-FHIR and CRMI

The profiles are lean on purpose. They take over the separation and most required elements of CPG-on-FHIR 2.0.0 and the minimum of the shareable profiles of CRMI 2.0.0. They do not derive from them, and the guide depends on neither package. The workflow definition differs in one point: `cpg-workflowdefinition` does not allow `selectionBehavior`. The [methodology page of CPG](https://hl7.org/fhir/uv/cpg/documentation-methodology.html) shows branchings of BPMN with it all the same. The mapping is on the tab "Mappings" of the profiles. This decision is provisional.

The list of all artifacts is under [Artifacts](artifacts.html).
