# A3 — CRMI

- Status: provisional decision of the maintainer of 2026-12-25: minimal and a mapping
- Date: 2026-12-25
- Sources: package `hl7.fhir.uv.crmi` 2.0.0 from https://packages.fhir.org (package date 2026-07-02, licence CC0-1.0), differentials of the StructureDefinitions. Repository `kerndatensatz-meta` of the Medical Informatics Initiative at commit `c789175f8d083429d33b0a49e755424049ca5ffa` (2026-12-15, two commits after v2027.0.0), read only.

## Question

What does `hl7.fhir.uv.crmi` offer for versioning and artifact metadata? What does the MII use of it? What should this guide use?

## What the package contains

Dependencies: `hl7.fhir.r4.core` 4.0.1, `hl7.terminology.r4` 7.2.0, `hl7.fhir.uv.extensions.r4` 5.3.0.

CRMI defines two profile families for most canonical resource types, among them PlanDefinition, ActivityDefinition, StructureDefinition, ValueSet, CodeSystem, ConceptMap, Questionnaire, CapabilityStatement and ImplementationGuide.

| Family | Required elements (PlanDefinition as example) | Extensions |
| --- | --- | --- |
| shareable | `url`, `version`, `title`, `description` | `cqf-knowledgeCapability`, `artifact-versionAlgorithm`, `artifact-versionPolicy`, `web-source` |
| publishable | `date` | `package-source` on `meta`, `artifact-copyrightLabel`, `artifact-authoritativeSource`, `cqf-artifactComment`. Must-support on `identifier`, `contact`, `useContext`, `jurisdiction`, `purpose`, `usage`, `copyright`, `approvalDate`, `lastReviewDate`, `effectivePeriod`, `topic`, `author`, `editor`, `reviewer`, `endorser`, `relatedArtifact` |

Both families carry one invariant: if knowledge capabilities are stated, they include the capability of the family. The package also contains profiles for libraries, manifests and operations for packaging and releasing artifacts. They are not needed for a guide that is built with SUSHI and the IG Publisher.

## What the MII uses

`kerndatensatz-meta` depends on `hl7.fhir.uv.crmi` 3.0.0-ballot. Its ImplementationGuide resource claims the CRMI profiles for shareable and publishable implementation guides. RuleSets in `input/fsh/rulesets/crmi.fsh` and `version.fsh` add to the artifacts:

- the version algorithm (SemVer) and a strict version policy,
- the package source (`package-source` with package id, version and URI),
- a copyright label, an approval date, a topic and the contributors,
- an effective period,
- the claim of the shareable and publishable profiles through `meta.profile` and knowledge capabilities.

The module template of the MII (v1.0.3), from which the method of this guide is derived, has no CRMI content.

## What it would bring to this guide

1. A declared version algorithm. The guide uses SemVer with Release Please. The extension `artifact-versionAlgorithm` states that in every artifact. It comes from `hl7.fhir.uv.extensions.r4` and needs no dependency on CRMI.
2. The mandatory elements of the shareable family are a useful minimum for PlanDefinitions and ActivityDefinitions: `url`, `version`, `title`, `description`. The convention check of the guide can enforce them without CRMI.
3. `approvalDate`, `lastReviewDate`, `effectivePeriod`, `author`, `reviewer` and `endorser` match what the guide needs to record the clinical acceptance of each sub-pathway. They are plain R4 elements of PlanDefinition and ActivityDefinition.
4. Formal conformance to the publishable profiles adds many must-support elements. For profiles and value sets of this guide that is more than the first releases need.

## Preliminary recommendation

Phase 1: no dependency on CRMI. Add the version algorithm extension to all artifacts through a RuleSet. Require the shareable minimum for PlanDefinition and ActivityDefinition in the convention check. Use the R4 elements for approval and review to record acceptance.

Phase 2, before version 1.0.0: decide on formal conformance to `crmi-shareable*` for PlanDefinition and ActivityDefinition. The final version of CRMI at that time decides, because the MII already builds on a ballot of 3.0.0 and this guide allows final packages only.

Open points: the narrative pages of CRMI have not been read. The difference between CRMI 2.0.0 and the 3.0.0 ballot has not been compared. [Issue 5](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/issues/5) keeps both points and the question of formal conformance.

## Decision and implementation

The maintainer decided on 2026-12-25: minimal and a mapping, provisional. That is phase 1 of the recommendation.

- The RuleSets `Publisher` and `PublisherInstance` add the extension `artifact-versionAlgorithm` with `semver` to every artifact.
- The profiles for PlanDefinition and ActivityDefinition require `url`, `version`, `title`, `experimental` and `description`. `crmi-shareableactivitydefinition` requires `experimental` too, `crmi-shareableplandefinition` does not.
- Rule C13 of the convention check enforces `url`, `version`, `title` and `description` and compares the version with the version of the guide.
- `approvalDate`, `lastReviewDate` and `effectivePeriod` are must-support and record the acceptance.
- The mapping is in `input/fsh/mappings/pathway.fsh`.

Test on 2026-12-25 with the FHIR validator 6.5.7 without a terminology server: the examples conform to `crmi-shareableplandefinition` and `crmi-shareableactivitydefinition` 2.0.0 with 0 errors.

## Question that remains

Should PlanDefinitions and ActivityDefinitions of version 1.0.0 formally claim the CRMI shareable profiles? Decide before version 1.0.0.
