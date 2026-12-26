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

Invariant: mihub-workflow-1
Description: "Eine Aktion hat genau dann Zweige, wenn sie deren Auswahl nennt. Es sind mindestens zwei."
* insert Translation(human, en, [["An action has branches exactly when it states their selection. There are at least two."]])
* severity = #error
* expression = "selectionBehavior.exists() = action.exists() and action.count() != 1"

// The steps are the actions of the first level. A gateway of the BPMN model is an
// action of the first level too, and its ways out are the only nested actions.
// docs/adr/0005 holds the reasons.
Profile: MiHUB_PR_Pathway_WorkflowDefinition
Parent: PlanDefinition
Id: mihub-pr-pathway-workflow-definition
Title: "Ablaufdefinition"
Description: "Ablauf eines Patientenpfads oder Teilpfads aus Schritten und Verzweigungen. Jeder Schritt nennt seine Aufgabe im BPMN-Modell, jede Verzweigung ihr Gateway. Die Reihenfolge steht nur in relatedAction. In selectionBehavior sagt eine Verzweigung, ob ihre Zweige gleichzeitig oder alternativ laufen. Eingaben und Ausgaben verweisen auf Datenelemente der logischen Modelle. Bedingungen stehen als Text."
* insert Publisher
* insert Translation(^title, en, "Workflow definition")
* insert Translation(^description, en, [["Sequence of a patient pathway or sub-pathway made of steps and branchings. Every step names its task in the BPMN model, every branching its gateway. Only relatedAction states the order. The selectionBehavior of a branching tells whether its branches run at the same time or are alternatives. Inputs and outputs point to data elements of the logical models. Conditions are text."]])
* ^status = #draft
* ^experimental = true
* insert ShareableMinimum
* type 1..1 MS
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#workflow-definition
* relatedArtifact 1..* MS
* action 1..* MS
* action obeys mihub-workflow-1
* action ^short = "Schritt oder Verzweigung"
* insert Translation(action ^short, en, "Step or branching")
* action ^definition = "Ein Schritt steht für eine Aufgabe des BPMN-Modells, eine Verzweigung für ein Gateway mit mehreren Ausgängen. Nur eine Verzweigung hat selectionBehavior und Zweige."
* insert Translation(action ^definition, en, [["A step stands for a task of the BPMN model, a branching for a gateway with several ways out. Only a branching has selectionBehavior and branches."]])
// The id addresses the action from relatedAction.
* action.id 1..1
* action.title 1..1 MS
* action.description MS
// Where the action comes from: the task or the gateway of the BPMN model and,
// where known, the legal basis or the guideline.
* action.documentation 1..* MS
* action.documentation ^slicing.discriminator.type = #value
* action.documentation ^slicing.discriminator.path = "type"
* action.documentation ^slicing.rules = #open
* action.documentation contains
    model 1..* MS and
    source 0..* MS
* action.documentation[model] ^short = "Aufgabe oder Gateway im BPMN-Modell"
* insert Translation(action.documentation[model] ^short, en, "Task or gateway in the BPMN model")
* action.documentation[model].type = #derived-from
* action.documentation[model].label 1..1 MS
* action.documentation[model].label ^short = "Kennung der Aufgabe oder des Gateways im BPMN-Modell"
* insert Translation(action.documentation[model].label ^short, en, "Id of the task or gateway in the BPMN model")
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
* action.trigger MS
* action.trigger ^short = "Startereignis im BPMN-Modell"
* insert Translation(action.trigger ^short, en, "Start event in the BPMN model")
* action.trigger.type = #named-event
* action.trigger.name 1..1 MS
* action.trigger.name ^short = "Kennung des Ereignisses im BPMN-Modell"
* insert Translation(action.trigger.name ^short, en, "Id of the event in the BPMN model")
* action.relatedAction MS
* action.relatedAction ^short = "Was auf die Aktion folgt"
* insert Translation(action.relatedAction ^short, en, "What follows the action")
* action.relatedAction ^comment = "Nennt eine Aktion mehrere folgende, beginnen alle. Folgt eine Aktion auf mehrere, wartet sie auf alle, die im Verlauf erreicht werden. Ein nicht gewählter Zweig hält nichts auf."
* insert Translation(action.relatedAction ^comment, en, [["If an action names several that follow, all of them begin. If an action follows several others, it waits for all that the sequence reaches. A branch that is not taken holds nothing up."]])
* action.relatedAction.relationship from MiHUB_VS_Pathway_StepRelationship (required)
* action.relatedAction.relationship ^comment = "before-start bringt den Ablauf zur genannten Aktion. before-end steht für eine Nachricht an einen Schritt, der auf anderem Weg beginnt: Sie muss vor seinem Ende eintreffen."
* insert Translation(action.relatedAction.relationship ^comment, en, [["before-start takes the sequence to the named action. before-end stands for a message to a step that begins in another way: it has to arrive before that step ends."]])
* action.relatedAction.offset[x] only Duration
* action.relatedAction.offset[x] MS
* action.definition[x] MS
* action.selectionBehavior MS
* action.selectionBehavior from MiHUB_VS_Pathway_BranchSelection (required)
* action.selectionBehavior ^short = "Auswahl der Zweige"
* insert Translation(action.selectionBehavior ^short, en, "Selection of the branches")
* action.selectionBehavior ^comment = "exactly-one steht für ein exklusives oder ereignisbasiertes Gateway, all für ein paralleles, one-or-more für ein inklusives."
* insert Translation(action.selectionBehavior ^comment, en, [["exactly-one stands for an exclusive or event-based gateway, all for a parallel one, one-or-more for an inclusive one."]])
* action.input MS
* action.input.extension contains MiHUB_EXT_Pathway_DataElement named dataElement 1..1 MS
* action.output MS
* action.output.extension contains MiHUB_EXT_Pathway_DataElement named dataElement 1..1 MS
// A branch is no step. It only leads on, ends or goes back.
* action.action MS
* action.action ^short = "Zweig einer Verzweigung"
* insert Translation(action.action ^short, en, "Branch of a branching")
* action.action.id 1..1
* action.action.title MS
* action.action.title ^short = "Beschriftung im BPMN-Modell"
* insert Translation(action.action.title ^short, en, "Label in the BPMN model")
* action.action.description MS
* action.action.description ^short = "Ende oder Rücksprung"
* insert Translation(action.action.description ^short, en, "End or way back")
* action.action.trigger MS
* action.action.trigger ^short = "Ereignis im BPMN-Modell, das den Zweig wählt"
* insert Translation(action.action.trigger ^short, en, "Event in the BPMN model that chooses the branch")
* action.action.trigger.type = #named-event
* action.action.trigger.name 1..1 MS
* action.action.relatedAction MS
* action.action.relatedAction.relationship from MiHUB_VS_Pathway_StepRelationship (required)
* action.action.relatedAction.offset[x] only Duration
* action.action.relatedAction.offset[x] MS
* action.action.participant 0..0
* action.action.input 0..0
* action.action.output 0..0
* action.action.definition[x] 0..0
* action.action.selectionBehavior 0..0
* action.action.action 0..0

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
