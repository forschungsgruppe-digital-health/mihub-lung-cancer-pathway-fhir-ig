# Build

## Local build

```bash
bash scripts/build-local.sh          # prepare, SUSHI, IG Publisher
bash scripts/build-local.sh --sushi  # prepare and SUSHI only
```

You need Node 22, Java 17 or newer, Ruby with Jekyll 4.4.1, Graphviz for diagrams and network access to `packages.fhir.org`, `github.com` and the terminology server. `TX_SERVER` overrides the terminology server. `PUBLISHER_JAR` points to an existing `publisher.jar`. The script checks its SHA-256 in every case.

The build ends with an error when the IG Publisher reports one or more errors.

## Tool versions

| Tool | Version | Source, checked on 2026-12-24 |
| --- | --- | --- |
| IG Publisher | 3.0.11 | https://github.com/HL7/fhir-ig-publisher/releases/tag/3.0.11 |
| SUSHI | 3.21.1 | https://www.npmjs.com/package/fsh-sushi |
| Jekyll | 4.4.1 | https://rubygems.org/gems/jekyll |
| HL7 Java validator | 6.5.7 | https://github.com/hapifhir/org.hl7.fhir.core/releases/tag/6.5.7 |
| Gefyra/fhir-pkg-tool | 0.5.0 | https://github.com/Gefyra/fhir-pkg-tool |

The versions are in `scripts/toolchain.env` for local builds and in the `env:` blocks of the reusable workflows of `mihub-fhir-ig-template`. In an IG repository the workflows decide. Raise a version in the template repository, not in an IG.

## Packages the IG Publisher refuses

`scripts/prepare-build.sh` runs before SUSHI, locally and in every workflow. It installs the packages listed in `scripts/preinstall-packages.txt` from the FHIR registry into the package cache, after checking the SHA-256 of the tarball and without the listed path.

Today the list has one entry: `de.ihe-d.terminology` 3.0.1 ships a packed `.git` directory under `package/other`. The IG Publisher 3.x stops on it. The package is a transitive dependency of `de.gematik.isik` and of modules of the MII core data set.

## Packages without snapshots

`de.gematik.isik` 6.0.0 ships its StructureDefinitions without snapshots. SUSHI cannot derive from them. In GitHub Actions the step `Install dependencies and generate missing snapshots` of `ci_build.yml` runs [Gefyra/fhir-pkg-tool](https://github.com/Gefyra/fhir-pkg-tool), which writes the snapshots into the package cache. For a local build run the same tool once before `build-local.sh`. Its README describes the download of the binary.

Tested on 2026-12-25 with the profile `mihub-pr-smoking-status`, which derives from `ISiKRaucherStatus`. Locally the tool v0.5.1 was built from source with Maven and run as `java -jar fhir-pkg-tool.jar --sushi-deps-file sushi-config.yaml`. It wrote 182 snapshots and SUSHI finished without errors.

## Known QA errors

`de.gematik.isik` 6.0.0 depends on `hl7.fhir.uv.subscriptions-backport.r4` 1.1.0. That package declares FHIR 4.0.0. The IG Publisher 3.0.11 reports one error for it: "This IG is for FHIR version 4.0.1, while the package 'hl7.fhir.uv.subscriptions-backport.r4#1.1.0' is for FHIR version 4.0.0". The guide cannot remove it. `ig-build.yml` and `release.yml` therefore allow one error with `max-qa-errors: 1`. `scripts/build-local.sh` still ends with exit code 1 on this error. Found on 2026-12-25.

## Packages that the registry does not have

`de.medizininformatikinitiative.kerndatensatz.base` 2027.0.0 depends on `kbv.all.terminology.allergyintolerance` 1.0.0 and `bfarm.terminologien.icdo3` 2019.0.0. On 2026-12-26 neither https://packages.fhir.org nor https://packages2.fhir.org served them. Without them the packages cannot be installed completely. This template has no step to load packages from another server. Use `base` 2026.0.1. Only the maintainer may accept download conditions of a third party, for example of the BfArM.

## Section signs in texts

The IG Publisher 3.0.11 reads the text between two section signs in one paragraph or table cell as a conformance statement and removes both signs. It does so in generated texts, in titles, in Markdown pages and in the views `*.json.html`, `*.xml.html` and `*.ttl.html`. The downloads `*.json`, `*.xml` and `*.ttl` are correct. No parameter switches it off. The character reference `&#167;` does not help.

Use one section sign per text and per table cell at most. Write "Paragraf" or "section" for every further one. `scripts/step-sources.test.mjs` checks this for the tables of the guidelines.
