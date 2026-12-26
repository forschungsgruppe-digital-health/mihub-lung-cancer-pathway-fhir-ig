The module **Initial entry** (short name `entry`) is a draft. It contains the sequence of the sub-pathway with its activities. Profiles for the data elements are still missing.

| | |
| --- | --- |
| Short name in identifiers | `entry`, for example `mihub-pr-entry-<name>` |
| Source | BPMN model [`lung-cancer-initial-entry-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-initial-entry-pathway.bpmn) of the patient pathway, release v0.7.0-rc.3 |
| Scope | From symptoms noticed or an incidental finding to referral into the clinical setting or the end of the work-up. |
| Status of the artifacts | `draft` |
| Planned status in version 1.0.0 | for trial use, once the model is accepted |

### Artifacts

| Artifact | Kind | Content |
| --- | --- | --- |
| [Sequence of the initial entry](PlanDefinition-mihub-pd-entry-workflow.html) | Workflow definition | All 23 tasks of the BPMN model as steps. Every step points to its activity definition. |
| [Data elements of the initial entry](StructureDefinition-MiHUBEntryDataElements.html) | Logical model | 12 data elements of the phase `initialentry` from the [catalogue of lung cancer data elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). The page [Logical models](logical-models.html) names its state. The model is generated from the catalogue and contains name, label, definition, data type and cardinality. Codes are not taken over yet. The labels and definitions of the elements are in German only. |

All data elements are author drafts and not clinically reviewed.

### Sequence

Steps, branchings, participants and order come from the BPMN model. A test compares the sequence with the model on every change. The column "Follows" holds the numbers of the steps and branchings before. The page [Pathway frame](module-pathway.html#order-and-branchings) explains how to read the branchings. Inputs and outputs are data elements of the catalogue. Their labels are in German only. The page [Pathway frame](module-pathway.html#inputs-and-outputs) describes how they are assigned. The conditions and the direction of the data are a proposal made by the AI. A clinical review is pending.

{% include steps-entry-en.md %}

### Guidelines and regulations

For each step the table names the places that the BPMN model states and further ones that the comparison with the source proposes. The page [Pathway frame](module-pathway.html#guidelines-and-regulations) names the versions and the method. A clinical review is pending.

{% include sources-entry-en.md %}

Findings of the comparison:

- For a nodule the S3 guideline recommends follow-up CTs from 5 mm to below 8 mm (6.33) and the pathological clarification above 8 mm (6.42). It does not name exactly 8 mm. The model starts the clarification at 8 mm.
- The model does not distinguish subsolid nodules (6.38 to 6.40). A PET-CT for a risk of malignancy above 10 percent (6.41) has no step of its own.
- The model does not show the way to surgery or radiotherapy without a biopsy before (6.43, 6.44).

### Open points

- The catalogue has no document of its own for the feedback to the practice and for the recommendation to pulmonology or a centre. The steps name the findings and the recommended management instead.
- The way through the emergency department ends in the model without a further task.

The list of all artifacts is under [Artifacts](artifacts.html).
