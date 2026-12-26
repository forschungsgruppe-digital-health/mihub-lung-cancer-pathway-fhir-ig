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
| [Other tobacco or nicotine product](StructureDefinition-mihub-pr-smoking-other-product.html) | `Observation` | one product other than cigarettes |

### Initial entry

| Profile | Resource | Purpose |
| --- | --- | --- |
| [Route into the lung cancer pathway](StructureDefinition-mihub-pr-entry-route.html) | `Observation` | way in which the suspicion arose |
| [Symptom at the first presentation](StructureDefinition-mihub-pr-entry-presenting-symptom.html) | `Observation` | one symptom or "no symptoms" |
| [Initial clinical evaluation](StructureDefinition-mihub-pr-entry-clinical-evaluation.html) | `Observation` | one finding of the physical examination |
| [ECOG status at the first presentation](StructureDefinition-mihub-pr-entry-ecog-status.html) | `Observation` | general condition as grade 0 to 4 |
| [Cancer in the family](StructureDefinition-mihub-pr-entry-family-member-cancer.html) | `FamilyMemberHistory` | cancer of a relative |
| [Statement on the family history](StructureDefinition-mihub-pr-entry-family-history.html) | `Observation` | no cancer known, or unknown |
| [Occupational history](StructureDefinition-mihub-pr-entry-occupational-history.html) | `Observation` | occupations as text |
| [Occupational exposure to a lung carcinogen](StructureDefinition-mihub-pr-entry-carcinogen-exposure.html) | `Observation` | one carcinogenic agent with its period |
| [Basic laboratory tests at the first work-up](StructureDefinition-mihub-pr-entry-laboratory-report.html) | `DiagnosticReport`, derived from `ISiKLaborbefund` | laboratory report with the time of the blood collection |
| [Outcome of the outpatient work-up](StructureDefinition-mihub-pr-entry-outcome.html) | `Observation` | outcome of the work-up with its time |

### Early detection

| Profile | Resource | Purpose |
| --- | --- | --- |
| [Notice or reminder about the screening](StructureDefinition-mihub-pr-screening-invitation.html) | `Communication` | message of a practice or radiology to the person |
| [Participation in the screening](StructureDefinition-mihub-pr-screening-episode.html) | `EpisodeOfCare` | start, end and status of the participation |
| [Creditable smoking duration](StructureDefinition-mihub-pr-screening-smoking-duration.html) | `Observation` | duration of smoking in years according to the counting rule of the regulation |
| [Last suitable CT of the lung](StructureDefinition-mihub-pr-screening-prior-chest-ct.html) | `Procedure` | date and reason of the last suitable CT |
| [No symptoms and no ongoing care because of lung cancer](StructureDefinition-mihub-pr-screening-symptom-status.html) | `Observation` | requirement of the participation |
| [Medical suitability profile](StructureDefinition-mihub-pr-screening-medical-suitability.html) | `Observation` | assessment of the suitability by a physician |
| [Result of the eligibility check](StructureDefinition-mihub-pr-screening-eligibility-result.html) | `Observation` | result in total and for each requirement |
| [Decision on participation](StructureDefinition-mihub-pr-screening-participation-decision.html) | `Observation` | decision of the person |
| [Information before the screening](StructureDefinition-mihub-pr-screening-information.html) | `Procedure` | information consultation or handover of the information for insured persons |
| [Tobacco cessation: information and offer](StructureDefinition-mihub-pr-screening-cessation-offer.html) | `Procedure` | information and response to an offer |
| [Consent to the further use of the data](StructureDefinition-mihub-pr-screening-data-use-consent.html) | `Consent` | consent of the person for one purpose |
| [Consent to the transmission of the findings to the practice](StructureDefinition-mihub-pr-screening-transmission-consent.html) | `Consent` | consent of the person |
| [Report of the referring practice](StructureDefinition-mihub-pr-screening-eligibility-report.html) | `Composition` | report before the low-dose CT |
| [Justifying indication](StructureDefinition-mihub-pr-screening-justifying-indication.html) | `Procedure` | decision before every low-dose CT |
| [Information and consent on the low-dose CT](StructureDefinition-mihub-pr-screening-ct-consent.html) | `Procedure` | information by radiology and decision of the person |
| [Discussion of a finding that needs a work-up](StructureDefinition-mihub-pr-screening-result-discussion.html) | `Communication` | conversation with the person |
| [Referral to the work-up](StructureDefinition-mihub-pr-screening-clarification-referral.html) | `ServiceRequest` | start of the work-up with the proposed facilities |
| [Transmission of the report of the findings](StructureDefinition-mihub-pr-screening-result-communication.html) | `Communication` | transmission to the person or to the practice |

### Relations

- A step of the workflow definition points to an activity definition. Its inputs and outputs name the data element and, where one exists, the profile.
- The pathway instance points in `instantiatesCanonical` to the definition that it follows and in `activity.reference` to its pathway tasks. A pathway task points to its activity definition.
- Pack-years and smoking duration point in `derivedFrom` to the consumption periods that they are calculated from.
- The result of the eligibility check points in `derivedFrom` to the information that it rests on.
- The report of the referring practice combines the information in sections.
- The discussion of a finding that needs a work-up and the referral to the work-up point in `reasonReference` to the final result of the screening. The transmission of the report of the findings points in `payload` to the report. There are no profiles for the result and the report yet.
- The basic laboratory tests point in `result` to observations according to `ISiKLaboruntersuchung`. A group of laboratory tests points in `hasMember` to its single values.
- The outcome of the outpatient work-up can point in `derivedFrom` to the findings that it rests on.

The full list is under [Artifacts](artifacts.html).
