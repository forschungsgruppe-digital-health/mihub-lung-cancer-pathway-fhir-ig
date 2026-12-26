This page describes the logical models of the guide. A logical model shows the data elements of the domain independently of their mapping to FHIR resources.

The models are generated from the [catalogue of lung cancer data elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). The basis is the [state of 26 December 2026](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements/commit/5a1c64c128417afecfe3d8ef355b8d533964b5bf). It follows release v0.3.0-rc.1 and has not been released yet. All data elements are author drafts and not clinically reviewed.

| Logical model | Data elements |
| --- | --- |
| [Data elements of aftercare](StructureDefinition-MiHUBAftercareDataElements.html) | 34 |
| [Data elements of the initial entry](StructureDefinition-MiHUBEntryDataElements.html) | 12 |
| [Data elements of palliative care](StructureDefinition-MiHUBPalliativeDataElements.html) | 20 |
| [Data elements of primary care](StructureDefinition-MiHUBPrimaryCareDataElements.html) | 38 |
| [Data elements of early detection](StructureDefinition-MiHUBScreeningDataElements.html) | 51 |
| [Data elements of monitoring during therapy](StructureDefinition-MiHUBTreatmentDataElements.html) | 20 |

### Mapping to other specifications

The models name the related place in European specifications, in oncology profiles and in modules of the MII core data set for each data element. The mapping is on the tab "Mappings" of each model. The check boxes above the table hide individual specifications. It is provisional, not clinically reviewed and claims no equivalence. If an entry holds only for a part of the data element or only under a condition, a remark says so. The remarks are in German. So far they exist for the modules Imaging, Symptom, Patient-Reported Outcomes, Lung Function and Document of the MII core data set.

| Specification | Mapped data elements of 175 | Source of the mapping |
| --- | --- | --- |
| EHDS | 139 | this guide |
| HL7 Europe Imaging Report | 17 | catalogue of data elements |
| HL7 Europe Common Cancer Model | 15 | this guide |
| International Patient Summary | 16 | catalogue of data elements |
| MII Oncology | 27 | catalogue of data elements |
| MII Imaging | 36 | catalogue of data elements |
| MII Symptom | 4 | catalogue of data elements |
| MII Patient-Reported Outcomes | 11 | catalogue of data elements |
| MII Lung Function | 3 | catalogue of data elements |
| MII Document | 11 | catalogue of data elements |
| mCODE | 15 | catalogue of data elements |

