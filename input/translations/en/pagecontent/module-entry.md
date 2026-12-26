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

Steps, participants and order come from the BPMN model. The column "Follows" holds the numbers of the steps before. Inputs and outputs are data elements of the catalogue. Their labels are in German only. A test compares the sequence with the model on every change. The authors assigned the direction of the data, the conditions and the sources. A clinical review is pending.

{% include steps-entry-en.md %}

### Open points

- The catalogue also names the date of the X-ray at the task "Order the chest X-ray". Here it is only at the step that takes the X-ray.
- The catalogue has no document of its own for the feedback to the practice and for the recommendation to pulmonology or a centre.
- The way through the emergency department ends in the model without a further task.

The list of all artifacts is under [Artifacts](artifacts.html).
