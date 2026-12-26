# 0004 — Draft of all sub-pathways

- Status: points 1 and 3 accepted, points 2 and 4 proposed
- Date: 2026-12-25
- Deciders: Marcel Susky, Forschungsgruppe Digital Health (FGDH), TU Dresden
- Extends: [0001](0001-scope-of-the-first-validated-draft.md)

## Context

[0001](0001-scope-of-the-first-validated-draft.md) left all sub-pathways except the initial entry and the screening without a sequence. The BPMN repository has a model for every sub-pathway. The models for the diagnostic work-up, the treatment planning, the treatment, the aftercare and the palliative care are not accepted yet. The model for the study inclusion comes from an earlier project and describes one programme at two sites. No acceptance is intended for it.

## Decision

1. The guide holds the complete frame of the pathway as a draft. Every sub-pathway has a workflow definition derived from its BPMN model v0.7.0-rc.3, whether the model is accepted or not.
2. The five sub-pathways of care that are new have one activity definition per step. The study inclusion has none, because its model is specific to one programme.
3. Every page states that the content is made with AI and that the human review is pending. The page of a module names the state of its model.
4. The scope of the first validated draft stays as in 0001. Only the initial entry and the screening get profiles for their data elements now.

## Consequences

- A change of a model that is under acceptance changes its workflow definition. `scripts/bpmn-coverage.test.mjs` shows the difference after a new extraction.
- The catalogue assigns no data element to a task of the new models. The inputs and outputs of these steps are a proposal and need a clinical review.
- Unnamed tasks of a model stay visible as open tasks. The guide does not fill gaps of a model.
