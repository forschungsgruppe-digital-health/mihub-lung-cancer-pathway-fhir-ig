The module **Primary care** (short name `primarycare`) is a draft. It does not contain profiles yet.

| | |
| --- | --- |
| Short name in identifiers | `primarycare`, for example `mihub-pr-primarycare-<name>` |
| Source | Phase `primarycare` of the [catalogue of lung cancer data elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). The page [Logical models](logical-models.html) names its state. No BPMN model of its own |
| Scope | Information that the general practice needs or provides along the whole pathway, for example master data, comorbidities, medication plan, tumour status and recommendations to the practice. |
| Status of the artifacts | `draft` |
| Planned status in version 1.0.0 | draft |

### Artifacts

| Artifact | Kind | Content |
| --- | --- | --- |
| [Data elements of primary care](StructureDefinition-MiHUBPrimaryCareDataElements.html) | Logical model | 38 data elements of the phase `primarycare` from the catalogue. The page [Logical models](logical-models.html) names its state. The model is generated from the catalogue and contains name, label, definition, data type and cardinality. Codes are not taken over yet. The labels and definitions of the elements are in German only. |

All data elements are author drafts and not clinically reviewed.

32 of the 38 data elements occur as an input or output in the sequences of the sub-pathways. The other six are master data.

> [TODO: Describe the profiles, value sets and examples of the module Primary care once they exist.]
{: .ig-highlight .ig-highlight-grey}

The list of all artifacts is under [Artifacts](artifacts.html).
