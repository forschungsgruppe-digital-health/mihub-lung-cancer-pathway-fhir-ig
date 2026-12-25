The module **Initial entry** (short name `entry`) is a draft. It does not contain profiles yet.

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
| [Data elements of the initial entry](StructureDefinition-mihub-lm-entry-data-elements.html) | Logical model | 12 data elements of the phase `initialentry` from the [catalogue of lung cancer data elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements), version v0.3.0-rc.1. The model is generated from the catalogue and contains name, label, definition, data type and cardinality. Codes are not taken over yet. The labels and definitions of the elements are in German only. |

All data elements are author drafts and not clinically reviewed.

> [TODO: Describe the profiles, value sets and examples of the module Initial entry once they exist.]
{: .ig-highlight .ig-highlight-grey}

The list of all artifacts is under [Artifacts](artifacts.html).
