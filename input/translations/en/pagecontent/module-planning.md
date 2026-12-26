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

Steps, participants and order come from the BPMN model. The column "Follows" holds the numbers of the steps before. A test compares the sequence with the model on every change. The catalogue has no data elements of its own for this sub-pathway. Inputs and outputs come from primary care and the aftercare. Their labels are in German only. The page [Pathway frame](module-pathway.html#inputs-and-outputs) describes how they are assigned. The conditions and the direction of the data are a proposal made by the AI. A clinical review is pending.

{% include steps-planning-en.md %}

### Guidelines and regulations

For each step the table names the places that the BPMN model states and further ones that the comparison with the source proposes. The page [Pathway frame](module-pathway.html#guidelines-and-regulations) names the versions and the method. A clinical review is pending.

{% include sources-planning-en.md %}

Findings of the comparison:

- All sources of the model are in chapter 6.7 of the S3 guideline on the operability. Version 5.1 suspends this chapter, because it is outdated and under revision.
- The valid recommendations on the operability and the resectability are 8.26 and 8.28 to 8.31. In stage II and III the diagnostics for it must not be older than 4 weeks (8.29).
- In stage IV the decision should be made within 10 working days after the diagnosis if possible (8.79). The model names no time limit.

### Open points

- The catalogue has no data element for the lung function before the treatment, the risk of the resection and the decision of the person. The treatment plan is part of the tumour board decision in the sequence.
- The model puts a question mark after the addition "diagnosis" at the patient consultation.
- The step "Patient consultation" describes the way back to the diagnostic work-up as text.

The list of all artifacts is under [Artifacts](artifacts.html).
