// Module pathway (Pfadrahmen). Draft. Lean profiles for the definition and the
// execution of the pathway. Provisional decision of the maintainer of
// 2026-12-25: no dependency on hl7.fhir.uv.cpg or hl7.fhir.uv.crmi. The profiles
// take over the required elements of the computable profiles of CPG 2.0.0 and of
// the shareable profiles of CRMI 2.0.0. input/fsh/mappings/pathway.fsh holds the
// mapping, docs/analysis/A1 and A3 the reasons.

// Minimum of the CRMI shareable profiles, and the R4 elements that record the
// approval of an artifact.
RuleSet: ShareableMinimum
* extension contains http://hl7.org/fhir/StructureDefinition/artifact-versionAlgorithm named versionAlgorithm 0..1 MS
* url 1..1 MS
* version 1..1 MS
* title 1..1 MS
* experimental 1..1 MS
* description 1..1 MS
* approvalDate MS
* lastReviewDate MS
* effectivePeriod MS

Profile: MiHUB_PR_Pathway_PlanDefinition
Parent: PlanDefinition
Id: mihub-pr-pathway-plan-definition
Title: "Pfaddefinition"
Description: "Definition eines Patientenpfads oder Teilpfads als PlanDefinition. Die Reihenfolge der Schritte steht nur in relatedAction mit der Beziehung before-start."
* insert Publisher
* insert Translation(^title, en, "Pathway definition")
* insert Translation(^description, en, [["Definition of a patient pathway or sub-pathway as a PlanDefinition. Only relatedAction with the relationship before-start states the order of the steps."]])
* ^status = #draft
* ^experimental = true
* insert ShareableMinimum
* type 1..1 MS
* action 1..* MS
// The id addresses the action from relatedAction. The subset with before-start
// as the only relationship follows ADR 0008 of workflow-on-fhir.
* action.id 1..1
* action.title 1..1 MS
* action.description MS
* action.condition MS
* action.relatedAction MS
* action.relatedAction.relationship = #before-start
* action.selectionBehavior MS
* action.definition[x] MS

Profile: MiHUB_PR_Pathway_ActivityDefinition
Parent: ActivityDefinition
Id: mihub-pr-pathway-activity-definition
Title: "Aktivitätsdefinition"
Description: "Definition einer einzelnen Aktivität des Patientenpfads als ActivityDefinition."
* insert Publisher
* insert Translation(^title, en, "Activity definition")
* insert Translation(^description, en, "Definition of a single activity of the patient pathway as an ActivityDefinition.")
* ^status = #draft
* ^experimental = true
* insert ShareableMinimum
* kind 1..1 MS
* code MS

Profile: MiHUB_PR_Pathway_CarePlan
Parent: CarePlan
Id: mihub-pr-pathway-care-plan
Title: "Pfadinstanz"
Description: "Patientenpfad einer Person als CarePlan. Die Schritte stehen als eigene Ressourcen, in der Regel als Task, unter activity.reference."
* insert Publisher
* insert Translation(^title, en, "Pathway instance")
* insert Translation(^description, en, [["Patient pathway of a person as a CarePlan. The steps are resources of their own, usually Tasks, under activity.reference."]])
* ^status = #draft
* ^experimental = true
* instantiatesCanonical MS
* category 1..* MS
* title 1..1 MS
* subject MS
* subject only Reference(Patient)
* period MS
* activity MS
* activity.reference MS
* activity.detail.kind 1..1
* activity.detail.code 1..1
* activity.detail.description 1..1

Profile: MiHUB_PR_Pathway_Task
Parent: Task
Id: mihub-pr-pathway-task
Title: "Pfadaufgabe"
Description: "Aufgabe innerhalb des Patientenpfads einer Person als Task."
* insert Publisher
* insert Translation(^title, en, "Pathway task")
* insert Translation(^description, en, "Task within the patient pathway of a person as a Task resource.")
* ^status = #draft
* ^experimental = true
* instantiatesCanonical MS
* basedOn MS
* code MS
* for MS
* for only Reference(Patient)
* executionPeriod MS
* owner MS
