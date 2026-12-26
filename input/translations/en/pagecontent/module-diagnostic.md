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

Steps, branchings, participants and order come from the BPMN model. A test compares the sequence with the model on every change. The column "Follows" holds the numbers of the steps and branchings before. The page [Pathway frame](module-pathway.html#order-and-branchings) explains how to read the branchings. The catalogue has no data elements of its own for this sub-pathway. Inputs and outputs come from other phases of the catalogue, above all from primary care. Their labels are in German only. The page [Pathway frame](module-pathway.html#inputs-and-outputs) describes how they are assigned. The conditions and the direction of the data are a proposal made by the AI. A clinical review is pending.

{% include steps-diagnostic-en.md %}

### Guidelines and regulations

For each step the table names the places that the BPMN model states and further ones that the comparison with the source proposes. The page [Pathway frame](module-pathway.html#guidelines-and-regulations) names the versions and the method. A clinical review is pending.

{% include sources-diagnostic-en.md %}

Findings of the comparison:

- The model names sources only for the medical history, the basic laboratory tests and the CT. All places on staging, tissue sampling, pathology and tumour board are proposals.
- The model has no step for mediastinoscopy, thoracoscopy and surgical biopsy after an unclear result (6.19, 6.26, 6.27).

### Open points

- Three tasks are named only "...?" in the model. Two of them carry the question whether a CT control or the transition to screening follows. The sequence lists them as open tasks.
- For imaging and tissue sampling the sequence uses data elements of other phases, for example the PET-CT of the aftercare. Whether the diagnostic work-up needs data elements of its own is open. The catalogue has no data element for the molecular status and for the consent consultations.
- According to the model the lung tumour board before the staging exists in the region of Cottbus only. Whether the guide should separate regional sequences is open.
- The referring facility and the general practice have no sequence of their own in the model.

The list of all artifacts is under [Artifacts](artifacts.html).
