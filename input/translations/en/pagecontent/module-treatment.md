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

All data elements are author drafts and not clinically reviewed. The phase `surveillance` of the catalogue describes the monitoring during systemic therapy. It is assigned to this module. It has no data elements for surgery and radiotherapy. For the systemic therapy itself it only names the regimen and the line of therapy.

### Sequence

Steps, branchings, participants and order come from the BPMN model. A test compares the sequence with the model on every change. The column "Follows" holds the numbers of the steps and branchings before. The page [Pathway frame](module-pathway.html#order-and-branchings) explains how to read the branchings. Inputs and outputs are data elements of the catalogue. Their labels are in German only. The page [Pathway frame](module-pathway.html#inputs-and-outputs) describes how they are assigned. The conditions and the direction of the data are a proposal made by the AI. A clinical review is pending.

{% include steps-treatment-en.md %}

### Guidelines and regulations

For each step the table names the places that the BPMN model states and further ones that the comparison with the source proposes. The page [Pathway frame](module-pathway.html#guidelines-and-regulations) names the versions and the method. A clinical review is pending.

{% include sources-treatment-en.md %}

Findings of the comparison:

- The S3 guideline has no recommendation 5.68, which the model names for the radiotherapy. The sequence does not cite it.
- For five recommendations the model states another grade than the guideline: 8.23, 8.24, 8.48, 8.50 and 8.141. The table names the grade of the guideline.
- The model plans an MRI of the brain every 6 to 8 months during targeted therapy. The guideline states 3 to 9 months depending on the driver mutation (8.132, 8.139, 8.143, 8.145, 8.147) or, as an example, 6 or 12 months (8.120).
- For the monitoring the model names the recommendation on special risk factors for squamous cell carcinoma only (8.87). For the other non-small cell carcinomas it is 8.103. The model does not show a follow-up for every systemic therapy (16.2, 16.9).
- The model names no source for small cell carcinoma. The recommendations of chapter 9 are proposals.

### Open points

- The catalogue has no data elements of its own for resection, radiotherapy and other therapy. As their output the sequence proposes "Erfolgte Tumortherapie" (tumour therapy given).
- In the model therapies and controls repeat until the systemic therapy ends. Every further line of therapy also starts from the beginning. The sequence shows one pass and describes the ways back as text.
- In its annotations the model asks whether the inclusion in a study is left out here, whether the molecular tumour board is possible again and whether the name of the outpatient palliative care is correct.
- The model always ends with the transition to the aftercare. The overarching model leads to the palliative care after a therapy that is not curative, and the model of the aftercare applies after curative therapy only. The contradiction has to be settled in the BPMN models.

The list of all artifacts is under [Artifacts](artifacts.html).
