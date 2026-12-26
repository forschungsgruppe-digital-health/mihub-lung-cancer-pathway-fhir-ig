// Mappings of the lean profiles of the module pathway. Provisional, see
// docs/analysis/A1 (CPG), A2 (European specifications) and A3 (CRMI). Paths were
// read from the packages hl7.fhir.uv.cpg 2.0.0, hl7.fhir.uv.crmi 2.0.0 and
// hl7.fhir.eu.hdr 1.0.0 on 2026-12-25. None of them is a dependency. Targets under
// hl7.org use https, see scripts/generate-logical-models.mjs.
Mapping: PathwayDefinitionToCPG
Source: MiHUB_PR_Pathway_PathwayDefinition
Target: "https://hl7.org/fhir/uv/cpg"
Id: cpg
Title: "CPG-on-FHIR 2.0.0"
Description: "Vorläufige Zuordnung. Das Profil leitet nicht von CPG ab."
* -> "cpg-pathwaydefinition"
* type -> "cpg-pathwaydefinition: PlanDefinition.type" "In CPG verpflichtend."
* action -> "cpg-pathwaydefinition: PlanDefinition.action" "In CPG verpflichtend. CPG erlaubt hier ebenfalls keine Reihenfolge, Eingaben und Ausgaben."
* action.title -> "cpg-pathwaydefinition: PlanDefinition.action.title" "In CPG verpflichtend."
* action.description -> "cpg-pathwaydefinition: PlanDefinition.action.description" "In CPG verpflichtend, hier optional."

Mapping: WorkflowDefinitionToCPG
Source: MiHUB_PR_Pathway_WorkflowDefinition
Target: "https://hl7.org/fhir/uv/cpg"
Id: cpg
Title: "CPG-on-FHIR 2.0.0"
Description: "Vorläufige Zuordnung. Das Profil leitet nicht von CPG ab."
* -> "cpg-workflowdefinition"
* type -> "cpg-workflowdefinition: PlanDefinition.type" "In CPG verpflichtend."
* action -> "cpg-workflowdefinition: PlanDefinition.action" "In CPG verpflichtend."
* action.title -> "cpg-workflowdefinition: PlanDefinition.action.title" "In CPG verpflichtend."
* action.description -> "cpg-workflowdefinition: PlanDefinition.action.description" "In CPG verpflichtend, hier optional."
* action.trigger -> "cpg-workflowdefinition: PlanDefinition.action.trigger"
* action.relatedAction -> "cpg-workflowdefinition: PlanDefinition.action.relatedAction"
* action.selectionBehavior -> "cpg-strategydefinition: PlanDefinition.action.selectionBehavior" "cpg-workflowdefinition lässt das Element nicht zu. Die Methodikseite von CPG stellt Verzweigungen aus BPMN trotzdem damit dar."
* action.input -> "cpg-workflowdefinition: PlanDefinition.action.input" "Die Extension mit dem Datenelement gehört nicht zu CPG."
* action.output -> "cpg-workflowdefinition: PlanDefinition.action.output" "Die Extension mit dem Datenelement gehört nicht zu CPG."
* action.action -> "cpg-workflowdefinition: PlanDefinition.action.action" "Hier nur die Zweige einer Verzweigung."

Mapping: PathwayDefinitionToCRMI
Source: MiHUB_PR_Pathway_PathwayDefinition
Target: "https://hl7.org/fhir/uv/crmi"
Id: crmi
Title: "CRMI 2.0.0"
Description: "Vorläufige Zuordnung. Das Profil leitet nicht von CRMI ab."
* -> "crmi-shareableplandefinition"
* extension -> "crmi-shareableplandefinition: PlanDefinition.extension:versionAlgorithm"
* url -> "crmi-shareableplandefinition: PlanDefinition.url"
* version -> "crmi-shareableplandefinition: PlanDefinition.version"
* title -> "crmi-shareableplandefinition: PlanDefinition.title"
* description -> "crmi-shareableplandefinition: PlanDefinition.description"
* approvalDate -> "crmi-publishableplandefinition: PlanDefinition.approvalDate"
* lastReviewDate -> "crmi-publishableplandefinition: PlanDefinition.lastReviewDate"
* effectivePeriod -> "crmi-publishableplandefinition: PlanDefinition.effectivePeriod"

Mapping: WorkflowDefinitionToCRMI
Source: MiHUB_PR_Pathway_WorkflowDefinition
Target: "https://hl7.org/fhir/uv/crmi"
Id: crmi
Title: "CRMI 2.0.0"
Description: "Vorläufige Zuordnung. Das Profil leitet nicht von CRMI ab."
* -> "crmi-shareableplandefinition"
* extension -> "crmi-shareableplandefinition: PlanDefinition.extension:versionAlgorithm"
* url -> "crmi-shareableplandefinition: PlanDefinition.url"
* version -> "crmi-shareableplandefinition: PlanDefinition.version"
* title -> "crmi-shareableplandefinition: PlanDefinition.title"
* description -> "crmi-shareableplandefinition: PlanDefinition.description"
* approvalDate -> "crmi-publishableplandefinition: PlanDefinition.approvalDate"
* lastReviewDate -> "crmi-publishableplandefinition: PlanDefinition.lastReviewDate"
* effectivePeriod -> "crmi-publishableplandefinition: PlanDefinition.effectivePeriod"

