The module **Diagnostics** (short name `diagnostic`) is a draft. It contains the sequence of the sub-pathway with its activities. Profiles for the data elements are still missing.

| | |
| --- | --- |
| Short name in identifiers | `diagnostic`, for example `mihub-pr-diagnostic-<name>` |
| Source | BPMN model [`lung-cancer-diagnostic-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-diagnostic-pathway.bpmn) of the patient pathway, release v0.7.0-rc.3 |
| Scope | From emergency admission or referral to the end of staging diagnostics and the transition to treatment planning or treatment, or exit from the pathway. |
| State of the model | under acceptance, version of 3 December 2026 |
| Status of the artifacts | `draft` |
| Planned status in version 1.0.0 | draft |

### Artifacts

| Artifact | Kind | Content |
| --- | --- | --- |
| [Sequence of the diagnostic work-up](PlanDefinition-mihub-pd-diagnostic-workflow.html) | Workflow definition | All 28 tasks of the BPMN model as steps. Every step points to its activity definition. |

### Sequence

Steps, participants and order come from the BPMN model. The column "Follows" holds the numbers of the steps before. A test compares the sequence with the model on every change. The catalogue has no data elements of its own for this sub-pathway. Inputs and outputs come from the initial entry, the smoking history and primary care. The catalogue assigns them to no task of this model. The assignment, the direction of the data, the conditions and the sources are a proposal made by the AI. A clinical review is pending. The labels of the data are in German only.

{% include steps-diagnostic-en.md %}

### Open points

- Three tasks are named only "...?" in the model. Two of them carry the question whether a CT control or the transition to screening follows. The sequence lists them as open tasks.
- The catalogue needs data elements for imaging, tissue sampling, pathology and staging.
- According to the model the lung tumour board before the staging exists in the region of Cottbus only. Whether the guide should separate regional sequences is open.
- The referring facility and the general practice have no sequence of their own in the model.

The list of all artifacts is under [Artifacts](artifacts.html).
