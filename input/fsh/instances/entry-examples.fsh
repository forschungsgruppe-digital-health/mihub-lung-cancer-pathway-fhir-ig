// Synthetic examples of the entry. Never use real patient data. A person presents
// in a practice because of a cough. A week later the practice refers the person to
// pulmonology.
RuleSet: EntryExample(date)
* status = #final
* subject = Reference(mihub-exa-entry-patient)
* effectiveDateTime = "{date}"
* performer.display = "Ärztliche Praxis (synthetisch)"

RuleSet: LaboratoryExample
* status = #final
* category[observation-category] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* subject = Reference(mihub-exa-entry-patient)
* effectiveDateTime = "2026-11-10T08:15:00+01:00"
* performer.display = "Labor (synthetisch)"

Instance: mihub-exa-entry-route
InstanceOf: MiHUB_PR_Entry_Route
Usage: #example
Title: "Zugangsweg: Symptome, Vorstellung in der Praxis"
Description: "Synthetisches Beispiel für den Weg, auf dem der Verdacht entstanden ist."
* insert EntryExample(2026-11-09)
* valueCodeableConcept = MiHUB_CS_Entry_Route#symptoms-via-practice "Symptome, Vorstellung in der Praxis"

Instance: mihub-exa-entry-symptom-cough
InstanceOf: MiHUB_PR_Entry_PresentingSymptom
Usage: #example
Title: "Symptom: Husten"
Description: "Synthetisches Beispiel für ein Symptom mit dem Beginn der Beschwerden als Text."
* insert EntryExample(2026-11-09)
* valueCodeableConcept.text = "Husten"
* note.text = "Beginn vor etwa sechs Wochen."

Instance: mihub-exa-entry-clinical-evaluation
InstanceOf: MiHUB_PR_Entry_ClinicalEvaluation
Usage: #example
Title: "Klinische Erstevaluation: unauffällig"
Description: "Synthetisches Beispiel für eine Untersuchung ohne auffälligen Befund."
* insert EntryExample(2026-11-09)
* valueCodeableConcept.text = "Körperliche Untersuchung unauffällig"

Instance: mihub-exa-entry-ecog-1
InstanceOf: MiHUB_PR_Entry_EcogStatus
Usage: #example
Title: "ECOG-Status: Grad 1"
Description: "Synthetisches Beispiel für den Allgemeinzustand bei der Erstvorstellung."
* insert EntryExample(2026-11-09)
* valueInteger = 1

Instance: mihub-exa-entry-family-history-unknown
InstanceOf: MiHUB_PR_Entry_FamilyHistory
Usage: #example
Title: "Familienanamnese: unbekannt"
Description: "Synthetisches Beispiel für eine Aussage zur ganzen Familie bei der Erstvorstellung. Eine Woche später liegt eine Angabe zum Vater vor."
* insert EntryExample(2026-11-09)
* valueCodeableConcept = MiHUB_CS_Entry_FamilyHistory#unknown "Familienanamnese unbekannt"

Instance: mihub-exa-entry-family-member-father
InstanceOf: MiHUB_PR_Entry_FamilyMemberCancer
Usage: #example
Title: "Krebserkrankung in der Familie: Vater mit Lungenkarzinom"
Description: "Synthetisches Beispiel für die Erkrankung einer verwandten Person ohne Namen und Geburtsdatum."
* status = #completed
* patient = Reference(mihub-exa-entry-patient)
* date = "2026-11-16"
* relationship = http://terminology.hl7.org/CodeSystem/v3-RoleCode#FTH "father"
* deceasedBoolean = true
* condition.code.text = "Lungenkarzinom"

Instance: mihub-exa-entry-occupational-history
InstanceOf: MiHUB_PR_Entry_OccupationalHistory
Usage: #example
Title: "Arbeitsanamnese: zwei Abschnitte"
Description: "Synthetisches Beispiel für zwei Abschnitte des Berufslebens als Text."
* insert EntryExample(2026-11-09)
* valueString = "1982 bis 1990: Isolierarbeiten auf Baustellen, Umgang mit asbesthaltigen Dämmstoffen. Seit 1990: Tätigkeit im Büro, kein Umgang mit Arbeitsstoffen."

