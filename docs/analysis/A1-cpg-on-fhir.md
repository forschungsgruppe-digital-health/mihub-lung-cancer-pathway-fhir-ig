# A1 — CPG-on-FHIR

- Status: provisional decision of the maintainer of 2026-12-25: minimal and a mapping, one open point
- Date: 2026-12-25
- Source: package `hl7.fhir.uv.cpg` 2.0.0 from https://packages.fhir.org (package date 2024-11-26, licence CC0-1.0), differentials of the StructureDefinitions. The narrative pages were read on 2026-12-28 at the tag 2.0.0 of https://github.com/HL7/cqf-recommendations.

## Question

Which mandatory elements, extensions and dependencies do the CPG profiles for PlanDefinition, ActivityDefinition, CarePlan and Task add to FHIR R4? Should the guide derive from them or define lean profiles of its own?

## Dependencies of the package

`hl7.fhir.r4.core` 4.0.1, `hl7.terminology.r4` 6.1.0, `hl7.fhir.uv.extensions.r4` 5.1.0. No dependency on CRMI, CQL or US Core in the package manifest.

The package holds 6 profiles on PlanDefinition, 18 on ActivityDefinition, 14 on Task, 1 on CarePlan and 28 extensions.

## Findings per profile

"Required" lists elements whose minimum cardinality rises to 1. "Forbidden" lists elements set to 0..0. Must-support flags are counted and not listed.

| Profile | Base | Required | Forbidden | Extensions | Remark |
| --- | --- | --- | --- | --- | --- |
| `cpg-computableplandefinition` | PlanDefinition | `type`, `action` | none | `cpg-enabled`, `cpg-partOf` on the resource. On `action`: `cqf-strengthOfRecommendation`, `cpg-directionOfRecommendation`, `cqf-qualityOfEvidence`, `cpg-rating`. All optional | 25 must-support elements. `library` is must-support and optional. `action.participant.role` has a preferred binding |
| `cpg-pathwaydefinition` | computable plan definition | `action.title`, `action.description`, `action.code` (extensible binding to `cpg-common-process-vs`) | `action.input`, `output`, `relatedAction`, `type`, `groupingBehavior`, `selectionBehavior`, `requiredBehavior`, `precheckBehavior`, `cardinalityBehavior`, `transform`, `dynamicValue` | none added | `action.definition` may point to a strategy or a workflow definition only |
| `cpg-strategydefinition` | computable plan definition | `action.title`, `action.description`, `action.code` | `action.type`, `groupingBehavior`, `requiredBehavior`, `precheckBehavior`, `cardinalityBehavior`, `transform`, `dynamicValue` | none added | allows `relatedAction` and `selectionBehavior`. `action.definition` may point to a recommendation definition only |
| `cpg-workflowdefinition` | computable plan definition | `action.title`, `action.description` | `action.type`, `groupingBehavior`, `selectionBehavior`, `requiredBehavior`, `precheckBehavior`, `cardinalityBehavior`, `transform`, `dynamicValue` | `cpg-participantCapabilityStatement` on `action.participant` | allows `relatedAction`, `input` and `output` |
| `cpg-recommendationdefinition` | computable plan definition | none added | none | none added | `action.definition` may point to a computable activity or an order set |
| `cpg-computableactivity` | ActivityDefinition | `kind` | none | none | 13 must-support elements |
| `cpg-servicerequestactivity` | computable activity | `profile` (fixed to `cpg-servicerequest`), `intent` (fixed `proposal`), `doNotPerform` | none | none | `kind` fixed to `ServiceRequest`, `code` carries a pattern from the CPG activity type code system |
| `cpg-careplan` | CarePlan | `category`, `title`, `activity.detail.kind`, `activity.detail.code`, `activity.detail.description` | none | `cpg-planFor`, optional | references are narrowed to CPG profiles: `subject` to `cpg-patient`, `encounter`, `careTeam`, `addresses` and `activity.detail.location` likewise |
| `cpg-task` | Task | none | none | `cpg-rationale`, `cpg-pertinent`, `cpg-rating`, modifier extension `request-doNotPerform`. All optional | `for` is narrowed to `cpg-patient`, `encounter` to `cpg-encounter`. `code` has an extensible binding to `cpg-activity-type-vs` |

## What follows for this guide

