> This page belongs to the [CPG preview](cpg.html). It explains CPG-on-FHIR in our own words and assesses whether it suits D3.2. The basis is version 2.0.0, read on 28 December 2026. The assessment is an author's draft. Nothing is decided.
{: .ig-highlight .ig-highlight-grey}

### In brief

- **CPG** stands for Clinical Practice Guidelines. CPG-on-FHIR is a guide by HL7. It describes how a guideline in text form becomes FHIR artifacts that a system can evaluate.
- CPG provides the design and **no clinical content**.
- The most important idea is a separation: What applies to everyone, what applies to this person, and how does the local site work?
- **Suitability for D3.2:** CPG fits well as a blueprint and a common language. It is not recommended as a formal basis at present. The reasons are given under [Suitability for D3.2](#suitability).

### Four levels of knowledge {#levels}

CPG describes the way from the text to the running system in four levels. Its focus is the third.

| Level | What it contains | In MiHUB |
| --- | --- | --- |
| L1, narrative | guideline as running text | S3 guidelines, directive and ordinance on lung cancer screening |
| L2, semi-structured | flow diagrams, data dictionary, decision tables | BPMN models and catalogue of data elements |
| L3, structured | FHIR artifacts, value sets, logic | this guide, without logic so far |
| L4, executable | running software at a site | does not exist yet |

The [methodology](https://hl7.org/fhir/uv/cpg/STU2/methodology.html) has four steps: select recommendations, represent them in semi-structured form, translate them to FHIR, validate.

### Case, plan and workflow {#concerns}

CPG keeps three things apart, so that one can change without touching the others.

- **Case:** What is known about the person? The single pieces of information are called case features. Example: 30 pack-years.
- **Plan:** What does the guideline recommend, for whom and when? Example: collect the smoking history for the eligibility check.
- **Workflow:** Who does it, in which order and with which means? Example: The practice collects the information and refers to radiology.

CPG covers the workflow in general terms only. It [explicitly excludes](https://hl7.org/fhir/uv/cpg/STU2/documentation-approach-12-02-separating-and-defining-case-plan-and-workflow.html) the workflows of a single site, because they vary too much.

### Building blocks {#building-blocks}

<img src="cpg-basics-en.svg" alt="Top, the template: The pathway leads to the activity through strategy and recommendation or through the workflow. Bottom, one person: Case and template result in the plan of the person, then in a task and a result. The result flows back into the case." style="width: 100%; max-width: 1072px; float: none"/>

The templates apply to all persons:

| Building block | Purpose | FHIR resource | Example |
| --- | --- | --- | --- |
| Pathway | holds the whole guideline together and names its parts | `PlanDefinition` | [Lung cancer patient pathway](PlanDefinition-mihub-pd-pathway-lung-cancer.html) |
| Strategy | groups recommendations that belong together | `PlanDefinition` | [Screening strategy](PlanDefinition-mihub-pd-screening-strategy.html) |
| Recommendation | one recommendation of the guideline as a rule: event, condition, action. Also source, strength and evidence | `PlanDefinition` | [Collect the smoking history for the eligibility check](PlanDefinition-mihub-pd-screening-smoking-history.html) |
| Workflow | steps with order, participants, inputs and outputs | `PlanDefinition` | [Sequence of the screening](PlanDefinition-mihub-pd-screening-workflow.html) |
| Activity | one single piece of work. CPG has fixed types for it, for example collect information, order a medication, order a service or send a message | `ActivityDefinition` | [Collect smoking history](ActivityDefinition-mihub-ad-smoking-collect-history.html) |
| Questionnaire | collects information | `Questionnaire` | [Smoking history questionnaire](Questionnaire-mihub-qst-smoking-history.html) |
| Case feature | describes one piece of information on the person, collected or calculated | `StructureDefinition` | [Pack-years](StructureDefinition-mihub-pr-smoking-pack-years.html) |
| Logic | calculates case features and checks conditions | `Library` with CQL | missing |
| Metric | measures whether the recommendations were followed | `Measure` | missing |

For one person, separate resources result from them:

| Building block | Purpose | FHIR resource | Example |
| --- | --- | --- | --- |
| Case | records that a person follows the pathway | `EpisodeOfCare` | missing |
| Plan of the person | names what is intended for this person | `CarePlan`, with open options `RequestGroup` | [Pathway instance](CarePlan-mihub-exa-pathway-care-plan.html) |
| Task | tracks whether a piece of work is done | `Task` | [Pathway task](Task-mihub-exa-pathway-task.html) |
| Result | documents what was done or found | for example `Procedure` or `Observation` | [Examples](examples.html) |

### From the template to the completed task {#lifecycle}

1. The person meets the **eligibility criteria** of the pathway and is **enrolled**. These are separate steps, because a person who meets the criteria may not want to take part.
2. The operation **`$apply`** applies the template to the person. It checks the conditions and returns **proposals**.
3. A professional accepts or rejects a proposal. An accepted proposal becomes a **plan** and then an **order**.
4. The order is fulfilled and documented as an **event**.
5. The event is new information in the case. The next application of the template takes it into account.

CPG does not require a system to do all of this. It distinguishes [levels of enablement](https://hl7.org/fhir/uv/cpg/STU2/documentation-approach-03-conformance-levels.html), from searchable guideline text to deep integration into the hospital software.

### Further terms {#terms}

| Term | German | Meaning |
| --- | --- | --- |
| knowledge artifact | Wissensartefakt | generic term for all templates: definitions, questionnaires, value sets and logic |
| asserted and inferred case feature | erhobenes und abgeleitetes Fallmerkmal | documented directly or calculated from other information, for example pack-years |
| event-condition-action rule | Regel aus Auslöser, Bedingung und Handlung | design of a recommendation: If something happens and the condition holds, the action follows |
| strength of recommendation | Empfehlungsgrad | how strongly the guideline recommends something |
| quality of evidence | Evidenzqualität | how certain the evidence is |
| common pathway | allgemeine Prozesse | 16 codes for broad steps of care such as registration, counselling or follow-up |
| activity profile | Aktivitätsprofil | profile for the definition, the request or the event of an activity type |
| CQL | Clinical Quality Language | language for conditions and calculations |
| CDS Hooks | CDS Hooks | interface that shows a hint in the software at the right moment |
| CRMI | Canonical Resource Management Infrastructure | HL7 guide on managing and sharing artifacts, with the levels shareable, computable, publishable and executable |
| SDC | Structured Data Capture | HL7 guide on questionnaires |
| EBMonFHIR | Evidence-based Medicine on FHIR | HL7 guide on evidence and its assessment |

### What formal conformance requires {#conformance}

A guide may use CPG as a model without conforming to it. A guide that declares conformance to version 2.0.0 has to do more. The table names the most important requirements and the state on `main` of 28 December 2026.

| Requirement in 2.0.0 | State on `main` |
| --- | --- |
| Profiles of CPG for pathway, strategy and recommendation | Pathway, workflow and activity are separate, but not derived from CPG. There is no strategy and no recommendation |
| Source per recommendation | present, per step instead of per recommendation |
| Strength and quality of evidence per recommendation, with a named rating system | Grade as text where the source assigns one. Quality of evidence is missing |
| Requests and events that follow the profiles of CPG | German profiles and profiles of this guide |
| Processes with the 16 codes for common processes | no codes |
| Artifacts, terminology and logic that follow the shareable profiles of CRMI | minimum elements taken over, no derivation |
| Statement on Must Support | present, see [Guidance](guidance.html) |

### What version 3.0.0 changes {#version-3}

The ballot version [3.0.0-ballot](https://github.com/HL7/cqf-recommendations/tree/3.0.0-ballot) helps this guide in several points.

| Topic | 2.0.0 | 3.0.0-ballot | Consequence for this guide |
| --- | --- | --- | --- |
| Branchings | not distinguishable in the workflow | The extension `cqf-applicabilityBehavior` says whether all applicable branches count or only the first one. It is allowed in the workflow as well | Parallel and exclusive gateways can be represented. This needs conditions that a system can evaluate. `selectionBehavior` remains forbidden in the workflow |
| Relationships between steps | `before-start` only | all relationships of FHIR | `before-end` for messages, as on `main`, is allowed |
| Loops | cycles are allowed | cycles are allowed, with the note that the conditions of each step still apply | Loops can be represented as soon as conditions can be evaluated |
| Mandatory elements on persons and organisations | for example name of the person, type of encounter, category of the diagnosis | dropped | German profiles fit more easily |
| Profiles of CRMI | mandatory | recommended | less effort |
| Logic in CQL | not clearly regulated | explicitly not mandatory | Conditions as text do not rule out conformance |
| Questionnaires | own extensions for images | SDC 4.0.0 | same version as on `main` |

Unchanged are the mandatory strength of recommendation and quality of evidence, the codes for common processes, the profiles of CPG for requests and events and the restrictions on the pathway.

**State of implementation on 30 December 2026:**

- **Standard:** The ballot version of 20 November 2026 has been [under ballot since 1 December](https://jira.hl7.org/browse/BALDEF-2566). The ballot closes on 13 January 2027 at 05:59 German time. By 29 December there were ten affirmative votes, 28 abstentions and no negative vote among 133 eligible voters. There is no final version. For 2.0.0, eleven months passed between ballot version and publication.
- **Software:** The reference engine [clinical-reasoning](https://github.com/cqframework/clinical-reasoning) evaluates `cqf-applicabilityBehavior` since version 3.21.0 of May 2025. HAPI FHIR 9.0.0 contains version 3.23.0. No source code for the new codes on preferences and metrics was found in version 4.19.0 of 23 December 2026.
- **Guides:** The guides of the WHO named below use 2.0.0.

#### Discussion at HL7 {#hl7-discussion}

HL7 collects change requests and decisions on CPG in a public issue tracker. These issues concern the guide:

| Issue | State | Consequence for this guide |
| --- | --- | --- |
| [FHIR-50150](https://jira.hl7.org/browse/FHIR-50150): the first applicable branch | applied in 3.0.0-ballot | So far CPG has no "else". Every branch has to state its condition in full. With `any` the first applicable branch counts. The order of the branches then matters |
| [FHIR-58945](https://jira.hl7.org/browse/FHIR-58945): condition cannot be evaluated | decided for FHIR R6 | If data are missing, processing should stop and not take the next branch. The description of `$apply` in 3.0.0-ballot does not mention this case |
| [FHIR-49942](https://jira.hl7.org/browse/FHIR-49942): mandatory name of the person | applied in 3.0.0-ballot | The reason was anonymised persons. CPG should regulate only what the infrastructure needs |
| [FHIR-27922](https://jira.hl7.org/browse/FHIR-27922): lanes and pools of BPMN | decided in 2024, not applied in 3.0.0-ballot | A fixed mapping from lanes to participants is still missing. The guide keeps its own |
| [FHIR-27161](https://jira.hl7.org/browse/FHIR-27161): data flow between steps | rejected in October 2026 | HL7 points to the new interactive decision support. The references to data elements in this preview remain a solution of our own |

For two obstacles no issue was found on 30 December 2026:

- The workflow profile forbids `selectionBehavior`. The page on methodology describes exclusive and parallel gateways with exactly this element.
- Strength of recommendation and quality of evidence are mandatory. A rule for statements and expert consensus without a grade is missing.

HL7 also works on the link to BPMN. The [Field Guide to Sharable Clinical Pathways](https://www.hl7.org/implement/standards/product_brief.cfm?product_id=701) was published as an informative document on 27 August 2026. A [project on the exchange of process state](https://jira.hl7.org/browse/PSS-2435) between BPMN systems and CPG is accepted. No result of it was found.

### Suitability for D3.2 {#suitability}

The criteria are a proposal of the author's draft.

| What the guide should achieve | Suitability | Reason |
| --- | --- | --- |
| Represent guidelines in a traceable way | good | The recommendation with source, strength and evidence is the core of CPG. |
| Separate pathway, workflow and activity | good | The parts can be reviewed and reused one by one. `main` has taken over the separation. |
| Name the data of each step | good | Case features correspond to the data elements of the catalogue. The reference to a single element needs an extension of our own. |
| Transfer BPMN models | partial | Order, participants, inputs and outputs work. But the workflow profile of 2.0.0 forbids `selectionBehavior`. So nothing says whether branches run at the same time or alternatively. [Version 3.0.0](#version-3) closes this gap. CPG allows loops, they are still missing in this guide. |
| Evaluate the pathway by machine | partial | CPG intends conditions in CQL. Our conditions are text. They would have to be clinically reviewed and translated first. |
| Use German profiles | partial | Patient, task and request would have to fit two families of profiles at once. Two example patients of ISiK 6.0.0 meet the patient profile of CPG. Such a test is missing for tasks and requests. |
| Connect to other initiatives | partial | The SMART Guidelines of the WHO build on CPG 2.0.0. The digital guideline registry of the AWMF uses EBMonFHIR and a preview version of FHIR 6 instead. |
| Represent the legal basis of the screening | low | Of the 61 source references of the screening only two carry a grade of recommendation. The others point to the ordinance and the directive or to statements and expert consensus of the S3 guideline. |
| Represent transitions between organisations | low | Participants are roles, and settings of care can be named with codes. There is no building block for the handover between organisations. For four of the eight sub-pathways only the generic code `guideline-based-care` fits. |

Others have found the same gap for gateways, participants and loops. [Helm and others](https://ebooks.iospress.nl/pdf/doi/10.3233/SHTI220311) transferred pathways between `PlanDefinition` and BPMN in 2022. The order worked. Decisions, swimlanes and loops remained open.

#### Recommendation {#recommendation}

> **Use CPG as a blueprint and do not declare formal conformance.** This matches the provisional decision of 25 December 2026.
{: .ig-highlight .ig-highlight-green}

1. **Now:** Keep the terms, the separation and the minimum elements of CPG and document the mapping. This is implemented on `main`.
2. **Possible later:** Represent single recommendations of the S3 guideline with strength and evidence as recommendations of CPG. Sub-pathways with many graded recommendations suit this better than the screening. This requires a clinical review and the permission to use the content.
3. **Reassess** as soon as [version 3.0.0](#version-3) is published. The objection on branchings is then gone, the one on strength and evidence remains. Reassess as well when a partner requires conformance or a target system runs `$apply` and CQL.

> [TODO(MS): Decide whether D3.2 needs formal conformance to CPG, see [issue 5](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/issues/5).]
{: .ig-highlight .ig-highlight-grey}

### Sources {#sources}

The sources were read on 28 December 2026, the issue tracker of HL7 on 30 December 2026.

- HL7 International: [Clinical Practice Guidelines 2.0.0](https://hl7.org/fhir/uv/cpg/STU2/), STU 2 of 26 November 2024, FHIR R4, read at the [tag 2.0.0](https://github.com/HL7/cqf-recommendations/tree/2.0.0) of the source repository
- HL7 International: [3.0.0-ballot](https://github.com/HL7/cqf-recommendations/tree/3.0.0-ballot), ballot version of 20 November 2026, with [change log](https://github.com/HL7/cqf-recommendations/blob/3.0.0-ballot/input/pagecontent/changes.md)
- HL7 International: [issues on CPG](https://jira.hl7.org/issues/?jql=project%20%3D%20FHIR%20AND%20Specification%20%3D%20%22FHIR-cpg%22) in the public issue tracker. The minutes of the work group in the HL7 Confluence require a login and were not read.
- Reference engine: [version 4.19.0](https://github.com/cqframework/clinical-reasoning/tree/v4.19.0) and the [dependencies of HAPI FHIR 9.0.0](https://github.com/hapifhir/hapi-fhir/blob/v9.0.0/pom.xml)
- WHO: dependencies of [smart-base](https://github.com/WorldHealthOrganization/smart-base/blob/main/sushi-config.yaml) and [smart-immunizations](https://github.com/WorldHealthOrganization/smart-immunizations/blob/main/sushi-config.yaml)
- AWMF, project Dissolve-E: [guide of the guideline registry](https://fhir.awmf.org), draft 0.3.0, dependencies in the [source repository](https://github.com/Dissolve-E/awmf-ig)
- Helm and others: [FHIR2BPMN](https://ebooks.iospress.nl/pdf/doi/10.3233/SHTI220311), 2022
- Own findings: [analysis A1](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/blob/claude/cpg-preview/docs/analysis/A1-cpg-on-fhir.md) and [source references per step](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/blob/main/mappings/step-sources.csv)
