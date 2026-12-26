This page assigns the profiles of the guide to the modules and shows how they relate. All profiles are drafts. The other modules have no profiles of their own yet.

### Pathway frame

| Profile | Resource | Purpose |
| --- | --- | --- |
| [Pathway definition](StructureDefinition-mihub-pr-pathway-pathway-definition.html) | `PlanDefinition` | list of the sub-pathways |
| [Workflow definition](StructureDefinition-mihub-pr-pathway-workflow-definition.html) | `PlanDefinition` | steps and branchings of a pathway or sub-pathway with order, participants, inputs, outputs and sources |
| [Activity definition](StructureDefinition-mihub-pr-pathway-activity-definition.html) | `ActivityDefinition` | a single activity that a step points to |
| [Pathway instance](StructureDefinition-mihub-pr-pathway-care-plan.html) | `CarePlan` | patient pathway of a person |
| [Pathway task](StructureDefinition-mihub-pr-pathway-task.html) | `Task` | one task in the patient pathway of a person |

### Smoking history

| Profile | Resource | Purpose |
| --- | --- | --- |
| [Smoking status](StructureDefinition-mihub-pr-smoking-status.html) | `Observation`, derived from `ISiKRaucherStatus` | smoking status according to ISiK 6.0.0 |
| [Cigarette consumption period](StructureDefinition-mihub-pr-smoking-consumption-period.html) | `Observation` | period with the number of cigarettes per day |
| [Pack-years](StructureDefinition-mihub-pr-smoking-pack-years.html) | `Observation` | pack-years with the method of calculation |

### Early detection

| Profile | Resource | Purpose |
| --- | --- | --- |
| [Creditable smoking duration](StructureDefinition-mihub-pr-screening-smoking-duration.html) | `Observation` | duration of smoking in years according to the counting rule of the regulation |
| [No symptoms and no ongoing care because of lung cancer](StructureDefinition-mihub-pr-screening-symptom-status.html) | `Observation` | requirement of the participation |
| [Medical suitability profile](StructureDefinition-mihub-pr-screening-medical-suitability.html) | `Observation` | assessment of the suitability by a physician |
| [Result of the eligibility check](StructureDefinition-mihub-pr-screening-eligibility-result.html) | `Observation` | result in total and for each requirement |
| [Decision on participation](StructureDefinition-mihub-pr-screening-participation-decision.html) | `Observation` | decision of the person |
| [Information before the screening](StructureDefinition-mihub-pr-screening-information.html) | `Procedure` | information consultation or handover of the information for insured persons |
| [Tobacco cessation: information and offer](StructureDefinition-mihub-pr-screening-cessation-offer.html) | `Procedure` | information and response to an offer |
| [Consent to the transmission of the findings to the practice](StructureDefinition-mihub-pr-screening-transmission-consent.html) | `Consent` | consent of the person |
| [Report of the referring practice](StructureDefinition-mihub-pr-screening-eligibility-report.html) | `Composition` | report before the low-dose CT |

### Relations

- A step of the workflow definition points to an activity definition. Its inputs and outputs name the data element and, where one exists, the profile.
- The pathway instance points in `instantiatesCanonical` to the definition that it follows and in `activity.reference` to its pathway tasks. A pathway task points to its activity definition.
- Pack-years and smoking duration point in `derivedFrom` to the consumption periods that they are calculated from.
- The result of the eligibility check points in `derivedFrom` to the information that it rests on.
- The report of the referring practice combines the information in sections.

The full list is under [Artifacts](artifacts.html).
