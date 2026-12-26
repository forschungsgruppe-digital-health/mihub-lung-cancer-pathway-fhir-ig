The module **Aftercare** (short name `aftercare`) is a draft. It contains the sequence of the sub-pathway with its activities. Profiles for the data elements are still missing.

| | |
| --- | --- |
| Short name in identifiers | `aftercare`, for example `mihub-pr-aftercare-<name>` |
| Source | BPMN model [`lung-cancer-aftercare-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-aftercare-pathway.bpmn) of the patient pathway, release v0.7.0-rc.3 |
| Scope | From the end of curative therapy to the end of specialist aftercare, care for long-term survivors or presentation at the tumour conference. |
| State of the model | under review, no acceptance yet, version of 15 December 2026 |
| Status of the artifacts | `draft` |
| Planned status in version 1.0.0 | draft. The aftercare plan is assigned to this module for the time being |

### Artifacts

| Artifact | Kind | Content |
| --- | --- | --- |
| [Sequence of the aftercare](PlanDefinition-mihub-pd-aftercare-workflow.html) | Workflow definition | All 25 tasks of the BPMN model as steps. Every step points to its activity definition. |
| [Data elements of aftercare](StructureDefinition-MiHUBAftercareDataElements.html) | Logical model | 34 data elements of the phase `followup` from the [catalogue of lung cancer data elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). The page [Logical models](logical-models.html) names its state. The model is generated from the catalogue and contains name, label, definition, data type and cardinality. Codes are not taken over yet. The labels and definitions of the elements are in German only. |

All data elements are author drafts and not clinically reviewed.

### Sequence

Steps, participants and order come from the BPMN model. The column "Follows" holds the numbers of the steps before. A test compares the sequence with the model on every change. Inputs and outputs come from the aftercare and primary care. The catalogue assigns them to no task of this model. The assignment, the direction of the data, the conditions and the sources are a proposal made by the AI. A clinical review is pending. The labels of the data are in German only.

{% include steps-aftercare-en.md %}

### Open points

- The model names two schedules for the appointments, one from the S3 guideline and one from Onkopedia. The sequence points to the aftercare plan and holds no interval.
- For the aftercare plan the data element of the catalogue only states whether a plan exists. A profile for the plan is still missing.
- The symptom work-up and the requests and prescriptions are sub-processes in the model. Their tasks are steps of their own in the sequence.
- The transition to the care for long-term survivors is an end event without a task in the model.

The list of all artifacts is under [Artifacts](artifacts.html).
