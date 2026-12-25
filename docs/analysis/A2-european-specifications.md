# A2 — European and international specifications

- Status: first pass from the packages, proposals are preliminary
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
| xShare Yellow Button | `hl7.eu.fhir.xshare-yb` 0.2.0 | R4 | two CapabilityStatements, no profiles. Depends on SMART Health Cards and Links | none for the pathway. A candidate for the interfaces of the lung health pass |
| International Patient Summary | `hl7.fhir.uv.ips` 2.0.1 | R4 | 32 profiles and 36 value sets | Condition, Procedure, Observation. Already a transitive dependency of the European guides |
| mCODE | `hl7.fhir.us.mcode` 4.0.0 | R4 | 53 profiles, 25 of them on Observation, 103 value sets. Depends on US Core 6.1.0 and Genomics Reporting 2.0.0 | oncology content: staging, tumour markers, treatment |

No package with the name EEHRxF exists in the registry. The European guides above (base, patient summary, discharge report, laboratory, imaging, health data API) are the FHIR side of the European electronic health record exchange format.

TODO(MS): confirm that these packages are the specifications meant by "EHDS models", "EEHRxF guide" and "xShare" in the decision.

## Preliminary proposals

| Candidate | Proposal | Reason | Sketch |
| --- | --- | --- | --- |
| HL7 Europe Base and Core | mapping now, dependency to be decided in phase 4 | final and R4. The German base profiles and ISiK are the binding basis in Germany. Whether a profile can derive from both families is not tested | declare conformance to the EU base profile in `meta.profile` of examples, or add `imposeProfile`, after a validator test |
| European Patient Summary | reference only | no final version. Subject of the pass guide | link on the page of related specifications |
| Hospital Discharge Report | mapping for the CarePlan of the aftercare module | final. Its CarePlan profiles are the closest European counterpart of the aftercare plan. A dependency would load the R5 logical models and IPS | ConceptMap or mapping table from the aftercare plan to the discharge report CarePlan |
| Laboratory Report | reference only | no laboratory profiles are planned for version 1.0.0 | link |
| Imaging Report | reference only until a final version exists | ballot only. Relevant for the screening module later | link, review again when 1.0.0 is final |
| EHDS logical models | mapping | R5 logical models cannot be a dependency of an R4 guide without cross-version handling. They are the European reference for data sets | `mapping` entries in the logical models of this guide, as the implementation plan foresees |
| xShare Yellow Button | reference only | no profiles, version 0.2.0 | link, review for the pass guide |
| International Patient Summary | no direct dependency | reached through the German and European profiles where needed | none |
| mCODE | mapping, no dependency | US realm, built on US Core. The MII oncology module is the German counterpart | mapping table for staging and treatment elements in phase 4 |

## Open points

- Read the narrative pages of the discharge report and of the EU base guide on CarePlan and on the relation to national base profiles.
- Test whether one instance can conform to a German base profile and to the matching EU base profile.
- Compare the MII oncology module 2026.0.3 with mCODE 4.0.0 for the elements the pathway needs.

## Question to the maintainer

Which of the candidates matter to the partners of the project first? The proposal is to start with the discharge report CarePlan for the aftercare plan and with the EHDS logical models.