Mapping: ActivityDefinitionToCPG
Source: MiHUB_PR_Pathway_ActivityDefinition
Target: "https://hl7.org/fhir/uv/cpg"
Id: cpg
Title: "CPG-on-FHIR 2.0.0"
Description: "Vorläufige Zuordnung. Das Profil leitet nicht von CPG ab."
* -> "cpg-computableactivity"
* kind -> "cpg-computableactivity: ActivityDefinition.kind" "In CPG verpflichtend."
* code -> "cpg-computableactivity: ActivityDefinition.code"

Mapping: ActivityDefinitionToCRMI
Source: MiHUB_PR_Pathway_ActivityDefinition
Target: "https://hl7.org/fhir/uv/crmi"
Id: crmi
Title: "CRMI 2.0.0"
Description: "Vorläufige Zuordnung. Das Profil leitet nicht von CRMI ab."
* -> "crmi-shareableactivitydefinition"
* extension -> "crmi-shareableactivitydefinition: ActivityDefinition.extension:versionAlgorithm"
* url -> "crmi-shareableactivitydefinition: ActivityDefinition.url"
* version -> "crmi-shareableactivitydefinition: ActivityDefinition.version"
* title -> "crmi-shareableactivitydefinition: ActivityDefinition.title"
* experimental -> "crmi-shareableactivitydefinition: ActivityDefinition.experimental"
* description -> "crmi-shareableactivitydefinition: ActivityDefinition.description"
* approvalDate -> "crmi-publishableactivitydefinition: ActivityDefinition.approvalDate"
* lastReviewDate -> "crmi-publishableactivitydefinition: ActivityDefinition.lastReviewDate"
* effectivePeriod -> "crmi-publishableactivitydefinition: ActivityDefinition.effectivePeriod"

Mapping: CarePlanToCPG
Source: MiHUB_PR_Pathway_CarePlan
Target: "https://hl7.org/fhir/uv/cpg"
Id: cpg
Title: "CPG-on-FHIR 2.0.0"
Description: "Vorläufige Zuordnung. Das Profil leitet nicht von CPG ab."
* -> "cpg-careplan"
* category -> "cpg-careplan: CarePlan.category" "In CPG verpflichtend."
* title -> "cpg-careplan: CarePlan.title" "In CPG verpflichtend."
* subject -> "cpg-careplan: CarePlan.subject" "CPG verweist auf cpg-patient."
* activity.detail.kind -> "cpg-careplan: CarePlan.activity.detail.kind" "In CPG verpflichtend."
* activity.detail.code -> "cpg-careplan: CarePlan.activity.detail.code" "In CPG verpflichtend."
* activity.detail.description -> "cpg-careplan: CarePlan.activity.detail.description" "In CPG verpflichtend."

Mapping: CarePlanToEuHdr
Source: MiHUB_PR_Pathway_CarePlan
Target: "http://hl7.eu/fhir/hdr"
Id: eu-hdr
Title: "HL7 Europe Hospital Discharge Report 1.0.0"
Description: "Vorläufige Zuordnung. Das europäische Profil schränkt nur die Ziele der Verweise ein."
* -> "carePlan-eu-hdr"
* subject -> "carePlan-eu-hdr: CarePlan.subject" "Verweist auf patient-eu-core."

Mapping: CarePlanToEHDS
Source: MiHUB_PR_Pathway_CarePlan
Target: "http://www.xt-ehr.eu/fhir/models"
Id: ehds
Title: "Logische Modelle des EHDS (Xt-EHR) 1.0.0"
Description: "Vorläufige Zuordnung, nicht fachlich geprüft."
* -> "EHDSCarePlan"
* title -> "EHDSCarePlan.title"
* subject -> "EHDSCarePlan.header.subject"
* period -> "EHDSCarePlan.period"
* activity -> "EHDSCarePlan.activity[x]"

Mapping: TaskToCPG
Source: MiHUB_PR_Pathway_Task
Target: "https://hl7.org/fhir/uv/cpg"
Id: cpg
Title: "CPG-on-FHIR 2.0.0"
Description: "Vorläufige Zuordnung. Das Profil leitet nicht von CPG ab."
* -> "cpg-task"
* code -> "cpg-task: Task.code" "CPG bindet den Code erweiterbar an cpg-activity-type-vs."
* for -> "cpg-task: Task.for" "CPG verweist auf cpg-patient."
