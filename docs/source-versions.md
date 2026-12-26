# Versions of the sources

This file records which version of each source the guide is built on. Change it in the same commit that moves the guide to another version of a source.

## Models and data elements

| Source | Version | Commit | Date of the commit | Licence |
| --- | --- | --- | --- | --- |
| [mihub-lung-cancer-pathway](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway) | v0.7.0-rc.3 | `288f678b7931006513eeee8de14090d0edfc09ff` | 2026-12-15 | models CC BY-SA 4.0, documentation CC BY 4.0 |
| [mihub-lung-cancer-pathway-data-elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements) | branch `dev`, after v0.3.0-rc.1 | `5a1c64c128417afecfe3d8ef355b8d533964b5bf` | 2026-12-26 | content CC BY 4.0, scripts Apache 2.0, third-party content under the terms of its owners |

The models are at a release candidate. The catalogue is at a commit after its release candidate that has not been released yet, see `docs/logical-models.md`. No model has a final release yet. The guide does not copy files from these repositories. It refers to them. `mappings/bpmn-tasks.csv`, `mappings/bpmn-branches.csv` and the workflow definitions take over ids, names, participants and order of the tasks and gateways from the models. The logical models take over the data elements of the catalogue.

The workflow definitions, the questionnaire and `mappings/step-sources.csv` use these sources:

