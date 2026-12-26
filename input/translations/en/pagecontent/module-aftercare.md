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

Steps, branchings, participants and order come from the BPMN model. A test compares the sequence with the model on every change. The column "Follows" holds the numbers of the steps and branchings before. The page [Pathway frame](module-pathway.html#order-and-branchings) explains how to read the branchings. Inputs and outputs are data elements of the catalogue. Their labels are in German only. The page [Pathway frame](module-pathway.html#inputs-and-outputs) describes how they are assigned. The conditions and the direction of the data are a proposal made by the AI. A clinical review is pending.

{% include steps-aftercare-en.md %}

### Guidelines and regulations

For each step the table names the places that the BPMN model states and further ones that the comparison with the source proposes. The page [Pathway frame](module-pathway.html#guidelines-and-regulations) names the versions and the method. A clinical review is pending.

{% include sources-aftercare-en.md %}

Findings of the comparison:

- The schedule of the model agrees with table 12 of the Onkopedia guideline on non-small cell carcinoma. The model has no schedule for small cell carcinoma. Onkopedia names one in table 9 of the [guideline on SCLC](https://www.onkopedia.com/de/onkopedia/guidelines/lungenkarzinom-kleinzellig-sclc/@@guideline/html/index.html).
- The S3 guideline plans a physical examination at every appointment (16.7). In the model it is an individual decision.
- After 5 years the S3 guideline recommends the inclusion in a screening programme (16.7). The model has only an end event for it.

### Open points

- The model names two schedules for the appointments, one from the S3 guideline and one from Onkopedia. The sequence points to the aftercare plan and holds no interval.
- For the aftercare plan the data element of the catalogue only states whether a plan exists. A profile for the plan is still missing.
- The symptom work-up and the requests and prescriptions are sub-processes in the model. Their tasks are steps of their own in the sequence.
- The transition to the care for long-term survivors is an end event without a task in the model. The ways out of the gateway before it ("further treatment necessary?") look swapped.
- The model asks for a recurrence or a new tumour only after unremarkable imaging.

The list of all artifacts is under [Artifacts](artifacts.html).
