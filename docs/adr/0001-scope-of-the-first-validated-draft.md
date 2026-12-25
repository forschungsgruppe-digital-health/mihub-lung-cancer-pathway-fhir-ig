# 0001 — Scope of the first validated draft

- Status: accepted
- Date: 2026-12-25
- Deciders: Marcel Susky, Forschungsgruppe Digital Health (FGDH), TU Dresden

## Context

The BPMN models of the patient pathway v0.7.0-rc.3 describe an overarching pathway and its sub-pathways. The catalogue of data elements v0.3.0-rc.1 has data elements for the initial entry and the screening. It has none for the diagnostic work-up and the treatment planning. A guide that covers every sub-pathway a little cannot be validated by clinical experts.

## Decision

The first validated draft covers the overarching pathway and the sub-pathways **initial entry** and **screening** completely. All other sub-pathways stay drafts without a sequence of their own.

"Completely" means that every task of the three BPMN models is a step of a workflow definition, that the data elements of the catalogue have profiles, and that the examples pass the validator.

## Consequences

- `scripts/bpmn-coverage.test.mjs` fails when a task of the three models has no step. Profiles for the data elements follow in later pull requests.
- The overarching pathway points to the sequence of the two sub-pathways and names the others as not specified.
- A clinical review can start with two sub-pathways instead of waiting for all of them.
