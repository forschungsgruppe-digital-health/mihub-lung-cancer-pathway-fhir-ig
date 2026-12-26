# A1 — CPG-on-FHIR

- Status: provisional decision of the maintainer of 2026-12-25: minimal and a mapping, one open point
- Date: 2026-12-25
- Source: package `hl7.fhir.uv.cpg` 2.0.0 from https://packages.fhir.org (package date 2024-11-26, licence CC0-1.0), differentials of the StructureDefinitions. Of the narrative pages, the one on the methodology was read on 2026-12-26, see the update below.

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

Formal conformance is not required for now (decision of 2026-12-25). [Issue 5](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/issues/5) keeps the question open. The recommendation becomes final after this open point:

- read the narrative pages of CPG on the intended use of pathway, strategy and workflow definitions. The page on the methodology is done.

## Decision and implementation

The maintainer decided on 2026-12-25: minimal and a mapping, provisional. The module `pathway` holds four lean profiles.

| Profile | Taken over from CPG | Not taken over |
| --- | --- | --- |
| `mihub-pr-pathway-plan-definition` | `type` and `action` required, as in `cpg-computableplandefinition`. `action.title` required, as in the pathway, strategy and workflow definitions | the split into pathway, strategy and workflow definitions, the CPG extensions |
| `mihub-pr-pathway-activity-definition` | `kind` required, as in `cpg-computableactivity` | the fixed request profiles of the activity profiles |
| `mihub-pr-pathway-care-plan` | `category`, `title` and in `activity.detail` the elements `kind`, `code` and `description` required, as in `cpg-careplan` | the references to CPG profiles |
| `mihub-pr-pathway-task` | nothing, `cpg-task` adds no required element | the references to CPG profiles, the binding of `code` |

`action.relatedAction.relationship` is fixed to `before-start` and `action.id` is required. Both follow the subset of ADR 0008 of `workflow-on-fhir` (concept, section 7.1), which is accepted there and not built yet.

Update of 2026-12-25: `mihub-pr-pathway-plan-definition` is replaced by `mihub-pr-pathway-pathway-definition` and `mihub-pr-pathway-workflow-definition`. The split into pathway and workflow definitions is now taken over from CPG, see [ADR 0002](../adr/0002-structure-of-the-pathway-definitions.md). The strategy definition is not taken over.

Update of 2026-12-26: The [methodology page](https://hl7.org/fhir/uv/cpg/documentation-methodology.html) of CPG 2.0.0 maps a parallel and an exclusive split of BPMN to a group of actions with `selectionBehavior`. It does not say which of the CPG profiles such a plan definition conforms to, and `cpg-workflowdefinition` forbids the element. The workflow definitions of this guide now use `selectionBehavior` for the gateways and the relationship `before-end` for messages, see [ADR 0005](../adr/0005-branchings-in-the-workflow-definitions.md). That answers point 2 above: a workflow definition holds sequence flows and gateways, and conditions stay text.

The mapping is in `input/fsh/mappings/pathway.fsh` and appears on the mapping tab of each profile.

Test on 2026-12-25 with the FHIR validator 6.5.7 without a terminology server: the synthetic examples of the module conform to `cpg-computableplandefinition`, `cpg-computableactivity`, `cpg-careplan` and `cpg-task` 2.0.0 with 0 errors. The test covered the examples of that day, not the workflow definitions that replaced them. The patient of the examples conforms to `cpg-patient`. A test with a German Patient profile is still missing.

## Question that remains

Do partners or reviewers of D3.2 expect formal conformance to the CPG profiles?
