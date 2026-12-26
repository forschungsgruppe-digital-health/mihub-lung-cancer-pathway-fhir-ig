This page describes rules that apply to all profiles of this guide.

### Must Support

Elements marked as Must Support have the following meaning in this guide. The rule is a proposal and not yet agreed.

- **Producing systems** supply the element when the information is available. When it is missing and the element is not mandatory, it is left out.
- **Consuming systems** accept the element without an error. They can store or display it.

### Identifiers

Resources of this guide carry identifiers of the form `mihub-<kind>-<module>-<name>`. Logical models carry identifiers of the form `MiHUB<Module><Name>` without separators, like the models of the EHDS and of HL7 Europe. Names of resources, identifiers and elements are English. Titles and descriptions are German and have an English translation.

### Relation to other specifications

This guide derives from profiles of ISiK 6.0.0 only. The questionnaire follows two profiles of SDC 4.0.0. A package becomes a dependency only when a profile of this guide derives from one of its profiles or an artifact follows one of them. All other specifications are mapped or only named. The mappings are provisional and not clinically reviewed. They name the related place and claim no equivalence.

| Specification | Version | Relation | Where |
| --- | --- | --- | --- |
| ISiK (gematik) | 6.0.0 | derived | [Smoking status](StructureDefinition-mihub-pr-smoking-status.html), [Basic laboratory tests](StructureDefinition-mihub-pr-entry-laboratory-report.html) |
| [SDC (HL7)](https://hl7.org/fhir/uv/sdc/) | 4.0.0 | used | [Questionnaire for the eligibility check](Questionnaire-mihub-qst-screening-eligibility.html) |
| [Logical models of the EHDS (Xt-EHR)](http://www.xt-ehr.eu/fhir/models/) | 1.0.0 | mapped | [Logical models](logical-models.html), [Pathway instance](StructureDefinition-mihub-pr-pathway-care-plan.html) |
| HL7 Europe Hospital Discharge Report | 1.0.0 | mapped | [Pathway instance](StructureDefinition-mihub-pr-pathway-care-plan.html) |
| HL7 Europe Imaging Report | 1.0.0-ballot | mapped | [Logical models](logical-models.html) |
| HL7 Europe Common Cancer Model | 1.0.0-ballot | mapped | [Logical models](logical-models.html) |
| International Patient Summary | 2.0.1 | mapped | [Logical models](logical-models.html) |
| MII core data set, module Oncology | 2026.0.3 | mapped | [Logical models](logical-models.html) |
| MII core data set, module Imaging | 2027.0.0 | mapped | [Logical models](logical-models.html) |
| MII core data set, module Symptom | 2027.0.0 | mapped | [Logical models](logical-models.html) |
| MII core data set, module Patient-Reported Outcomes | 2026.7.0 | mapped | [Logical models](logical-models.html) |
| MII core data set, module Lung Function | 2027.0.0 | mapped | [Logical models](logical-models.html) |
| MII core data set, module Document | 2027.0.1 | mapped | [Logical models](logical-models.html) |
| mCODE | 4.0.0 | mapped | [Logical models](logical-models.html) |
| CPG-on-FHIR | 2.0.0 | mapped | [Module Pathway frame](module-pathway.html) |
| CRMI | 2.0.0 | mapped | [Module Pathway frame](module-pathway.html) |
| HL7 Europe Base and Core, Laboratory Report, European Patient Summary | 2.0.1, 2.1.0, 1.0.0-ballot | named | |
| xShare Care Plan and xShare Yellow Button | 0.1.0, 0.3.0 | named | |

The page [Related work and delimitation](related-work.html) describes how related specifications differ from this guide and where it can connect to them.

### Dependencies

{% lang-fragment dependency-table.xhtml %}

### Global profiles

{% lang-fragment globals-table.xhtml %}
