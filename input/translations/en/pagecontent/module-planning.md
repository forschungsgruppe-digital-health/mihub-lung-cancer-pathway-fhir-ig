The module **Treatment planning** (short name `planning`) is a draft. It contains the sequence of the sub-pathway with its activities. Profiles for the data elements are still missing.

| | |
| --- | --- |
| Short name in identifiers | `planning`, for example `mihub-pr-planning-<name>` |
| Source | BPMN model [`lung-cancer-treatment-planning-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-treatment-planning-pathway.bpmn) of the patient pathway, release v0.7.0-rc.3 |
| Scope | From an existing diagnosis to the transition into the treatment phase or back to diagnostics. Patient consultation, tumour board and molecular tumour board belong to this module. |
| State of the model | under acceptance, version of 3 December 2026 |
| Status of the artifacts | `draft` |
| Planned status in version 1.0.0 | draft |

### Artifacts

| Artifact | Kind | Content |
| --- | --- | --- |
| [Sequence of the treatment planning](PlanDefinition-mihub-pd-planning-workflow.html) | Workflow definition | All 18 tasks of the BPMN model as steps. Every step points to its activity definition. |

### Sequence

Steps, participants and order come from the BPMN model. The column "Follows" holds the numbers of the steps before. A test compares the sequence with the model on every change. The catalogue has no data elements of its own for this sub-pathway. Inputs and outputs come from primary care. The catalogue assigns them to no task of this model. The assignment, the direction of the data, the conditions and the sources are a proposal made by the AI. A clinical review is pending. The labels of the data are in German only.

{% include steps-planning-en.md %}

### Open points

- The catalogue needs data elements for the lung function before the treatment, the risk of the resection, the treatment plan and the decision of the person.
- The model puts a question mark after the addition "diagnosis" at the patient consultation.
- The step "Patient consultation" describes the way back to the diagnostic work-up as text.

The list of all artifacts is under [Artifacts](artifacts.html).