1. The additional mandatory elements are few. Deriving from `cpg-computableplandefinition`, `cpg-computableactivity` and `cpg-task` would cost little in data.
2. The pathway, strategy and workflow profiles restrict the structure of `action`. A pathway definition forbids `relatedAction` and `selectionBehavior`. The implementation plan of this guide maps BPMN gateways to `condition` or `selectionBehavior` and sequence flows to `relatedAction`. That fits a workflow definition for sequence flows and a strategy definition for selection. It does not fit a single profile. A BPMN sub-pathway would have to be split over two or three CPG layers.
3. `cpg-careplan` and `cpg-task` narrow references to CPG profiles of Patient, Encounter, CareTeam, Condition and Location. A German guide derives these resources from the German base profiles or ISiK. An instance would have to conform to both profile families at once. The CPG profiles on that side are light: `cpg-patient` requires `name`, `cpg-encounter` requires `type`, `cpg-condition` requires `category` and `code`, `cpg-careteam` requires `status`, `name` and `subject`. They fix no values and add no required bindings. Conformance to both families therefore looks feasible. It has not been run through the validator yet.
4. The CPG activity profiles fix `ActivityDefinition.profile` to CPG request profiles, for example `cpg-servicerequest`. The same conflict with German request profiles applies.

## Preliminary recommendation

Define lean R4 profiles of the guide for PlanDefinition, ActivityDefinition, CarePlan and Task. Take over the element choices of the CPG computable profiles where they fit. Document the relation to CPG as a mapping. Do not add `hl7.fhir.uv.cpg` as a dependency for now.

Formal conformance is not required for now (decision of 2026-12-25). [Issue 5](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/issues/5) keeps the question open.

## Decision and implementation

The maintainer decided on 2026-12-25: minimal and a mapping, provisional. The module `pathway` holds four lean profiles.

| Profile | Taken over from CPG | Not taken over |
| --- | --- | --- |
| `mihub-pr-pathway-plan-definition` | `type` and `action` required, as in `cpg-computableplandefinition`. `action.title` required, as in the pathway, strategy and workflow definitions | the split into pathway, strategy and workflow definitions, the CPG extensions |
| `mihub-pr-pathway-activity-definition` | `kind` required, as in `cpg-computableactivity` | the fixed request profiles of the activity profiles |
| `mihub-pr-pathway-care-plan` | `category`, `title` and in `activity.detail` the elements `kind`, `code` and `description` required, as in `cpg-careplan` | the references to CPG profiles |
| `mihub-pr-pathway-task` | nothing, `cpg-task` adds no required element | the references to CPG profiles, the binding of `code` |

`action.relatedAction.relationship` is fixed to `before-start` and `action.id` is required. Both follow the subset of ADR 0008 of `workflow-on-fhir` (concept, section 7.1), which is accepted there and not built yet.

The mapping is in `input/fsh/mappings/pathway.fsh` and appears on the mapping tab of each profile.

Test on 2026-12-25 with the FHIR validator 6.5.7 without a terminology server: the synthetic examples of the module conform to `cpg-computableplandefinition`, `cpg-computableactivity`, `cpg-careplan` and `cpg-task` 2.0.0 with 0 errors. The patient of the examples conforms to `cpg-patient`. A test with a German Patient profile is still missing.

## Preview of formal conformance

The maintainer asked for a preview on a separate branch on 2026-12-25. The branch `claude/cpg-preview` adds the dependency `hl7.fhir.uv.cpg` 2.0.0 and derives the profiles of the module `pathway` from CPG. The page `cpg.md` shows the result. The branch is not meant to be merged before a decision.

| Finding | Consequence |
| --- | --- |
| `cpg-pathwaydefinition` allows neither `relatedAction` nor `selectionBehavior` | the overarching BPMN model becomes two PlanDefinitions, a pathway definition and a workflow definition that points to it with `cpg-partOf` |
| `cpg-workflowdefinition` allows `relatedAction` but no `selectionBehavior` | exclusive gateways need `condition` with a computable expression. The preview states them as text |
| the binding of `action.code` to the common processes of CPG has 16 codes | four of the eight sub-pathways get `guideline-based-care`. The study inclusion has no suitable code and carries text |
| `cpg-collectinformationactivity` fixes `profile` to `cpg-questionnairetask`, which requires a questionnaire in `Task.input` | every activity that collects data needs a Questionnaire |
| `cpg-pathwaydefinition` forbids `action.input` and `action.output`, `cpg-workflowdefinition` allows both | inputs and outputs are part of the workflow definitions. The BPMN model of the screening is a workflow definition of its own with one ActivityDefinition per step |
| `DataRequirement` of FHIR R4 has a type and a profile but no name | the extension `mihub-ext-pathway-data-element` points to the data element of the logical model. `scripts/pathway-data-elements.test.mjs` checks that the element exists |
| `cpg-strategydefinition` allows only recommendation definitions in `action.definition` | the strategy holds recommendations. The first version of the preview held steps of the BPMN model there, which was wrong |
| `cpg-patient` requires `name` only | the example patients of ISiK 6.0.0 `PatientinNormal` and `PatientinMusterfrau` meet the profile. The only error of the test concerns a German extension whose package was not loaded |

