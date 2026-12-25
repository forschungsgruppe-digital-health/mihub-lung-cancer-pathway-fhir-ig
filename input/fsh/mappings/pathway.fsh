// Mappings of the profiles of the module pathway to CRMI and to the European
// models. Provisional, see docs/analysis/A2 and A3. The profiles of this preview
// derive from CPG, so the mapping to CPG of the branch main is not needed.
Mapping: PlanDefinitionToCRMI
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

