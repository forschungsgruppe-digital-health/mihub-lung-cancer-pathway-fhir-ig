The module **Treatment** (short name `treatment`) is a draft. It does not contain profiles yet.

| | |
| --- | --- |
| Short name in identifiers | `treatment`, for example `mihub-pr-treatment-<name>` |
| Source | BPMN model [`lung-cancer-treatment-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-treatment-pathway.bpmn) of the patient pathway, release v0.7.0-rc.3 |
| Scope | From the start of the treatment phase to its end with the transition to aftercare. |
| Status of the artifacts | `draft` |
| Planned status in version 1.0.0 | draft |

### Artifacts

| Artifact | Kind | Content |
| --- | --- | --- |
| [Data elements of monitoring during therapy](StructureDefinition-mihub-lm-treatment-data-elements.html) | Logical model | 20 data elements of the phase `surveillance` from the [catalogue of lung cancer data elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements), version v0.3.0-rc.1. The model is generated from the catalogue and contains name, label, definition, data type and cardinality. Codes are not taken over yet. The labels and definitions of the elements are in German only. |

All data elements are author drafts and not clinically reviewed. The phase `surveillance` of the catalogue describes the monitoring during systemic therapy. It is assigned to this module for the time being. The catalogue has no data elements for surgery, radiotherapy and systemic therapy themselves yet.

> [TODO: Describe the profiles, value sets and examples of the module Treatment once they exist.]
{: .ig-highlight .ig-highlight-grey}

The list of all artifacts is under [Artifacts](artifacts.html).