| Source | Version | Read |
| --- | --- | --- |
| [Lungenkrebs-Früherkennungs-Verordnung (LuKrFrühErkV)](https://www.gesetze-im-internet.de/lukrfr_herkv/BJNR0A20A0024.html) | 2024-05-15, as published on the page | 2026-12-26 |
| [Krebsfrüherkennungs-Richtlinie (KFE-RL) of the G-BA](https://www.g-ba.de/downloads/62-492-4074/KFE-RL_2025-12-18_iK-2026-03-12.pdf) | 2025-12-18, in force since 2026-03-12 | 2026-12-26, section D. III |
| [Tragende Gründe of the G-BA on the screening](https://www.g-ba.de/downloads/40-268-11634/2025-06-18_KFE-RL_Einf-Lungenkrebsfrueherkennung-Niedrigdosis-CT-Raucher_TrG.pdf) | decision of 2025-06-18 | 2026-12-25, sections on the duration of smoking |
| [S3-Leitlinie Lungenkarzinom](https://www.leitlinienprogramm-onkologie.de/leitlinien/lungenkarzinom), AWMF 020-007OL | 5.1, July 2026, long version | 2026-12-26, all recommendations outside chapters 10 and 15 |
| [S3-Leitlinie Palliativmedizin](https://www.leitlinienprogramm-onkologie.de/leitlinien/palliativmedizin), AWMF 128-001OL | 3.1, December 2026, long version | 2026-12-26, all recommendations of chapters 4 to 8, 20 and 21 |
| [Onkopedia, NSCLC](https://www.onkopedia.com/de/onkopedia/guidelines/lungenkarzinom-nicht-kleinzellig-nsclc/@@guideline/html/index.html) | April 2025 | 2026-12-26, table 12 |
| [Onkopedia, SCLC](https://www.onkopedia.com/de/onkopedia/guidelines/lungenkarzinom-kleinzellig-sclc/@@guideline/html/index.html) | August 2026 | 2026-12-26, table 9 |

## Tools

The versions of SUSHI, IG Publisher, validator and the publisher template are pinned in `scripts/toolchain.env`, `ig.ini` and the caller workflows. They come from mihub-fhir-ig-template v0.1.0.

## Packages

`sushi-config.yaml` has two dependencies since 2026-12-25, `de.gematik.isik` 6.0.0 and `hl7.fhir.uv.sdc` 4.0.0. A package becomes a dependency only when a profile of the guide derives from one of its profiles or an artifact of the guide conforms to one. The table lists the candidates and the latest final R4 version in the FHIR registry (https://packages.fhir.org, read 2026-12-25).

| Package | Latest final version | Planned use | Remark |
| --- | --- | --- | --- |
| `de.basisprofil.r4` | 1.6.0 | base profiles | |
| `de.gematik.isik` | 6.0.0 | `ISiKRaucherStatus` for the module `smoking`, `ISiKLaborbefund` and `ISiKLaboruntersuchung` for the module `entry` | ships no snapshots, see `docs/build.md`. Loads modules of the MII core data set as transitive dependencies |
| `hl7.fhir.uv.sdc` | 4.0.0 | `mihub-qst-screening-eligibility` | profiles `sdc-questionnaire-behave` and `sdc-questionnaire-pop-exp`. ISiK 6.0.0 depends on the same version. The validator 6.5.7 cannot load `sdc-questionnaireresponse`, so the example does not name it |
| `de.medizininformatikinitiative.kerndatensatz.base` | 2027.0.0 | open | 2027.0.0 needs two packages that the registry does not have, see `docs/build.md`. Until then the version to use is 2026.0.1 |
| `de.medizininformatikinitiative.kerndatensatz.bildgebung` | 2027.0.0 | base profiles for the examination, the findings and the recommendation of the screening | the maintainer decided on 2026-12-25 to wait for 2027.0.0 and not to use 2026.0.0. It needs `bfarm.terminologien.icdo3` 2019.0.0 and `kbv.all.terminology.allergyintolerance` 1.0.0, which https://packages.fhir.org and https://packages2.fhir.org did not serve on 2026-12-26 |
| `de.medizininformatikinitiative.kerndatensatz.onkologie` | 2026.0.3 | mapping now, base profiles for the oncology modules later | see analysis A2 |
| `de.medizininformatikinitiative.kerndatensatz.bildgebung` | 2027.0.0 | mapping, no dependency | as a dependency it needs `kerndatensatz.base` 2027.0.0, see above |
| `de.medizininformatikinitiative.kerndatensatz.laborbefund` | 2027.0.1 | no dependency, `ISiKLaborbefund` has the same structure | read on 2026-12-26. As a dependency it needs `kerndatensatz.base` 2027.0.0, see above, and `hl7.fhir.uv.crmi` 3.0.0-ballot |
| `de.medizininformatikinitiative.kerndatensatz.symptom` | 2027.0.0 | mapping, no dependency | as a dependency it needs `hl7.fhir.uv.crmi` 3.0.0-ballot |
| `de.medizininformatikinitiative.kerndatensatz.pros` | 2026.7.0 | mapping, no dependency | as a dependency it needs `de.gematik.isik` 5.1.1 |
| `de.medizininformatikinitiative.kerndatensatz.lungenfunktion` | 2027.0.0 | mapping, no dependency | as a dependency it needs `kerndatensatz.base` 2027.0.0, see above |
| `de.medizininformatikinitiative.kerndatensatz.dokument` | 2027.0.1 | mapping, no dependency | as a dependency it needs `kerndatensatz.base` 2027.0.0, see above |
| `hl7.fhir.uv.cpg` | 2.0.0 | mapping, no dependency | see analysis A1 |
| `hl7.fhir.uv.crmi` | 2.0.0 | mapping, no dependency | see analysis A3 |
| `xtehr.eu.ehds.models` | 1.0.0 | mapping, no dependency | R5 logical models, see analysis A2 |

SUSHI and the IG Publisher load `hl7.fhir.uv.extensions.r4` for every guide without an entry in `sushi-config.yaml`. On 2026-12-26 they took version 5.4.1. The profile `MiHUB_PR_Screening_Episode` uses the extension `workflow-statusReason` of this package (maturity level 2, trial use). Versions 5.3.0 and 5.4.1 hold it. Version 5.2.0, which ISiK 6.0.0 names, does not.

Modules of the MII core data set are allowed as package dependencies. No file is copied from their repositories.

## Dependency tree

Resolved on 2026-12-25 from https://packages.fhir.org for `de.gematik.isik` 6.0.0. The guide uses `ISiKRaucherStatus`, `ISiKLaborbefund` and `ISiKLaboruntersuchung`. The other packages are loaded because ISiK depends on them.

| Package | Version |
| --- | --- |
| `de.gematik.isik` | 6.0.0 |
| `de.basisprofil.r4` | 1.6.0 |
| `de.ihe-d.terminology` | 3.0.1 |
| `de.gematik.terminology` | 1.0.6 |
| `de.gematik.ti` | 1.3.1 |
| `de.fhir.medication` | 1.0.7 |
| `dvmd.kdl.r4` | 2025.0.1 |
| `hl7.fhir.uv.sdc` | 4.0.0 |
| `hl7.fhir.uv.subscriptions-backport.r4` | 1.1.0 |
| `hl7.fhir.uv.extensions.r4` | 5.2.0 |
| `hl7.fhir.uv.tools.r4` | 1.1.2 |
| `hl7.fhir.r4.examples` | 4.0.1 |
| `hl7.terminology.r4` | 7.1.0 |
| `de.medizininformatikinitiative.kerndatensatz.base` | 2026.0.0 |
| `de.medizininformatikinitiative.kerndatensatz.meta` | 2026.0.0 |
