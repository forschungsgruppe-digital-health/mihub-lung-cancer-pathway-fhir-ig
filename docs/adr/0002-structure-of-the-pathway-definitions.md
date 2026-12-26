# 0002 — Structure of the pathway definitions

- Status: accepted
- Date: 2026-12-25
- Deciders: Marcel Susky, Forschungsgruppe Digital Health (FGDH), TU Dresden

## Context

One PlanDefinition profile covered the pathway, its sequence and its steps. A preview on the branch `claude/cpg-preview` derived every profile from CPG-on-FHIR 2.0.0. It showed that the separation of CPG helps, and that the dependency brings little beyond it, see [analysis A1](../analysis/A1-cpg-on-fhir.md).

The BPMN models hold more than FHIR can express in a simple way: conditions at gateways, ways back and alternative ends. Conditions as executable expressions need a language such as CQL or FHIRPath and data that the guide does not specify yet.

## Decision

1. The pathway, its sequence and its activities are separate artifacts: `MiHUB_PR_Pathway_PathwayDefinition`, `MiHUB_PR_Pathway_WorkflowDefinition` and `MiHUB_PR_Pathway_ActivityDefinition`. The guide does not depend on CPG.
2. Conditions and ways back are text in `action.description`. Everything else is machine-readable: order, participants, time limits, inputs, outputs and sources.
3. Every step names its task in the BPMN model in `action.documentation` with the type `derived-from`. The label is the id of the task, the address holds the version of the model.
4. An input or output points to an element of a logical model through the extension `mihub-ext-pathway-data-element`. Only elements of the catalogue are allowed.
5. Every activity has the kind `Task`. What a step issues, for example a referral, is an output of the step.
6. `hl7.fhir.uv.sdc` 4.0.0 becomes a dependency when the questionnaire of the screening is added.

## Consequences

- A system can show the steps, their order and their data. It cannot decide on its own which branch a person takes.
- A step that follows a condition is only reached in some cases. `before-start` states the order of two steps, not that both happen.
- FHIR has no participant for "the care network as a whole", so the steps of the overarching sequence name no participant.
- The profile `mihub-pr-pathway-plan-definition` is replaced. No release contained it.
- A later step to formal conformance with CPG stays possible, because the separation is the same.