Instance: mihub-exa-entry-carcinogen-asbestos
InstanceOf: MiHUB_PR_Entry_CarcinogenExposure
Usage: #example
Title: "Berufliche Belastung: Asbest"
Description: "Synthetisches Beispiel für einen Arbeitsstoff mit Zeitraum und Nummer der Berufskrankheit."
* status = #final
* subject = Reference(mihub-exa-entry-patient)
* effectivePeriod.start = "1982"
* effectivePeriod.end = "1990"
* performer.display = "Ärztliche Praxis (synthetisch)"
* valueCodeableConcept.text = "Asbest"
* note.text = "Nummer der Berufskrankheit: 4104."

Instance: mihub-exa-entry-laboratory-report
InstanceOf: MiHUB_PR_Entry_LaboratoryReport
Usage: #example
Title: "Basislabor: Blutbild und LDH"
Description: "Synthetisches Beispiel für einen Laborbefund mit dem Blutbild als Laborgruppe und der LDH als einzelnem Wert."
* identifier[befund].type = $v2-0203#FILL
* identifier[befund].system = "urn:ietf:rfc:3986"
* identifier[befund].value = "urn:uuid:5c1e0f0a-7a0e-4b57-9d1c-3a2f6f1d8b42"
* status = #final
* category[lab-category] = http://terminology.hl7.org/CodeSystem/v2-0074#LAB
* subject = Reference(mihub-exa-entry-patient)
* effectiveDateTime = "2026-11-10T08:15:00+01:00"
* issued = "2026-11-10T16:30:00+01:00"
* performer.display = "Labor (synthetisch)"
* result[+] = Reference(mihub-exa-entry-laboratory-blood-count)
* result[+] = Reference(mihub-exa-entry-laboratory-ldh)

Instance: mihub-exa-entry-laboratory-blood-count
InstanceOf: https://gematik.de/fhir/isik/StructureDefinition/ISiKLaboruntersuchung
Usage: #example
Title: "Laborgruppe: Blutbild"
Description: "Synthetisches Beispiel für eine Laborgruppe nach ISiK 6.0.0. Von den Einzelwerten ist nur der Hämoglobinwert als Beispiel angelegt."
* insert LaboratoryExample
* code.coding[loinc] = $loinc#57021-8
* code.text = "Blutbild mit Differenzialblutbild"
* hasMember = Reference(mihub-exa-entry-laboratory-haemoglobin)

Instance: mihub-exa-entry-laboratory-haemoglobin
InstanceOf: https://gematik.de/fhir/isik/StructureDefinition/ISiKLaboruntersuchung
Usage: #example
Title: "Einzelwert: Hämoglobin"
Description: "Synthetisches Beispiel für einen Einzelwert des Blutbilds nach ISiK 6.0.0."
* insert LaboratoryExample
* code.coding[loinc] = $loinc#718-7
* code.text = "Hämoglobin"
* valueQuantity = 13.8 'g/dL' "g/dL"
* referenceRange.low = 12.0 'g/dL' "g/dL"
* referenceRange.high = 16.0 'g/dL' "g/dL"

Instance: mihub-exa-entry-laboratory-ldh
InstanceOf: https://gematik.de/fhir/isik/StructureDefinition/ISiKLaboruntersuchung
Usage: #example
Title: "Einzelwert: LDH"
Description: "Synthetisches Beispiel für eine Untersuchung nach ISiK 6.0.0, die zu keiner Laborgruppe gehört."
* insert LaboratoryExample
* code.coding[loinc] = $loinc#14804-9
* code.text = "LDH"
* valueQuantity = 205 'U/L' "U/L"
* referenceRange.high = 250 'U/L' "U/L"

Instance: mihub-exa-entry-outcome-referral
InstanceOf: MiHUB_PR_Entry_Outcome
Usage: #example
Title: "Ergebnis der Abklärung: Überweisung"
Description: "Synthetisches Beispiel: Die Praxis überweist die Person zur weiteren Abklärung."
* insert EntryExample(2026-11-16)
* valueCodeableConcept = MiHUB_CS_Entry_Outcome#referral-to-pulmonology-or-centre "Überweisung an Pneumologie oder Zentrum"
* derivedFrom = Reference(mihub-exa-entry-ecog-1)
