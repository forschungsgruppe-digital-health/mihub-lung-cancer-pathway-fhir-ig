The module **Aftercare** (short name `aftercare`) is a draft. It does not contain profiles yet.

| | |
| --- | --- |
| Short name in identifiers | `aftercare`, for example `mihub-pr-aftercare-<name>` |
| Source | BPMN model [`lung-cancer-aftercare-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-aftercare-pathway.bpmn) of the patient pathway, release v0.7.0-rc.3 |
| Scope | From the end of curative therapy to the end of specialist aftercare, care for long-term survivors or presentation at the tumour conference. |
| Status of the artifacts | `draft` |
| Planned status in version 1.0.0 | draft. The aftercare plan is assigned to this module for the time being |

### Artifacts

| Artifact | Kind | Content |
| --- | --- | --- |
| [Data elements of aftercare](StructureDefinition-mihub-lm-aftercare-data-elements.html) | Logical model | 34 data elements of the phase `followup` from the [catalogue of lung cancer data elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements), version v0.3.0-rc.1. The model is generated from the catalogue and contains name, label, definition, data type and cardinality. Codes are not taken over yet. The labels and definitions of the elements are in German only. |

All data elements are author drafts and not clinically reviewed.

> [TODO: Describe the profiles, value sets and examples of the module Aftercare once they exist.]
{: .ig-highlight .ig-highlight-grey}

The list of all artifacts is under [Artifacts](artifacts.html).
