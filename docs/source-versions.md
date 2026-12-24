# Versions of the sources

This file records which version of each source the guide is built on. Change it in the same commit that moves the guide to another version of a source.

## Models and data elements

| Source | Version | Commit | Date of the commit | Licence |
| --- | --- | --- | --- | --- |
| [mihub-lung-cancer-pathway](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway) | v0.7.0-rc.3 | `288f678b7931006513eeee8de14090d0edfc09ff` | 2026-12-15 | models CC BY-SA 4.0, documentation CC BY 4.0 |
| [mihub-lung-cancer-pathway-data-elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements) | v0.2.0-rc.1 | `f05ba5e528e158015a96f9a5302c462027f15a6f` | 2026-12-21 | content CC BY 4.0, scripts Apache 2.0, third-party content under the terms of its owners |

Both are release candidates. No model has a final release yet. The guide does not copy files from these repositories. It refers to them.

## Tools

The versions of SUSHI, IG Publisher, validator and the publisher template are pinned in `scripts/toolchain.env`, `ig.ini` and the caller workflows. They come from mihub-fhir-ig-template v0.1.0.

## Packages

`sushi-config.yaml` has no dependency yet. A package becomes a dependency only when a profile of the guide derives from one of its profiles. The table lists the candidates and the latest final R4 version in the FHIR registry (https://packages.fhir.org, read 2026-12-25).

| Package | Latest final version | Planned use | Remark |
| --- | --- | --- | --- |
| `de.basisprofil.r4` | 1.6.0 | base profiles | |
| `de.gematik.isik` | 6.0.0 | `ISiKRaucherStatus` for the module `smoking` | ships no snapshots, see `docs/build.md`. Loads modules of the MII core data set as transitive dependencies |
| `hl7.fhir.uv.sdc` | 4.0.0 | questionnaire of the risk profile | |
| `de.medizininformatikinitiative.kerndatensatz.base` | 2027.0.0 | open | 2027.0.0 needs packages that are served by the terminology server of the BfArM only. Until the maintainer has accepted its conditions, the version to use is 2026.0.1 |
| `de.medizininformatikinitiative.kerndatensatz.onkologie` | 2026.0.3 | open | |
| `hl7.fhir.uv.cpg` | 2.0.0 | subject of analysis A1 | |
| `hl7.fhir.uv.crmi` | 2.0.0 | subject of analysis A3 | |

Modules of the MII core data set are allowed as package dependencies. No file is copied from their repositories.

## Dependency tree

No dependency yet. Record the tree here when the first dependency is added.
