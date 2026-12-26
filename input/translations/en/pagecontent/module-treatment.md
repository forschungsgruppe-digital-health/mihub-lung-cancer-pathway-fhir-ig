The module **Treatment** (short name `treatment`) is a draft. It contains the sequence of the sub-pathway with its activities. Profiles for the data elements are still missing.

| | |
| --- | --- |
| Short name in identifiers | `treatment`, for example `mihub-pr-treatment-<name>` |
| Source | BPMN model [`lung-cancer-treatment-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-treatment-pathway.bpmn) of the patient pathway, release v0.7.0-rc.3 |
| Scope | From the start of the treatment phase to its end with the transition to aftercare. |
| State of the model | under acceptance, version of 3 December 2026 |
| Status of the artifacts | `draft` |
| Planned status in version 1.0.0 | draft |

### Artifacts

| Artifact | Kind | Content |
| --- | --- | --- |
| [Sequence of the treatment](PlanDefinition-mihub-pd-treatment-workflow.html) | Workflow definition | All 22 tasks of the BPMN model as steps. Every step points to its activity definition. |
| [Data elements of monitoring during therapy](StructureDefinition-MiHUBTreatmentDataElements.html) | Logical model | 20 data elements of the phase `surveillance` from the [catalogue of lung cancer data elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). The page [Logical models](logical-models.html) names its state. The model is generated from the catalogue and contains name, label, definition, data type and cardinality. Codes are not taken over yet. The labels and definitions of the elements are in German only. |

All data elements are author drafts and not clinically reviewed. The phase `surveillance` of the catalogue describes the monitoring during systemic therapy. It is assigned to this module. The catalogue has no data elements for surgery and radiotherapy yet. For the systemic therapy itself it only names the regimen and the line of therapy.

### Sequence

Steps, participants and order come from the BPMN model. The column "Follows" holds the numbers of the steps before. A test compares the sequence with the model on every change. Inputs and outputs come from the monitoring during therapy and primary care. The catalogue assigns them to no task of this model. The assignment, the direction of the data, the conditions and the sources are a proposal made by the AI. A clinical review is pending. The labels of the data are in German only.

{% include steps-treatment-en.md %}

### Open points

- Resection, radiotherapy and other therapy have no data elements in the catalogue.
- In the model therapies and controls repeat until the systemic therapy ends. Every further line of therapy also starts from the beginning. The sequence shows one pass and describes the ways back as text.
- In its annotations the model asks whether the inclusion in a study is left out here, whether the molecular tumour board is possible again and whether the name of the outpatient palliative care is correct.

The list of all artifacts is under [Artifacts](artifacts.html).
