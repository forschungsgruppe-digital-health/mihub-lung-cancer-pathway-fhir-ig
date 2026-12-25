# Versions of the sources

This file records which version of each source the guide is built on. Change it in the same commit that moves the guide to another version of a source.

## Models and data elements

| Source | Version | Commit | Date of the commit | Licence |
| --- | --- | --- | --- | --- |
| [mihub-lung-cancer-pathway](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway) | v0.7.0-rc.3 | `288f678b7931006513eeee8de14090d0edfc09ff` | 2026-12-15 | models CC BY-SA 4.0, documentation CC BY 4.0 |
| [mihub-lung-cancer-pathway-data-elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements) | v0.3.0-rc.1 | `5c05afc8b5c3899be120d4ac244cdd7b4b61ae27` | 2026-12-25 | content CC BY 4.0, scripts Apache 2.0, third-party content under the terms of its owners |

Both are release candidates. No model has a final release yet. The guide does not copy files from these repositories. It refers to them.

## Tools

The versions of SUSHI, IG Publisher, validator and the publisher template are pinned in `scripts/toolchain.env`, `ig.ini` and the caller workflows. They come from mihub-fhir-ig-template v0.1.0.

## Packages

`sushi-config.yaml` has one dependency, `de.gematik.isik` 6.0.0, since 2026-12-25. A package becomes a dependency only when a profile of the guide derives from one of its profiles. The table lists the candidates and the latest final R4 version in the FHIR registry (https://packages.fhir.org, read 2026-12-25).

| Package | Latest final version | Planned use | Remark |
| --- | --- | --- | --- |
| `de.basisprofil.r4` | 1.6.0 | base profiles | |
| `de.gematik.isik` | 6.0.0 | `ISiKRaucherStatus` for the module `smoking` | ships no snapshots, see `docs/build.md`. Loads modules of the MII core data set as transitive dependencies |
| `hl7.fhir.uv.sdc` | 4.0.0 | questionnaire of the risk profile | |
| `de.medizininformatikinitiative.kerndatensatz.base` | 2027.0.0 | open | 2027.0.0 needs packages that are served by the terminology server of the BfArM only. Until the maintainer has accepted its conditions, the version to use is 2026.0.1 |
| `de.medizininformatikinitiative.kerndatensatz.onkologie` | 2026.0.3 | mapping now, base profiles for the oncology modules later | see analysis A2 |
| `de.medizininformatikinitiative.kerndatensatz.bildgebung` | 2027.0.0 | mapping, no dependency | as a dependency it needs `kerndatensatz.base` 2027.0.0, see above |
| `de.medizininformatikinitiative.kerndatensatz.symptom` | 2027.0.0 | mapping, no dependency | as a dependency it needs `hl7.fhir.uv.crmi` 3.0.0-ballot |
| `de.medizininformatikinitiative.kerndatensatz.pros` | 2026.7.0 | mapping, no dependency | as a dependency it needs `de.gematik.isik` 5.1.1 |
| `de.medizininformatikinitiative.kerndatensatz.lungenfunktion` | 2027.0.0 | mapping, no dependency | as a dependency it needs `kerndatensatz.base` 2027.0.0, see above |
| `de.medizininformatikinitiative.kerndatensatz.dokument` | 2027.0.1 | mapping, no dependency | as a dependency it needs `kerndatensatz.base` 2027.0.0, see above |
| `hl7.fhir.uv.cpg` | 2.0.0 | mapping, no dependency | see analysis A1 |
| `hl7.fhir.uv.crmi` | 2.0.0 | mapping, no dependency | see analysis A3 |
| `xtehr.eu.ehds.models` | 1.0.0 | mapping, no dependency | R5 logical models, see analysis A2 |

Modules of the MII core data set are allowed as package dependencies. No file is copied from their repositories.

## Dependency tree

Resolved on 2026-12-25 from https://packages.fhir.org for `de.gematik.isik` 6.0.0. The guide uses `ISiKRaucherStatus` only. The other packages are loaded because ISiK depends on them.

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
