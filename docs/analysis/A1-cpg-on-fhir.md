# A1 — CPG-on-FHIR

- Status: second pass, recommendation unchanged, two open points
- Date: 2026-12-25
- Source: package `hl7.fhir.uv.cpg` 2.0.0 from https://packages.fhir.org (package date 2024-11-26, licence CC0-1.0), differentials of the StructureDefinitions. The narrative pages of the guide have not been read yet.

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

The recommendation becomes final after these open points:

- read the narrative pages of CPG on the intended use of pathway, strategy and workflow definitions,
- run one instance through the validator against `cpg-task` and a German Patient profile at once,
- compare with ADR 0008 of `workflow-on-fhir`, which names the subset the engine executes.

## Question to the maintainer

Is a mapping to CPG enough for D3.2, or do partners or reviewers expect formal conformance to the CPG profiles?
