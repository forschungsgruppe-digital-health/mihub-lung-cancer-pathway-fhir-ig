> This page belongs to a **preview** on the branch `claude/cpg-preview`. It shows what the guide looks like when it formally builds on [CPG-on-FHIR 2.0.0](http://hl7.org/fhir/uv/cpg/STU2). The branch `main` does not depend on CPG. Nothing is decided and nothing is clinically reviewed.
{: .ig-highlight .ig-highlight-grey}

### From the model to the task

CPG splits a pathway into layers. The preview shows one complete chain, from the patient pathway to the data element pack-years.

| Layer in CPG | Question | Artifact of the preview | Source |
| --- | --- | --- | --- |
| Pathway | Which sub-pathways are there? | [Lung cancer patient pathway](PlanDefinition-mihub-pd-pathway-lung-cancer.html) | BPMN, overarching pathway |
| Workflow | In which order? | [Sequence of the patient pathway](PlanDefinition-mihub-pd-pathway-lung-cancer-workflow.html) | BPMN, overarching pathway |
| Strategy | Which steps does a sub-pathway have? | [Screening strategy](PlanDefinition-mihub-pd-screening-strategy.html) | BPMN, screening |
| Recommendation | What is to be done and when? | [Collect the smoking history for the eligibility check](PlanDefinition-mihub-pd-screening-smoking-history.html) | example |
| Activity | What exactly is triggered? | [Activity collect smoking history](ActivityDefinition-mihub-ad-smoking-collect-history.html) | example |
| Questionnaire | How is it collected? | [Smoking history questionnaire](Questionnaire-mihub-qst-smoking-history.html) | profiles of the module [smoking](module-smoking.html) |
| Case feature | Which information results? | [Pack-years](StructureDefinition-mihub-pr-smoking-pack-years.html) | as on `main`, additionally marked as a case feature |
| Pathway of a person | What applies to this person? | [Pathway instance](CarePlan-mihub-exa-pathway-care-plan.html) and [pathway task](Task-mihub-exa-pathway-task.html) | synthetic |

The BPMN models are of version [v0.7.0-rc.3](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/tree/v0.7.0-rc.3/models).

### The sequence at a glance

The page of the [workflow definition](PlanDefinition-mihub-pd-pathway-lung-cancer-workflow.html) lists the steps but shows their order on the tabs XML and JSON only. The figure shows it.

<img src="cpg-workflow-en.svg" alt="Sequence of the lung cancer patient pathway. Two loops back to the diagnostics are dashed, because the FHIR artifact does not contain them." style="width: 100%; max-width: 1072px; float: none"/>

### What changes compared to main

| Topic | `main` | Preview |
| --- | --- | --- |
| Dependencies | ISiK 6.0.0 | ISiK 6.0.0 and CPG 2.0.0 |
| Guide | general guide | declares itself a computable guideline (`cpg-computableguideline`) |
| Pathway definition | one profile on `PlanDefinition` | four profiles: pathway, workflow, strategy, recommendation |
| Activity, pathway instance, task | lean profiles with a mapping to CPG | derived from the profiles of CPG |
| Reference to persons | `Patient` | `Patient` of CPG, additionally requires a name only |
| Process codes | none | every step carries a process code of CPG |

### What the preview shows

1. **One BPMN model becomes two resources.** The pathway definition of CPG forbids order and selection. The sequence needs a workflow definition of its own.
2. **Gateways can be represented only in part.** A selection is allowed only in the strategy and the recommendation. Conditions require a computable expression, for example in CQL. Here they are text in the description. The artifact does not tell whether a step waits for all of its predecessors or for one of them.
3. **Loops are missing.** Further diagnostics after the treatment planning and the way from the aftercare back to the diagnostics cannot be represented with `before-start`. This applies to `main` as well.
4. **The process codes are coarse.** For four of the eight sub-pathways only the general code `guideline-based-care` fits. None fits the study inclusion, which has text instead.
5. **Activities are bound to CPG.** Every kind of activity prescribes a target profile of CPG. A task that collects data always needs a questionnaire.

### What is missing

- conditions as expressions and the related library in CQL
- strength of recommendation and evidence. Both need a reviewed source and the permission to use it
- the other seven sub-pathways as strategies
- case (`EpisodeOfCare`), strategy of a person (`RequestGroup`) and metrics

> [TODO(MS): Decide whether D3.2 needs formal conformance to CPG, see [issue 5](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/issues/5).]
{: .ig-highlight .ig-highlight-grey}
