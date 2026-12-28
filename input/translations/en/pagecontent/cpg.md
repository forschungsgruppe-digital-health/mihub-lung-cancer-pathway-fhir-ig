> This page belongs to a **preview** on the branch `claude/cpg-preview`. It shows what the guide looks like when it formally builds on [CPG-on-FHIR 2.0.0](http://hl7.org/fhir/uv/cpg/STU2). The branch `main` does not depend on CPG. Nothing is decided and nothing is clinically reviewed.
{: .ig-highlight .ig-highlight-grey}

**New to CPG?** The page [CPG explained](cpg-basics.html) describes its parts and terms and assesses whether CPG suits D3.2.

### From the model to the task

CPG separates what a pathway recommends from the order of the work. This results in two strands. Both start at the pathway and end at activities.

- **Content:** pathway, strategy, recommendation, activity. The preview shows this strand with one example, the smoking history.
- **Workflow:** pathway, workflow, activity. The preview shows the overarching workflow and the workflow of the screening with all steps. Only here are [inputs and outputs](cpg-data.html), because CPG forbids them in the pathway.

The [methodology of CPG 2.0.0](https://hl7.org/fhir/uv/cpg/STU2/methodology.html) requires separate profiles for pathway, strategy and recommendation. A profile exists for the workflow, but the methodology does not discuss it.

| Layer in CPG | Question | Artifact of the preview | Source |
| --- | --- | --- | --- |
| Pathway | Which sub-pathways are there? | [Lung cancer patient pathway](PlanDefinition-mihub-pd-pathway-lung-cancer.html) | BPMN, overarching pathway |
| Workflow | In which order? With which data? | [Sequence of the patient pathway](PlanDefinition-mihub-pd-pathway-lung-cancer-workflow.html), [sequence of the screening](PlanDefinition-mihub-pd-screening-workflow.html) | BPMN, overarching pathway and screening. Data from the catalogue |
| Strategy | Which recommendations belong to a sub-pathway? | [Screening strategy](PlanDefinition-mihub-pd-screening-strategy.html) | example |
| Recommendation | What is to be done and when? | [Collect the smoking history for the eligibility check](PlanDefinition-mihub-pd-screening-smoking-history.html) | example |
| Activity | What exactly is triggered? | [27 activities of the screening](cpg-data.html#screening), [activity collect smoking history](ActivityDefinition-mihub-ad-smoking-collect-history.html) | BPMN, screening and example |
| Questionnaire | How is it collected? | [Smoking history questionnaire](Questionnaire-mihub-qst-smoking-history.html) | profiles of the module [smoking](module-smoking.html) |
| Case feature | Which information results? | [Pack-years](StructureDefinition-mihub-pr-smoking-pack-years.html) | as on `main`, additionally marked as a case feature |
| Pathway of a person | What applies to this person? | [Pathway instance](CarePlan-mihub-exa-pathway-care-plan.html) and [pathway task](Task-mihub-exa-pathway-task.html) | synthetic |

The BPMN models are of version [v0.7.0-rc.3](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/tree/v0.7.0-rc.3/models).

### The sequence at a glance

The page of the [workflow definition](PlanDefinition-mihub-pd-pathway-lung-cancer-workflow.html) lists the steps but shows their order on the tabs XML and JSON only. The figure shows it.

<img src="cpg-workflow-en.svg" alt="Sequence of the lung cancer patient pathway. Two loops back to the diagnostics are dashed, because the FHIR artifact does not contain them." style="width: 100%; max-width: 1072px; float: none"/>

### What changes compared to main

The preview is of 25 December 2026. The column `main` shows the state of 28 December 2026. Since then, `main` contains all sub-pathways as workflows, with branchings, inputs and outputs and more data profiles. The preview does not follow these changes.

| Topic | `main` | Preview |
| --- | --- | --- |
| Dependencies | ISiK 6.0.0 and SDC 4.0.0 | ISiK 6.0.0 and CPG 2.0.0 |
| Guide | general guide | declares itself a computable guideline (`cpg-computableguideline`) |
| Pathway definition | two profiles: pathway and workflow | four profiles: pathway, workflow, strategy, recommendation |
| Branchings | `selectionBehavior` says whether branches run at the same time or alternatively | not possible, CPG forbids the element in the workflow |
| Activity, pathway instance, task | lean profiles with a mapping to CPG | derived from the profiles of CPG |
| Reference to persons | `Patient` | `Patient` of CPG, additionally requires a name only |
| Process codes | none | pathway and overarching workflow carry process codes of CPG |
| Inputs and outputs | data elements of the logical models, in all workflows | data elements of the logical models, overarching workflow and screening |

### What the preview shows

1. **One BPMN model becomes two resources.** The pathway definition of CPG forbids order and selection. The sequence needs a workflow definition of its own.
2. **Gateways can be represented only in part.** A selection is allowed only in the strategy and the recommendation. Conditions require a computable expression, for example in CQL. Here they are text in the description. The artifact does not tell whether a step waits for all of its predecessors or for one of them.
3. **Loops are missing.** Further diagnostics after the treatment planning and the way from the aftercare back to the diagnostics are not part of the artifact, neither in the preview nor on `main`. CPG allows cycles, but they need conditions that a system can evaluate.
4. **The process codes are coarse.** For four of the eight sub-pathways only the general code `guideline-based-care` fits. None fits the study inclusion, which has text instead.
5. **The kinds of activity of CPG cover the workflow only in part.** A kind fits six of the 27 steps of the screening, namely orders and messages. The other activities have no code. CPG always requires a questionnaire for collecting data.
6. **Inputs and outputs need an extension.** FHIR R4 states only the type of a resource per input and output. The extension [data element](StructureDefinition-mihub-ext-pathway-data-element.html) states which data element is meant.

### What is missing

- conditions as expressions and the related library in CQL
- strength of recommendation and evidence. Both need a reviewed source and the permission to use it
- the other seven sub-pathways as workflows with activities
- strategies and recommendations from a reviewed source
- case (`EpisodeOfCare`), strategy of a person (`RequestGroup`) and metrics

> [TODO(MS): Decide whether D3.2 needs formal conformance to CPG, see [issue 5](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/issues/5).]
{: .ig-highlight .ig-highlight-grey}