The narrative pages on plan, common pathway and conformance were read in the repository `HL7/cqf-recommendations` on 2026-12-25, state of its main branch, which is newer than 2.0.0. They describe a pathway as a grouping of strategies and recommendations and leave the order of the work to the workflow. That confirms the first finding. The page on plan states in the caption of its model that a pathway can reference strategy and workflow definitions, and that workflow definitions describe activities, their relationships, participants, inputs and outputs. The published version 2.0.0 does not contain this sentence. Its methodology requires the profiles for recommendation, strategy and pathway and does not mention the workflow definition. They recommend the CRMI shareable profiles and do not require CRMI or CQL.

Correction of 2026-12-28: that last statement holds for the main branch and for the ballot version 3.0.0-ballot of 2026-11-19 only. Version 2.0.0 was read at its tag. Its page on conformance requires knowledge artifacts, terminology and logic to conform to at least the shareable profiles of CRMI, although the package does not list CRMI as a dependency. It also requires strength of recommendation and quality of evidence for each recommendation. The definition profiles for pathway and workflow have the same restrictions in both versions.

## Suitability for D3.2

The page `cpg-basics.md` explains CPG and assesses its suitability. Summary of 2026-12-28, proposal of the author's draft:

- CPG suits the guide as a blueprint and a common language. Formal conformance is not recommended for now.
- 294 of the 663 source references on `main` are expert consensus without a grade, 106 have no grade at all. In the screening, 2 of 61 references carry a grade. The mandatory rating of CPG 2.0.0 therefore has no source for most steps.
- The guide of the AWMF guideline registry (Dissolve-E, draft 0.3.0, repository `Dissolve-E/awmf-ig` read on 2026-12-28) depends on EBMonFHIR and FHIR 6.0.0-snapshot1 and not on CPG. The WHO guides `smart-base`, `smart-immunizations` and `smart-hiv` depend on CPG 2.0.0.
- Correction of 2026-12-28: CPG 2.0.0 allows cycles among related actions, but only the relationship `before-start` (processing rules 7 and 8). The loops are missing in this guide, not in CPG.
- The ballot version 3.0.0 adds `cqf-applicabilityBehavior` to `cpg-computableplandefinition`. `cpg-workflowdefinition` inherits it, and the example `cpg-common-registration` uses it. It also allows all relationships, drops content constraints such as `Patient.name` and turns the CRMI profiles into a recommendation. Strength of recommendation and quality of evidence stay mandatory.
- Support in software: the engine `cqframework/clinical-reasoning` evaluates the extension since 3.21.0, and HAPI FHIR 9.0.0 ships 3.23.0.
- Issue tracker of HL7, read on 2026-12-30 (specification `FHIR-cpg`, 259 issues): the ballot BALDEF-2566 runs from 2026-12-01 to 2027-01-13, 04:59 UTC. FHIR-27922 (mapping of BPMN lanes and pools) was agreed in 2024 and is not applied in 3.0.0-ballot. FHIR-27161 (data flow in the workflow) was rejected on 2026-10-14. FHIR-58945 decides for FHIR R6 that an unknown condition stops the evaluation. No issue covers the ban on `selectionBehavior` in `cpg-workflowdefinition` or a recommendation without a grade.
- With `cqf-applicabilityBehavior` set to `any`, the order of the branches has a meaning. ADR 0005 on `main` says that the position of an action has none.
- Reassess when 3.0.0 is published, when a partner requires conformance or when a target system runs `$apply` and CQL.

## Question that remains

Do partners or reviewers of D3.2 expect formal conformance to the CPG profiles?
