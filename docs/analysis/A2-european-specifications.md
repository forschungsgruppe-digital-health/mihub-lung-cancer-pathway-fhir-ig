# A2 — European and international specifications

- Status: decision of the maintainer of 2026-12-25: mapping, and a review of the oncology profiles
- Date: 2026-12-25
- Source: packages from https://packages.fhir.org, read on 2026-12-25. For each package the manifest and the list of profiles were read. The narrative pages of the guides have not been read yet.

## Question

For each candidate: should the guide depend on it, map to it, or only refer to it?

The rule of this guide applies: only final packages become dependencies, and a package becomes a dependency only when a profile derives from one of its profiles.

## Candidates

| Candidate | Package, latest final version | FHIR | What it contains | Relevant overlap with this guide |
| --- | --- | --- | --- | --- |
| HL7 Europe Base and Core | `hl7.fhir.eu.base` 2.0.1 | R4 | 22 profiles, among them Patient, Practitioner, Organization, Condition, Observation, Procedure, MedicationRequest | base resources of every module |
| European Patient Summary | `hl7.fhir.eu.eps`, no final version, latest is 1.0.0-ballot | R4 | patient summary document on top of IPS 2.0.0 and EU base | none for the pathway. Relevant for the lung health pass |
| Hospital Discharge Report | `hl7.fhir.eu.hdr` 1.0.0 | R4 | discharge report with two CarePlan profiles, Encounter, Goal, Procedure. Depends on `xtehr.eu.ehds.models` 1.0.0, IPS 2.0.1 and EU base 2.0.1 | CarePlan. Transition from treatment to aftercare |
| Laboratory Report | `hl7.fhir.eu.laboratory` 2.1.0 | R4 | laboratory report | diagnostics, only where laboratory results are profiled |
| Imaging Report | `hl7.fhir.eu.imaging`, no final version, latest is 1.0.0-ballot | R4 | imaging report and study, includes a CarePlan profile | screening and diagnostics (low-dose CT) |
| EHDS logical models (Xt-EHR) | `xtehr.eu.ehds.models` 1.0.0 | R5 | 82 logical models, among them EHDSCarePlan, EHDSCondition, EHDSProcedure, EHDSImagingReport, EHDSDischargeReport | reference for the logical models of this guide |
| xShare Yellow Button | `hl7.eu.fhir.xshare-yb` 0.2.0. The [published guide](https://hl7.eu/fhir/ig/xshare-yb/) is at 0.3.0 of 2026-08-20, which the registry does not have | R4 | two CapabilityStatements, no profiles. Depends on SMART Health Cards and Links | none for the pathway. A candidate for the interfaces of the lung health pass |
| International Patient Summary | `hl7.fhir.uv.ips` 2.0.1 | R4 | 29 profiles, 3 logical models and 36 value sets | Condition, Procedure, Observation. Already a transitive dependency of the European guides |
| xShare Care Plan | not in the registry, repository [hl7-eu/xshare-careplan](https://github.com/hl7-eu/xshare-careplan) at `8286655`, version 0.1.0, QA preview | R4 | logical model `CarePlanXShare` and profiles for CarePlan and Goal. Depends on the EHDS models 1.0.0 and EU base 2.0.0 | aftercare plan |
| HL7 Europe Common Cancer Model | not in the registry, repository [hl7-eu/cancer-common](https://github.com/hl7-eu/cancer-common) at `eea93cc`, version 1.0.0-ballot, licence CC0-1.0 | R4 | 11 logical models for diagnosis, stage, treatment, progression and follow-up. Informative mappings to FHIR and OMOP. The authors call the scope intentionally limited and name treatment planning, adverse events and biomarkers as missing | reference for the oncology elements |
| mCODE | `hl7.fhir.us.mcode` 4.0.0 | R4 | 39 profiles, 25 of them on Observation, 14 extensions and 103 value sets. Depends on US Core 6.1.0 and Genomics Reporting 2.0.0 | oncology content: staging, tumour markers, treatment |

No package with the name EEHRxF exists in the registry. The European guides above (base, patient summary, discharge report, laboratory, imaging, health data API) are the FHIR side of the European electronic health record exchange format.

## Preliminary proposals

| Candidate | Proposal | Reason | Sketch |
| --- | --- | --- | --- |
| HL7 Europe Base and Core | mapping now, dependency to be decided in phase 4 | final and R4. The German base profiles and ISiK are the binding basis in Germany. Whether a profile can derive from both families is not tested | declare conformance to the EU base profile in `meta.profile` of examples, or add `imposeProfile`, after a validator test |
| European Patient Summary | reference only | no final version. Subject of the pass guide | link on the page of related specifications |
| Hospital Discharge Report | mapping for the CarePlan of the aftercare module | final. Its CarePlan profiles are the closest European counterpart of the aftercare plan. A dependency would load the R5 logical models and IPS | ConceptMap or mapping table from the aftercare plan to the discharge report CarePlan |
| Laboratory Report | reference only | no laboratory profiles are planned for version 1.0.0 | link |
| Imaging Report | reference only until a final version exists | ballot only. Relevant for the screening module later | link, review again when 1.0.0 is final |
| EHDS logical models | mapping | R5 logical models cannot be a dependency of an R4 guide without cross-version handling. They are the European reference for data sets | `mapping` entries in the logical models of this guide, as the implementation plan foresees |
| xShare Yellow Button | reference only | no profiles | link, review for the pass guide |
| International Patient Summary | no direct dependency | reached through the German and European profiles where needed | none |
| mCODE | mapping, no dependency | US realm, built on US Core. The MII oncology module is the German counterpart | mapping table for staging and treatment elements in phase 4 |

## Oncology profiles

| Candidate | Content | Assessment |
| --- | --- | --- |
| MII core data set, module oncology, `de.medizininformatikinitiative.kerndatensatz.onkologie` 2026.0.3, CC0-1.0 | 73 resource profiles with snapshots, among them primary tumour, histology, TNM, ECOG, surgery, radiotherapy, systemic therapy, tumour conference, progression and adverse event | closest to the guide, follows the German basic data set for oncology (oBDS). Mapped now. First choice for deriving profiles in the modules `planning`, `treatment` and `aftercare` |
| HL7 Europe Common Cancer Model 1.0.0-ballot | see above | mapped now. Too early for a dependency |
| mCODE 4.0.0 | see above | mapped now. US realm, no dependency |
| `de.dktk.oncology` 1.8.0 | 42 StructureDefinitions, depends on `de.basisprofil.r4` 1.3.2 and `de.bbmri.fhir` 1.1.0, no licence in the manifest | not used. The base profiles are older than those of ISiK 6.0.0, and the MII module covers the same content |

The MII module becomes a dependency with the first profile that derives from it. It loads six more modules of the core data set. That is allowed by the rule of the maintainer of 2026-12-24.

## Decision and implementation

The maintainer decided on 2026-12-25: European specifications as a mapping, oncology profiles to be reviewed and added where useful.

| Specification | Mapped elements of 175 | Source of the mapping |
| --- | --- | --- |
| EHDS logical models 1.0.0 | 139 | `mappings/european-models.csv` of this repository |
| HL7 Europe Common Cancer Model 1.0.0-ballot | 15 | `mappings/european-models.csv` of this repository |
| HL7 Europe Imaging Report 1.0.0-ballot | 17 | catalogue of data elements |
| International Patient Summary 2.0.1 | 16 | catalogue of data elements |
| MII core data set, module oncology 2026.0.3 | 27 | catalogue of data elements |
| mCODE 4.0.0 | 15 | catalogue of data elements |
| MII core data set, module imaging 2027.0.0 | 36 | catalogue of data elements |
| MII core data set, module symptom 2027.0.0 | 4 | catalogue of data elements |
| MII core data set, module patient-reported outcomes 2026.7.0 | 11 | catalogue of data elements |
| MII core data set, module lung function 2027.0.0 | 3 | catalogue of data elements |
| MII core data set, module document 2027.0.1 | 11 | catalogue of data elements |

The maintainer added the last five modules on 2026-12-25, after the review of related guides on the page `related-work.md`. They account for 86 entries on 63 data elements. On 2026-12-26 every profile and path of these entries was checked against the snapshots of the versions in the table. All of them exist there. The content was compared as well: the definition of the data element with the title, short text and fixed values of the profile. 35 entries hold only for a part of the data element, only under a condition or as a second choice. They carry a remark from `mappings/mapping-remarks.csv`.

`docs/logical-models.md` describes how the mappings are generated. The profile `mihub-pr-pathway-care-plan` is mapped to `carePlan-eu-hdr` 1.0.0 and to `EHDSCarePlan`. Its example conforms to `carePlan-eu-hdr` in the validator (6.5.7, no terminology server, 2026-12-25).

All target profiles and paths were checked against the published packages on 2026-12-25, those of the Common Cancer Model against its repository. The assignment itself is an author draft and not clinically reviewed. 36 elements have no mapping to an EHDS model, for example consents, invitations, risk assessments and pathway decisions.

## Open points

- Review of the mappings. The maintainer does it later as part of work package 4 (decision of 2026-12-25).
- xShare Care Plan: map the aftercare plan once its profile exists and xShare has published a package.
- Test whether one instance can conform to a German base profile and to the matching EU base profile.
