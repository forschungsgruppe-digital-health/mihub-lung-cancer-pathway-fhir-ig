The module **Early detection** (short name `screening`) is a draft. It does not contain profiles yet.

| | |
| --- | --- |
| Short name in identifiers | `screening`, for example `mihub-pr-screening-<name>` |
| Source | BPMN model [`lung-cancer-screening-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-screening-pathway.bpmn) of the patient pathway, release v0.7.0-rc.3 |
| Scope | From the invitation to lung cancer screening or own interest to the end of screening or referral for further treatment. |
| Status of the artifacts | `draft` |
| Planned status in version 1.0.0 | part 1 for trial use |

### Artifacts

| Artifact | Kind | Content |
| --- | --- | --- |
| [Data elements of early detection](StructureDefinition-MiHUBScreeningDataElements.html) | Logical model | 51 data elements of the phase `screening` from the [catalogue of lung cancer data elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements), version v0.3.0-rc.1. The model is generated from the catalogue and contains name, label, definition, data type and cardinality. Codes are not taken over yet. The labels and definitions of the elements are in German only. |
| [Sequence of the screening](PlanDefinition-mihub-pd-screening-workflow.html) | Workflow definition | Steps of the BPMN model with activities, [inputs and outputs](cpg-data.html). Only in the [CPG preview](cpg.html) |

All data elements are author drafts and not clinically reviewed.

> [TODO: Describe the profiles, value sets and examples of the module Early detection once they exist.]
{: .ig-highlight .ig-highlight-grey}

The list of all artifacts is under [Artifacts](artifacts.html).
