The module **Early detection** (short name `screening`) is a draft. It contains the sequence of the sub-pathway with its activities. Profiles exist only for the smoking data so far, see [module Smoking history](module-smoking.html).

| | |
| --- | --- |
| Short name in identifiers | `screening`, for example `mihub-pr-screening-<name>` |
| Source | BPMN model [`lung-cancer-screening-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-screening-pathway.bpmn) of the patient pathway, release v0.7.0-rc.3 |
| Scope | From the invitation to lung cancer screening or own interest to the end of screening or referral for further treatment. |
| Status of the artifacts | `draft` |
| Planned status in version 1.0.0 | part 1 for trial use |

### Artifacts

| Artifact | Kind | Content |
| --- | --- | --- |
| [Sequence of the screening](PlanDefinition-mihub-pd-screening-workflow.html) | Workflow definition | All 28 tasks of the BPMN model in 27 steps. The model holds the joint assessment twice, this guide holds it once. Every step points to its activity definition. |
| [Data elements of early detection](StructureDefinition-MiHUBScreeningDataElements.html) | Logical model | 51 data elements of the phase `screening` from the [catalogue of lung cancer data elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements), version v0.3.0-rc.1. The model is generated from the catalogue and contains name, label, definition, data type and cardinality. Codes are not taken over yet. The labels and definitions of the elements are in German only. |

All data elements are author drafts and not clinically reviewed.

### Sequence

Steps, participants and order come from the BPMN model. The column "Follows" holds the numbers of the steps before. Inputs and outputs are data elements of the catalogue. Their labels are in German only. A test compares the sequence with the model on every change. The authors assigned the direction of the data, the conditions and the sources. A clinical review is pending.

{% include steps-screening-en.md %}

Two time limits are machine-readable. The step of the low-dose CT repeats every 12 months (KFE-RL, section 38 (1)). At most 14 days lie between the CT and the feedback. This is a target and no hard limit (KFE-RL, section 42 (2)).

### Open points

- Seven data elements have no place in the model according to the catalogue: decision aid of the patient information, consent to central storage, registry matching and research, participation in the screening (episode), interdisciplinary case conference, invasive work-up procedure, result of the work-up and feedback of the participants.
- The structured report of the findings is an input of the feedback. No task of the model writes it.
- The catalogue has no data element for the images. The readings therefore have no input.
- The catalogue names no data element for "Document the appointment and the result".

The list of all artifacts is under [Artifacts](artifacts.html).
