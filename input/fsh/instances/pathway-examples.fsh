// Synthetic examples of the module pathway. They show the structure only and
// make no clinical statement. Never use real patient data.
Instance: mihub-ad-pathway-example-consultation
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #example
Title: "Beispiel: Informationsgespräch"
Description: "Synthetisches Beispiel einer Aktivitätsdefinition."
* insert PublisherInstance
* insert DefinitionVersion
* insert Translation(title, en, "Example: information consultation")
* insert Translation(description, en, "Synthetic example of an activity definition.")
* url = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-pathway-example-consultation"
* name = "MiHUB_AD_Pathway_ExampleConsultation"
* title = "Beispiel: Informationsgespräch"
* status = #draft
* experimental = true
* description = "Synthetisches Beispiel einer Aktivitätsdefinition."
* kind = #Task
* code.text = "Informationsgespräch"

Instance: mihub-ad-pathway-example-examination
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #example
Title: "Beispiel: Untersuchung"
Description: "Synthetisches Beispiel einer Aktivitätsdefinition."
* insert PublisherInstance
* insert DefinitionVersion
* insert Translation(title, en, "Example: examination")
* insert Translation(description, en, "Synthetic example of an activity definition.")
* url = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-pathway-example-examination"
* name = "MiHUB_AD_Pathway_ExampleExamination"
* title = "Beispiel: Untersuchung"
* status = #draft
* experimental = true
* description = "Synthetisches Beispiel einer Aktivitätsdefinition."
* kind = #Task
* code.text = "Untersuchung"

Instance: mihub-pd-pathway-example
InstanceOf: MiHUB_PR_Pathway_PlanDefinition
Usage: #example
Title: "Beispiel: Pfad mit zwei Schritten"
Description: "Synthetisches Beispiel einer Pfaddefinition. Die Untersuchung folgt auf das Informationsgespräch."
* insert PublisherInstance
* insert DefinitionVersion
* insert Translation(title, en, "Example: pathway with two steps")
* insert Translation(description, en, "Synthetic example of a pathway definition. The examination follows the information consultation.")
* url = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-pathway-example"
* name = "MiHUB_PD_Pathway_Example"
* title = "Beispiel: Pfad mit zwei Schritten"
* status = #draft
* experimental = true
* description = "Synthetisches Beispiel einer Pfaddefinition. Die Untersuchung folgt auf das Informationsgespräch."
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#clinical-protocol
* action[+].id = "consultation"
* action[=].title = "Informationsgespräch"
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-pathway-example-consultation"
// before-start: this action happens before the start of the related action.
* action[=].relatedAction.actionId = "examination"
* action[=].relatedAction.relationship = #before-start
* action[+].id = "examination"
* action[=].title = "Untersuchung"
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-pathway-example-examination"

Instance: mihub-exa-pathway-care-plan
InstanceOf: MiHUB_PR_Pathway_CarePlan
Usage: #example
Title: "Beispiel: Pfadinstanz"
Description: "Synthetisches Beispiel eines laufenden Pfads mit einer Aufgabe."
* instantiatesCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-pathway-example"
* status = #active
* intent = #plan
* category.text = "Patientenpfad"
* title = "Beispiel: Pfad mit zwei Schritten"
* subject = Reference(mihub-exa-core-example-patient)
* period.start = "2026-11-02"
* activity.reference = Reference(mihub-exa-pathway-task)

Instance: mihub-exa-pathway-task
InstanceOf: MiHUB_PR_Pathway_Task
Usage: #example
Title: "Beispiel: Pfadaufgabe"
Description: "Synthetisches Beispiel einer erledigten Aufgabe des Pfads."
* instantiatesCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-pathway-example-consultation"
* basedOn = Reference(mihub-exa-pathway-care-plan)
* status = #completed
* intent = #order
* code.text = "Informationsgespräch"
* for = Reference(mihub-exa-core-example-patient)
* executionPeriod.start = "2026-11-02"
* executionPeriod.end = "2026-11-02"
