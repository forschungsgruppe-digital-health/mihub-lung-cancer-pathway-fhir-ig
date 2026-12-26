Study inclusion is described as a sub-pathway of its own in the pathway model. It is not a module of this guide. This page shows its sequence as a draft.

| | |
| --- | --- |
| Source | BPMN model [`lung-cancer-study-inclusion-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-study-inclusion-pathway.bpmn) of the patient pathway, release v0.7.0-rc.3 |
| Scope | Inclusion in the MASTER programme from the request to the end of the follow-up. |
| State of the model | from the earlier project MiHUBx, an acceptance is not intended |
| Status of the artifacts | `draft` |

### Classification

The model describes one programme at two sites with the systems used there. It is not a general sequence for every study. The sequence in FHIR therefore takes over the tasks of the model, but there are no activity definitions, no data elements of its own and no profiles for it. The overarching sequence of the [pathway frame](module-pathway.html) points to it.

### Sequence

The steps are in [Sequence of the study inclusion](PlanDefinition-mihub-pd-study-inclusion-workflow.html). All 67 tasks of the model, the branchings, the participants and the order come from the BPMN model. A test compares the sequence with the model on every change. The column "Follows" holds the numbers of the steps and branchings before. The page [Pathway frame](module-pathway.html#order-and-branchings) explains how to read the branchings. Inputs and outputs are data elements of other phases of the catalogue. Their labels are in German only. The page [Pathway frame](module-pathway.html#inputs-and-outputs) describes how they are assigned. The conditions and the direction of the data are a proposal made by the AI. A clinical review is pending. The model names no guideline and no regulation.

{% include steps-study-en.md %}

### Open points

- Whether the guide needs a general sequence for studies is open.
- The catalogue has no phase of its own for the study inclusion. There is no data element for the consent, the order form, the tumour cell content and the human genetic report, for example.
- One task carries an e-mail address in its name in the model. The sequence leaves it out.

The list of all artifacts is under [Artifacts](artifacts.html).
