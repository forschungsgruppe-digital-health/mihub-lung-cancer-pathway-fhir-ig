// Module pathway (Pfadrahmen). Draft. Lean profiles for the definition and the
// execution of the pathway. Provisional decision of the maintainer of
// 2026-12-25: no dependency on hl7.fhir.uv.cpg or hl7.fhir.uv.crmi. The profiles
// take over the required elements of the computable profiles of CPG 2.0.0 and of
// the shareable profiles of CRMI 2.0.0. input/fsh/mappings/pathway.fsh holds the
// mapping, docs/analysis/A1 and A3 the reasons.

// Minimum of the CRMI shareable profiles, and the R4 elements that record the
// approval of an artifact.
RuleSet: ShareableMinimum
* url 1..1 MS
* version 1..1 MS
* title 1..1 MS
* experimental 1..1 MS
* description 1..1 MS
* approvalDate MS
* lastReviewDate MS
* effectivePeriod MS

// A pathway, its sequence and its activities are three kinds of artifacts, as in
// CPG-on-FHIR. docs/adr/0002 holds the reasons.
Profile: MiHUB_PR_Pathway_PathwayDefinition
Parent: PlanDefinition
Id: mihub-pr-pathway-pathway-definition
Title: "Pfaddefinition"
Description: "Ein Patientenpfad als Liste seiner Teilpfade. Sie enthält keine Reihenfolge und keine Daten. Beides steht in der Ablaufdefinition."
* insert Publisher
* insert Translation(^title, en, "Pathway definition")
* insert Translation(^description, en, [["A patient pathway as the list of its sub-pathways. It holds neither an order nor data. Both are in the workflow definition."]])
* ^status = #draft
* ^experimental = true
* insert ShareableMinimum
* type 1..1 MS
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#clinical-protocol
* relatedArtifact MS
* action 1..* MS
* action.id 1..1
* action.title 1..1 MS
* action.description MS
* action.relatedAction 0..0
* action.input 0..0
* action.output 0..0
* action.definition[x] MS

Profile: MiHUB_PR_Pathway_WorkflowDefinition
Parent: PlanDefinition
Id: mihub-pr-pathway-workflow-definition
Title: "Ablaufdefinition"
Description: "Ablauf eines Patientenpfads oder Teilpfads. Jeder Schritt nennt seine Aufgabe im BPMN-Modell. Die Reihenfolge steht nur in relatedAction mit der Beziehung before-start. Eingaben und Ausgaben verweisen auf Datenelemente der logischen Modelle. Bedingungen stehen als Text in der Beschreibung des Schritts."
* insert Publisher
* insert Translation(^title, en, "Workflow definition")
* insert Translation(^description, en, [["Sequence of a patient pathway or sub-pathway. Every step names its task in the BPMN model. Only relatedAction with the relationship before-start states the order. Inputs and outputs point to data elements of the logical models. Conditions are text in the description of the step."]])
* ^status = #draft
* ^experimental = true
* insert ShareableMinimum
* type 1..1 MS
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#workflow-definition
* relatedArtifact 1..* MS
* action 1..* MS
// The id addresses the action from relatedAction. The subset with before-start
// as the only relationship follows ADR 0008 of workflow-on-fhir.
* action.id 1..1
* action.title 1..1 MS
* action.description MS
// Where the step comes from: the task of the BPMN model and, where known, the
// legal basis or the guideline.
* action.documentation 1..* MS
* action.documentation ^slicing.discriminator.type = #value
* action.documentation ^slicing.discriminator.path = "type"
* action.documentation ^slicing.rules = #open
* action.documentation contains
    model 1..* MS and
    source 0..* MS
* action.documentation[model] ^short = "Aufgabe im BPMN-Modell"
* insert Translation(action.documentation[model] ^short, en, "Task in the BPMN model")
* action.documentation[model].type = #derived-from
* action.documentation[model].label 1..1 MS
* action.documentation[model].label ^short = "Kennung der Aufgabe im BPMN-Modell"
* insert Translation(action.documentation[model].label ^short, en, "Id of the task in the BPMN model")
* action.documentation[model].url 1..1 MS
* action.documentation[model].url ^short = "Adresse des BPMN-Modells mit Version"
* insert Translation(action.documentation[model].url ^short, en, "Address of the BPMN model with its version")
* action.documentation[source] ^short = "Rechtsgrundlage oder Leitlinie"
* insert Translation(action.documentation[source] ^short, en, "Regulation or guideline")
* action.documentation[source].type = #citation
* action.documentation[source].display MS
* action.documentation[source].display ^short = "Kennzeichnung einer Quelle, die das BPMN-Modell nicht nennt"
* insert Translation(action.documentation[source].display ^short, en, "Mark of a source that the BPMN model does not name")
* action.documentation[source].citation 1..1 MS
* action.documentation[source].citation ^short = "Quelle mit Fassung und Stelle"
* insert Translation(action.documentation[source].citation ^short, en, "Source with version and place")
* action.documentation[source].url MS
* action.documentation[source].url ^short = "Adresse der Quelle"
* insert Translation(action.documentation[source].url ^short, en, "Address of the source")
* action.participant MS
* action.participant.role 1..1 MS
* action.participant.role.text 1..1 MS
* action.timing[x] MS
* action.relatedAction MS
* action.relatedAction.relationship = #before-start
* action.relatedAction.offset[x] only Duration
* action.relatedAction.offset[x] MS
* action.definition[x] MS
* action.input MS
* action.input.extension contains MiHUB_EXT_Pathway_DataElement named dataElement 1..1 MS
* action.output MS
* action.output.extension contains MiHUB_EXT_Pathway_DataElement named dataElement 1..1 MS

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
