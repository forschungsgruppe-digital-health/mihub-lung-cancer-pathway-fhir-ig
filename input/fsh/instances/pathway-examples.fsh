// Synthetic examples of the module pathway: a running pathway of a person that
// follows the workflow of the screening. They show the structure only and make
// no clinical statement. Never use real patient data.
Instance: mihub-exa-pathway-care-plan
InstanceOf: MiHUB_PR_Pathway_CarePlan
Usage: #example
Title: "Beispiel: Pfadinstanz"
Description: "Synthetisches Beispiel eines laufenden Pfads der Früherkennung mit einer Aufgabe."
* instantiatesCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-screening-workflow"
* status = #active
* intent = #plan
* category.text = "Patientenpfad"
* title = "Beispiel: Früherkennung"
* subject = Reference(mihub-exa-core-example-patient)
* period.start = "2026-11-02"
* activity.reference = Reference(mihub-exa-pathway-task)

Instance: mihub-exa-pathway-task
InstanceOf: MiHUB_PR_Pathway_Task
Usage: #example
Title: "Beispiel: Pfadaufgabe"
Description: "Synthetisches Beispiel einer erledigten Aufgabe, hier das Aufklärungsgespräch."
* instantiatesCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-counselling"
* basedOn = Reference(mihub-exa-pathway-care-plan)
* status = #completed
* intent = #order
* code.text = "Aufklärungsgespräch (§2 Abs.1 Nr.4)"
* for = Reference(mihub-exa-core-example-patient)
* executionPeriod.start = "2026-11-02"
* executionPeriod.end = "2026-11-02"
