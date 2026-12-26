# 0005 — Branchings in the workflow definitions

- Status: accepted
- Date: 2026-12-26
- Deciders: Marcel Susky, Forschungsgruppe Digital Health (FGDH), TU Dresden
- Extends: [0002](0002-structure-of-the-pathway-definitions.md)

## Context

[0002](0002-structure-of-the-pathway-definitions.md) states the order of the steps with `before-start`. That does not tell whether two steps after the same step run at the same time or are alternatives. Only the text of the steps said so.

The nine BPMN models have 129 gateways with more than one way out. 94 are exclusive, 26 parallel, 5 inclusive and 4 event-based.

FHIR R4 has `PlanDefinition.action.selectionBehavior` for the choice among nested actions. The [methodology page of CPG-on-FHIR 2.0.0](https://hl7.org/fhir/uv/cpg/documentation-methodology.html) describes a parallel split and an exclusive split with it. There the steps are inside the group, and the group ends where the branches meet again.

## Decision

1. Every gateway with more than one way out is an action of its own, a branching. Its ways out are nested actions, the branches.

   | Gateway of the BPMN model | `selectionBehavior` |
   | --- | --- |
   | exclusive | `exactly-one` |
   | event-based | `exactly-one`, and every branch names its event in `trigger` |
   | parallel | `all` |
   | inclusive | `one-or-more` |

2. A branch holds no step. It carries its label, what follows it, the event that chooses it, and in words an end or a way back. All steps stay on the first level.
3. The order stays in `relatedAction`, also from a branch to the next step or branching. The position of an action in the list has no meaning.
4. These rules apply to the reading of `relatedAction`. They are part of the profile and of the page on the pathway frame.
   - An action that names several others starts all of them.
   - An action that follows several others waits for all that the sequence reaches, also after a way back. A branch that is not taken holds nothing up.
5. The relationship `before-end` stands for a message to a step that begins in another way. The message has to arrive before that step ends. The models have ten of them.
6. `trigger` names a start event of the model by its id, with the type `named-event`.
7. Conditions and ways back stay text, as in 0002. The description of a branch without a `relatedAction` says whether the sequence ends there or goes back. A way back starts with "Rücksprung:".
8. A gateway without a label gets a title that says what it is, for example "Parallele Zweige". A way out without a label next to a labelled one gets the missing answer and the note that the model has no label.
9. Two ValueSets limit `selectionBehavior` and `relationship` to the codes above. The invariant `mihub-workflow-1` allows branches only together with a `selectionBehavior`.

## Reasons

**No steps inside the branches.** Nested groups need branches that meet again at one place, with nothing that leaves or enters in between. That holds for 44 of the 128 branchings of the guide. In the others a branch ends, goes back, leads to another participant or meets a branch of another level. Steps inside the branches would have to be repeated there.

**A rule for branches that are not taken.** FHIR R4 says that an action with several dependencies depends on all of them. It does not say what happens when a selection excludes one of them. Without the rule the discharge consultation of the overarching sequence would wait for a rehabilitation that is not indicated.

**`before-end` for messages.** With `before-start` a message would start a step that begins in another way. The definition of `before-end` in FHIR R4 fits: the action has to be performed before the end of the related action. CPG-on-FHIR uses the same code for a step and the group around it.

## Consequences

- A system can tell alternatives from steps at the same time, and it knows which steps to wait for. It cannot choose a branch on its own, because the conditions are text.
- A system cannot tell an end from a way back without the description. 12 branches and 5 steps go back. There a person has to say where the sequence goes on. Until then the steps after the parallel branches have to wait, for example the tumour board during the treatment.
- `cpg-workflowdefinition` 2.0.0 forbids `selectionBehavior`, `cpg-strategydefinition` 2.0.0 allows it. The methodology page uses it all the same. Formal conformance ([issue 5](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/issues/5)) needs an answer to this first.
- `scripts/bpmn-coverage.test.mjs` compares every branching, branch and start event with the models. It takes them from `mappings/bpmn-branches.csv`.
- The sequences differ from the BPMN models in three points:
  - Where a model joins branches that run at the same time without a parallel gateway, BPMN runs the next task once per branch. The sequence runs it once. This applies to one task of the diagnostic work-up and to 20 tasks of the study inclusion.
  - In two places a model waits for something that never comes, see points 1 and 7 of [issue 177](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/issues/177) of the models. The sequence goes on there.
  - `Gateway_1drmrlk` of the screening is no branching. Both ways out lead to tasks that the guide joins in one step.
- The model of the study inclusion marks the results of the drug screening as optional for the molecular tumour board. `relatedAction` cannot say this. The sequence waits for them, as the joining gateway of the model does. The text of the step says that the board does not have to wait.
- The data elements that the catalogue names at a gateway stay at the step next to it. They could move to the branching later.
