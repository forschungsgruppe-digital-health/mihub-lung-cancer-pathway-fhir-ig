This page places specifications that are related to the lung cancer patient pathway. For each specification it names the existing work, the delimitation from this guide and a possible point of contact. The point of contact is highlighted in green.

The assessment is an author draft and not clinically reviewed. Versions and content were read from the published packages and sources on 25 December 2026 and checked again on 26 December 2026. Statements on data elements refer to the state of the [catalogue of data elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements) that the page [Logical models](logical-models.html) names.

### Levels of integration {#levels}

| Level | Meaning | Commitment |
| --- | --- | --- |
| Place | text on this page | no technical commitment |
| Map | reference from a data element to the related place in the other specification, see [Logical models](logical-models.html) | no dependency |
| Derive | profile of this guide based on a profile of the other specification | the package becomes a dependency |

The [Guidance](guidance.html) lists the specifications this guide derives from or maps to today.

### Overview {#overview}

The column "Integration" names the state of today. Where a further step is useful, it is given as a proposal and has not been implemented yet.

| Specification | Version | Part of this guide | Integration |
| --- | --- | --- | --- |
| [Structured Data Capture](#sdc) | 4.0.0 | [Early detection](module-screening.html) | dependency, the questionnaire follows two profiles |
| [MII Imaging](#mii-imaging) | 2027.0.0 | [Early detection](module-screening.html), [Aftercare](module-aftercare.html) | mapped |
| [MII Symptom](#mii-symptom) | 2027.0.0 | [Initial entry](module-entry.html), [Early detection](module-screening.html), [Aftercare](module-aftercare.html) | mapped |
| [MII Patient-Reported Outcomes](#mii-pro) | 2026.7.0 | [Palliative care](module-palliative.html), [Treatment](module-treatment.html), [Aftercare](module-aftercare.html) | mapped |
| [MII Lung Function](#mii-lung-function) | 2027.0.0 | [Aftercare](module-aftercare.html), [Treatment planning](module-planning.html) | mapped |
| [MII Document](#mii-document) | 2027.0.1 | all modules with reports and consents | mapped |
| [MII Molecular Tumour Board, Pathology, Molecular Genetics](#mii-molecular) | 2026.0.1, 2026.0.2, 2026.0.4 | [Diagnostics](module-diagnostic.html), [Treatment planning](module-planning.html) | proposal: map as soon as the catalogue contains data elements for them |
| [Therapieziele Onkologie](#therapy-goals) | 1.0.0-ballot | [Treatment planning](module-planning.html), [Treatment](module-treatment.html) | proposal: review after the first release |
| [nNGM-Form](#nngm) | 1.1.0 | [Diagnostics](module-diagnostic.html) | placed |
| [Advance Care Planning (PZP)](#pzp) | 1.0.0 | [Palliative care](module-palliative.html) | placed, model |
| [Lung Cancer IG of Lithuania](#lt-lung) | 0.0.1 | [Early detection](module-screening.html) | placed, model |

### Assessment of each specification {#details}

#### Structured Data Capture (SDC) {#sdc}

**Existing work:** [SDC 4.0.0](https://packages2.fhir.org/packages/hl7.fhir.uv.sdc) of HL7 International describes how questionnaires are displayed, pre-populated and converted into individual FHIR resources.

**Delimitation:** SDC provides the technique and no content. This guide defines the questions on the risk profile.

> **Point of contact:** a questionnaire for the risk profile as a `Questionnaire` whose answers become the [smoking history](module-smoking.html).
{: .ig-highlight .ig-highlight-green}

**Integration:** SDC is a dependency. The [questionnaire for the eligibility check](module-screening.html#questionnaire) follows two profiles of SDC.

#### MII Imaging {#mii-imaging}

**Existing work:** The module [Imaging 2027.0.0](https://packages2.fhir.org/packages/de.medizininformatikinitiative.kerndatensatz.bildgebung) of the MII core data set contains twelve profiles from the request to the report.

**Delimitation:** The module describes radiology in general. This guide describes the rules of early detection of lung cancer, such as the category of the finding, the control interval and the second reading.

> **Point of contact:** 36 data elements are mapped, most of them in early detection. Examples are nodule size, volume doubling time, CT dose index and the structured report. The result of the first chest imaging is added from the initial entry.
{: .ig-highlight .ig-highlight-green}

**Integration:** Mapped, see [Logical models](logical-models.html). Deriving would load the base data set 2027.0.0. It needs two packages that were not in the FHIR registry on 26 December 2026: `kbv.all.terminology.allergyintolerance` and `bfarm.terminologien.icdo3`.

#### MII Symptom {#mii-symptom}

**Existing work:** The module [Symptom 2027.0.0](https://packages2.fhir.org/packages/de.medizininformatikinitiative.kerndatensatz.symptom) represents symptoms as a condition, an observation or a functional assessment.

**Delimitation:** The module describes how a symptom is documented. This guide describes the role of symptoms at the entry into the pathway and in early detection.

> **Point of contact:** four data elements are mapped: symptoms at first presentation at the initial entry, absence of symptoms before early detection, the interim history in aftercare and the functional status in palliative care.
{: .ig-highlight .ig-highlight-green}

**Integration:** Mapped, see [Logical models](logical-models.html). Deriving would load CRMI 3.0.0-ballot, a package that is not final yet.

#### MII Patient-Reported Outcomes (PRO) {#mii-pro}

**Existing work:** The module [PRO 2026.7.0](https://packages2.fhir.org/packages/de.medizininformatikinitiative.kerndatensatz.pros) contains 32 questionnaires and profiles for responses and scores, among them EORTC QLQ-C30, HADS, PHQ-9 and EQ-5D-5L.

**Delimitation:** The module provides instruments. This guide describes when an instrument is used in the pathway. The module does not contain the lung module EORTC QLQ-LC13 and the palliative instrument IPOS.

> **Point of contact:** Eleven data elements are mapped, for example the distress thermometer, the intensity of tumour pain, the anxiety score of HADS, PHQ-9 and quality of life.
{: .ig-highlight .ig-highlight-green}

**Integration:** Mapped, see [Logical models](logical-models.html). The module builds on ISiK 5.1.1 and SDC 3.0.0, this guide on ISiK 6.0.0. The rights of use of each instrument have to be clarified separately.

#### MII Lung Function {#mii-lung-function}

**Existing work:** The module [Lung Function 2027.0.0](https://packages2.fhir.org/packages/de.medizininformatikinitiative.kerndatensatz.lungenfunktion) contains, among others, profiles for spirometry, forced volume and diffusing capacity.

**Delimitation:** The module describes measurements. The assessment of operability belongs to treatment planning in this guide.

> **Point of contact:** FEV1, diffusing capacity and the lung function test in aftercare are mapped. The same values can follow later in treatment planning.
{: .ig-highlight .ig-highlight-green}

**Integration:** Mapped, see [Logical models](logical-models.html). For deriving, the same applies as for the module Imaging.

#### MII Document {#mii-document}

**Existing work:** The module [Document 2027.0.1](https://packages2.fhir.org/packages/de.medizininformatikinitiative.kerndatensatz.dokument) contains one profile for documents of any kind, with the German list of clinical document classes (KDL) and metadata according to IHE.

**Delimitation:** The module describes the file and its kind. This guide describes the structure of a report, for example of the report of the referring practice.

> **Point of contact:** Eleven data elements are mapped, among them the report of the referring practice, the consent to the CT, the structured report, the tumour board decision and the advance directive.
{: .ig-highlight .ig-highlight-green}

**Integration:** Mapped, see [Logical models](logical-models.html). The module builds on ISiK 6.0.0 as well. For deriving, the same applies as for the module Imaging.

#### MII Molecular Tumour Board, Pathology and Molecular Genetics {#mii-molecular}

**Existing work:** The modules [Molecular Tumour Board 2026.0.1](https://packages2.fhir.org/packages/de.medizininformatikinitiative.kerndatensatz.mtb), [Pathology 2026.0.2](https://packages2.fhir.org/packages/de.medizininformatikinitiative.kerndatensatz.patho) and [Molecular Genetics 2026.0.4](https://packages2.fhir.org/packages/de.medizininformatikinitiative.kerndatensatz.molgen) describe findings, biomarkers such as PD-L1 and therapy recommendations.

**Delimitation:** The first module represents the molecular tumour board and not the regular tumour conference. This guide describes the process from the biopsy to the treatment decision.

> **Point of contact:** histology, PD-L1 and driver mutations as input of the tumour conference. The catalogue maps seven data elements so far, for example the line of therapy and the molecular resistance result.
{: .ig-highlight .ig-highlight-green}

**Integration:** A mapping makes sense as soon as the catalogue contains data elements for diagnostics and treatment planning.

#### Therapieziele Onkologie (therapy goals in oncology) {#therapy-goals}

**Existing work:** The guide [Therapieziele Onkologie 1.0.0-ballot](https://bih-cei.github.io/TherapiezieleOnkologie/1.0.0-ballot/) of the group BIH-CEI models the therapy goal, the intention, the oncological care plan and the recommendations of the tumour board.

**Delimitation:** It applies to all types of cancer and describes what a therapy is meant to achieve. This guide describes when and by whom decisions are made in the pathway.

> **Point of contact:** the treatment intention and the decision of the tumour conference in the modules treatment planning and treatment.
{: .ig-highlight .ig-highlight-green}

**Integration:** Only a ballot version is available so far, and it is not in the FHIR registry. The relationship has to be reviewed after the first release.

#### nNGM-Form {#nngm}

**Existing work:** The package [nNGM-Form 1.1.0](https://packages2.fhir.org/packages/de.uk-koeln.nngm.form) describes the request and the report of molecular diagnostics for the German national network genomic medicine lung cancer.

**Delimitation:** The package applies to the network and its consents. Pack-years are part of the smoking status there. In this guide they are an observation of their own with the method of calculation, see [Smoking history](module-smoking.html).

> **Point of contact:** the request for molecular diagnostics in the module diagnostics and a conversion of the smoking history into the format of the network.
{: .ig-highlight .ig-highlight-green}

**Integration:** No technical integration. The package names no licence and builds on ballot versions of modules of the MII core data set.

#### Advance Care Planning (PZP) {#pzp}

**Existing work:** The guide [PZP 1.0.0](https://packages2.fhir.org/packages/iknl.fhir.r4.pzp) of the Dutch organisation IKNL represents conversations on advance care planning, with treatment decisions, goals and the preferred place of death.

**Delimitation:** It is based on Dutch base profiles and on the rules of the Netherlands. Germany has its own rules for advance directives and advance care planning.

> **Point of contact:** the division into conversation, treatment decision, goal and wish as a model for the module palliative care.
{: .ig-highlight .ig-highlight-green}

**Integration:** No technical integration, model only.

#### Lung Cancer IG of Lithuania {#lt-lung}

**Existing work:** The [Lung Cancer IG](https://github.com/HL7LT/ig-lt-lung) of HL7 Lithuania describes early detection of lung cancer with a questionnaire before the examination, a structured report and a recommendation.

**Delimitation:** It uses FHIR R5 and is available as draft 0.0.1. The programme has different inclusion criteria. According to the [pilot study](https://doi.org/10.3390/cancers17121956) it addresses people from 50 to 70 years regardless of smoking, with one examination every three years.

> **Point of contact:** the structure of the questionnaire and of the nodule finding. Two data elements in the catalogue already refer to the questionnaire, for example the date of the last suitable chest CT.
{: .ig-highlight .ig-highlight-green}

**Integration:** No technical integration, model only.

### Specifications already considered {#in-use}

Besides the modules mapped above, this guide already derives from, maps to or names these specifications. The kind of relationship is listed in the [Guidance](guidance.html).

| Specification | Delimitation | Point of contact |
| --- | --- | --- |
| ISiK 6.0.0 | describes interfaces in the hospital, no care pathway | smoking status, basic laboratory tests |
| MII Oncology 2026.0.3 | describes the documentation of cancer according to the German basic data set for oncology, no process | diagnosis, treatment and course |
| mCODE 4.0.0 | builds on profiles for the USA | international counterpart of the cancer data |
| Logical models of the EHDS (Xt-EHR) 1.0.0 | data models in FHIR R5, no profiles | European data categories |
| HL7 Europe Common Cancer Model 1.0.0-ballot | intentionally limited scope, without treatment planning | European cancer data |
| HL7 Europe Imaging Report 1.0.0-ballot | describes imaging reports in general | structured report |
| HL7 Europe Hospital Discharge Report 1.0.0 | describes the discharge report | pathway instance |
| International Patient Summary 2.0.1 | describes a summary as a snapshot | smoking status and basic information |
| CPG-on-FHIR 2.0.0, CRMI 2.0.0 | describe the method for guidelines, no content | pathway, workflow and activities |
| xShare Care Plan 0.1.0 | draft, not in the FHIR registry | aftercare plan |
| HL7 Europe Base and Core 2.0.1, Laboratory Report 2.1.0, European Patient Summary 1.0.0-ballot | general base profiles, laboratory report and summary without a relation to lung cancer | base resources of the modules |

### Other specifications reviewed {#deferred}

- **IHE Computable Care Guidelines 1.0.0:** relevant when this guide aims at formal conformance to CPG-on-FHIR.
- **HL7 Multiple Chronic Condition Care Plan 1.0.0:** based on profiles for the USA. A model for plans that cover several conditions.
- **Oncology base profiles of HL7 Germany:** no final release since the ballot version of 2022.
- **MII Sociodemographics 2027.0.0:** concerns one data element so far, the social situation in primary care.
