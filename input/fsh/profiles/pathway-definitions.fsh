// Module pathway (Pfadrahmen). PREVIEW of formal conformance to CPG-on-FHIR
// 2.0.0, requested by the maintainer on 2026-12-25. The branch main holds lean
// profiles without this dependency. This file shows what changes when every
// profile derives from its counterpart in CPG. Nothing here is decided.

// Minimum of the CRMI shareable profiles, and the R4 elements that record the
// approval of an artifact. Not required by CPG, kept from main.
RuleSet: ShareableMinimum
* url 1..1 MS
* version 1..1 MS
* title 1..1 MS
* experimental 1..1 MS
* description 1..1 MS
* approvalDate MS
* lastReviewDate MS
* effectivePeriod MS

RuleSet: PreviewProfile
* insert Publisher
* ^status = #draft
* ^experimental = true

Profile: MiHUB_PR_Pathway_PathwayDefinition
Parent: http://hl7.org/fhir/uv/cpg/StructureDefinition/cpg-pathwaydefinition
Id: mihub-pr-pathway-pathway-definition
Title: "Pfaddefinition (CPG)"
Description: "Ein Patientenpfad als Liste seiner Teilpfade. CPG erlaubt hier keine Reihenfolge und keine Auswahl. Der Ablauf steht in der Ablaufdefinition."
* insert PreviewProfile
* insert Translation(^title, en, [["Pathway definition (CPG)"]])
* insert Translation(^description, en, [["A patient pathway as the list of its sub-pathways. CPG allows neither an order nor a selection here. The workflow definition holds the sequence."]])
* insert ShareableMinimum
* action.id 1..1

Profile: MiHUB_PR_Pathway_WorkflowDefinition
Parent: http://hl7.org/fhir/uv/cpg/StructureDefinition/cpg-workflowdefinition
Id: mihub-pr-pathway-workflow-definition
Title: "Ablaufdefinition (CPG)"
Description: "Ablauf eines Patientenpfads oder Teilpfads. Die Reihenfolge der Schritte steht nur in relatedAction mit der Beziehung before-start. Eingaben und Ausgaben verweisen auf Datenelemente der logischen Modelle."
* insert PreviewProfile
* insert Translation(^title, en, [["Workflow definition (CPG)"]])
* insert Translation(^description, en, [["Sequence of a patient pathway or sub-pathway. Only relatedAction with the relationship before-start states the order of the steps. Inputs and outputs point to data elements of the logical models."]])
* insert ShareableMinimum
// The id addresses the action from relatedAction. The subset with before-start
// as the only relationship follows ADR 0008 of workflow-on-fhir.
* action.id 1..1
* action.condition MS
* action.relatedAction MS
* action.relatedAction.relationship = #before-start
* action.definition[x] MS
// Inputs and outputs are data elements of the logical models and nothing else.
* action.input MS
* action.input.extension contains MiHUB_EXT_Pathway_DataElement named dataElement 1..1 MS
* action.output MS
* action.output.extension contains MiHUB_EXT_Pathway_DataElement named dataElement 1..1 MS

Profile: MiHUB_PR_Pathway_StrategyDefinition
Parent: http://hl7.org/fhir/uv/cpg/StructureDefinition/cpg-strategydefinition
Id: mihub-pr-pathway-strategy-definition
Title: "Strategiedefinition (CPG)"
Description: "Ein Teilpfad als Bündel seiner Empfehlungen. Jeder Schritt verweist auf eine Empfehlungsdefinition, sobald sie vorliegt."
* insert PreviewProfile
* insert Translation(^title, en, [["Strategy definition (CPG)"]])
* insert Translation(^description, en, [["A sub-pathway as a group of its recommendations. Every step points to a recommendation definition as soon as it exists."]])
* insert ShareableMinimum
* action.id 1..1
* action.condition MS
* action.relatedAction MS
* action.relatedAction.relationship = #before-start
* action.selectionBehavior MS

Profile: MiHUB_PR_Pathway_RecommendationDefinition
Parent: http://hl7.org/fhir/uv/cpg/StructureDefinition/cpg-recommendationdefinition
Id: mihub-pr-pathway-recommendation-definition
Title: "Empfehlungsdefinition (CPG)"
Description: "Eine einzelne Empfehlung als Regel aus Auslöser, Bedingung und Aktivität."
* insert PreviewProfile
* insert Translation(^title, en, [["Recommendation definition (CPG)"]])
* insert Translation(^description, en, [["A single recommendation as a rule of trigger, condition and activity."]])
* insert ShareableMinimum
* action.title 1..1 MS
* action.trigger MS
* action.condition MS
* action.definition[x] MS

Profile: MiHUB_PR_Pathway_ActivityDefinition
Parent: http://hl7.org/fhir/uv/cpg/StructureDefinition/cpg-computableactivity
Id: mihub-pr-pathway-activity-definition
Title: "Aktivitätsdefinition (CPG)"
Description: "Definition einer einzelnen Aktivität des Patientenpfads als ActivityDefinition."
* insert PreviewProfile
* insert Translation(^title, en, [["Activity definition (CPG)"]])
* insert Translation(^description, en, "Definition of a single activity of the patient pathway as an ActivityDefinition.")
* insert ShareableMinimum
* code MS

Profile: MiHUB_PR_Pathway_CarePlan
Parent: http://hl7.org/fhir/uv/cpg/StructureDefinition/cpg-careplan
Id: mihub-pr-pathway-care-plan
Title: "Pfadinstanz (CPG)"
Description: "Patientenpfad einer Person als CarePlan. Die Schritte stehen als eigene Ressourcen, in der Regel als Task, unter activity.reference."
* insert PreviewProfile
* insert Translation(^title, en, [["Pathway instance (CPG)"]])
* insert Translation(^description, en, [["Patient pathway of a person as a CarePlan. The steps are resources of their own, usually Tasks, under activity.reference."]])
* instantiatesCanonical MS
* period MS
* activity MS
* activity.reference MS

Profile: MiHUB_PR_Pathway_Task
Parent: http://hl7.org/fhir/uv/cpg/StructureDefinition/cpg-task
Id: mihub-pr-pathway-task
Title: "Pfadaufgabe (CPG)"
Description: "Aufgabe innerhalb des Patientenpfads einer Person als Task."
* insert PreviewProfile
* insert Translation(^title, en, [["Pathway task (CPG)"]])
* insert Translation(^description, en, "Task within the patient pathway of a person as a Task resource.")
* instantiatesCanonical MS
* basedOn MS
* executionPeriod MS
* owner MS
