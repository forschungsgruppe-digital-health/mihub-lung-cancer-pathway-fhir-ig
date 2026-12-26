// Module entry: data of the first presentation, the basic laboratory tests and the
// outcome of the outpatient work-up. Draft. Definitions, cardinalities and target
// resources follow the catalogue of data elements, see docs/source-versions.md.
// Three elements have no profile yet: chestXRayInitialEntry, ctThoraxInitialEntry
// and initialChestImagingFinding wait for the imaging module 2027.0.0 of the MII.
// The catalogue codes symptoms, findings and agents at work with SNOMED CT. These
// values are text here until each code is checked against the current release of the
// Global Patient Set. That is why their elements have no binding.
// ISiKLebensZustand is not the parent of the profiles on occupation. It is made for
// states such as pregnancy or smoking and demands a time, which is often unknown for
// an exposure at work.

Profile: MiHUB_PR_Entry_Route
Parent: Observation
Id: mihub-pr-entry-route
Title: "Zugangsweg in den Lungenkrebs-Pfad"
Description: "Weg, auf dem der Verdacht auf ein Lungenkarzinom entstanden ist. Es zählt das Ereignis, das den Verdacht zuerst ausgelöst hat. Je Abklärung gibt es einen Eintrag."
* insert DraftArtifact([["Route into the lung cancer pathway"]], [["Way in which the suspicion of lung cancer arose. The event that raised the suspicion first counts. There is one entry per work-up."]])
* insert RecordedObservation
* code = MiHUB_CS_Entry_DataElement#pathwayEntryRoute
* value[x] only CodeableConcept
* valueCodeableConcept from MiHUB_VS_Entry_Route (extensible)

Profile: MiHUB_PR_Entry_PresentingSymptom
Parent: Observation
Id: mihub-pr-entry-presenting-symptom
Title: "Symptom bei der Erstvorstellung"
Description: "Symptom oder klinisches Zeichen bei der ersten Vorstellung mit Verdacht auf Lungenkarzinom. Je Symptom gibt es einen Eintrag. Ohne Beschwerden ist „keine Symptome“ der einzige Eintrag."
* insert DraftArtifact([["Symptom at the first presentation"]], [["Symptom or clinical sign at the first presentation with a suspicion of lung cancer. There is one entry per symptom. Without symptoms, “no symptoms” is the only entry."]])
* insert LoincLicense
* insert RecordedObservation
* code = $loinc#75325-1
* effective[x] ^short = "Datum der Erstvorstellung"
* insert Translation(effective[x] ^short, en, "Date of the first presentation")
* value[x] only CodeableConcept
* note MS
* note ^short = "Beginn der Beschwerden, soweit bekannt"
* insert Translation(note ^short, en, [["Onset of the symptoms, if known"]])

Profile: MiHUB_PR_Entry_ClinicalEvaluation
Parent: Observation
Id: mihub-pr-entry-clinical-evaluation
Title: "Klinische Erstevaluation"
Description: "Befund der körperlichen Untersuchung bei der ersten Vorstellung mit Verdacht auf Lungenkarzinom. Je auffälligem Befund gibt es einen Eintrag, ohne Auffälligkeit einen Eintrag „unauffällig“. Die Angaben der Anamnese haben eigene Profile."
* insert DraftArtifact([["Initial clinical evaluation"]], [["Finding of the physical examination at the first presentation with a suspicion of lung cancer. There is one entry per abnormal finding and one entry “no abnormality” if there is none. The items of the medical history have profiles of their own."]])
* insert RecordedObservation
* code = MiHUB_CS_Entry_DataElement#initialClinicalEvaluation
* effective[x] ^short = "Datum der Untersuchung, zugleich Datum der Erstvorstellung"
* insert Translation(effective[x] ^short, en, [["Date of the examination, at the same time date of the first presentation"]])
* value[x] only CodeableConcept

// The catalogue names LOINC 89262-0 as code and an integer as value. LOINC 2.83
// calls 89262-0 ordinal and has 89247-1 for the number, as mCODE uses it. The
// profile follows the catalogue, the question is open.
Profile: MiHUB_PR_Entry_EcogStatus
Parent: Observation
Id: mihub-pr-entry-ecog-status
Title: "ECOG-Status bei der Erstvorstellung"
Description: "Allgemeinzustand nach ECOG als Grad 0 bis 4 bei der ersten Vorstellung mit Verdacht auf Lungenkarzinom."
* insert DraftArtifact([["ECOG status at the first presentation"]], [["General condition according to ECOG as grade 0 to 4 at the first presentation with a suspicion of lung cancer."]])
* insert LoincLicense
* insert RecordedObservation
* code = $loinc#89262-0
* value[x] only integer
* valueInteger ^minValueInteger = 0
* valueInteger ^maxValueInteger = 4

// One resource per relative, so the number of affected relatives follows from the
// entries. The catalogue forbids names and whatever else identifies the relative.
// Text in note can still do that, so the page of the module points it out.
Profile: MiHUB_PR_Entry_FamilyMemberCancer
Parent: FamilyMemberHistory
Id: mihub-pr-entry-family-member-cancer
Title: "Krebserkrankung in der Familie"
Description: "Krebserkrankung einer verwandten Person mit Verwandtschaftsgrad und Tumorart nach Angabe der Patient:in. Je betroffener Person gibt es einen Eintrag. Name, Geburts- und Sterbedatum gehören nicht hinein."
* insert DraftArtifact([["Cancer in the family"]], [["Cancer of a relative with relationship and type of tumour as stated by the patient. There is one entry per affected relative. Name, date of birth and date of death do not belong here."]])
* status MS
* patient MS
* date 1..1 MS
* date ^short = "Datum der Angabe"
* insert Translation(date ^short, en, "Date of the statement")
* name 0..0
* relationship MS
* relationship from http://terminology.hl7.org/ValueSet/v3-FamilyMember (preferred)
* born[x] 0..0
* deceased[x] only boolean or Age or Range
* condition 1..* MS
* condition.code MS
* condition.code ^short = "Tumorart"
* insert Translation(condition.code ^short, en, "Type of tumour")

// FamilyMemberHistory needs a relationship, so a statement on the whole family is an
// Observation, as the catalogue proposes it.
Profile: MiHUB_PR_Entry_FamilyHistory
Parent: Observation
Id: mihub-pr-entry-family-history
Title: "Aussage zur Familienanamnese"
Description: "Aussage zur ganzen Familie: Es ist keine Krebserkrankung bekannt, oder die Person weiß nichts darüber. Eine Erkrankung einer verwandten Person steht im Profil „Krebserkrankung in der Familie“."
* insert DraftArtifact([["Statement on the family history"]], [["Statement on the whole family: no cancer is known, or the person knows nothing about it. The disease of a relative belongs in the profile “Cancer in the family”."]])
* insert LoincLicense
* insert RecordedObservation
* code = $loinc#111842-1
* value[x] only CodeableConcept
* valueCodeableConcept from MiHUB_VS_Entry_FamilyHistory (extensible)

Profile: MiHUB_PR_Entry_OccupationalHistory
Parent: Observation
Id: mihub-pr-entry-occupational-history
Title: "Arbeitsanamnese"
Description: "Berufliche Tätigkeiten der Person in zeitlicher Folge als Text, jeweils mit Zeitraum, Art der Tätigkeit und Umgang mit Arbeitsstoffen."
* insert DraftArtifact([["Occupational history"]], [["Occupations of the person in chronological order as text, each with period, kind of work and the agents handled."]])
* insert LoincLicense
* insert RecordedObservation
* category 1..* MS
* category = http://terminology.hl7.org/CodeSystem/observation-category#social-history
* code = $loinc#11340-7
* value[x] only string

Profile: MiHUB_PR_Entry_CarcinogenExposure
Parent: Observation
Id: mihub-pr-entry-carcinogen-exposure
Title: "Berufliche Belastung mit einem Lungenkarzinogen"
Description: "Krebserzeugender Arbeitsstoff, dem die Person im Beruf ausgesetzt war, mit Zeitraum und Nummer der Berufskrankheit, soweit bekannt. Je Arbeitsstoff gibt es einen Eintrag."
* insert DraftArtifact([["Occupational exposure to a lung carcinogen"]], [["Carcinogenic agent to which the person was exposed at work, with period and number of the occupational disease, if known. There is one entry per agent."]])
* insert LoincLicense
* status MS
* category 1..* MS
* category = http://terminology.hl7.org/CodeSystem/observation-category#social-history
* code MS
* code = $loinc#8683-5
* subject 1..1 MS
* subject only Reference(Patient)
* effective[x] MS
* effective[x] only Period
* effective[x] ^short = "Zeitraum der Belastung"
* insert Translation(effective[x] ^short, en, "Period of the exposure")
* performer 1..* MS
* performer only Reference(Practitioner or PractitionerRole or Organization)
* value[x] 1..1 MS
* value[x] only CodeableConcept
* value[x] ^short = "Arbeitsstoff"
* insert Translation(value[x] ^short, en, "Agent")
* note MS
* note ^short = "Nummer der Berufskrankheit"
* insert Translation(note ^short, en, "Number of the occupational disease")

// ISiKLaborbefund has the structure of the laboratory module of the MII, which the
// catalogue names as target: one report with LOINC 11502-2 and one Observation per
// group. The module of the MII is no dependency, see docs/source-versions.md.
// A group of laboratory tests has no profile here. A profile derived from
// ISiKLaboruntersuchung would take over a binding to a value set of the IPS. ISiK 6.0.0
// does not depend on the package that holds this value set, so it does not resolve.
Profile: MiHUB_PR_Entry_LaboratoryReport
Parent: https://gematik.de/fhir/isik/StructureDefinition/ISiKLaborbefund
Id: mihub-pr-entry-laboratory-report
Title: "Basislabor bei Erstdiagnostik"
Description: "Laborbefund zu Beginn der Abklärung mit dem Zeitpunkt der Blutabnahme. Er verweist je Laborgruppe, zum Beispiel für das Blutbild, auf eine Untersuchung nach ISiK. Diese verweist auf ihre Einzelwerte."
* insert DraftArtifact([["Basic laboratory tests at the first work-up"]], [["Laboratory report at the start of the work-up with the time of the blood collection. For each group of laboratory tests, for example the blood count, it refers to an observation according to ISiK. That observation refers to its single values."]])
* insert LoincLicense
* effective[x] 1..1
* effective[x] only dateTime
* effective[x] ^short = "Zeitpunkt der Blutabnahme"
* insert Translation(effective[x] ^short, en, "Time of the blood collection")
* result only Reference(https://gematik.de/fhir/isik/StructureDefinition/ISiKLaboruntersuchung)
* result ^short = "Laborgruppe mit Verweisen auf ihre Einzelwerte oder ein einzelner Wert"
* insert Translation(result ^short, en, [["Group of laboratory tests with references to its single values, or one single value"]])

Profile: MiHUB_PR_Entry_Outcome
Parent: Observation
Id: mihub-pr-entry-outcome
Title: "Ergebnis der ambulanten Verdachtsabklärung"
Description: "Ergebnis, mit dem die ambulante Abklärung eines Lungenkrebsverdachts endet oder in eine Kontrolle übergeht, mit dem Zeitpunkt. Folgen mehrere Ergebnisse aufeinander, hat jedes einen eigenen Eintrag."
* insert DraftArtifact([["Outcome of the outpatient work-up"]], [["Outcome with which the outpatient work-up of a suspicion of lung cancer ends or changes into a follow-up, with its time. When several outcomes follow each other, each has an entry of its own."]])
* insert RecordedObservation
* code = MiHUB_CS_Entry_DataElement#initialEntryOutcome
* value[x] only CodeableConcept
* valueCodeableConcept from MiHUB_VS_Entry_Outcome (extensible)
* derivedFrom MS
* derivedFrom ^short = "Befunde, auf denen das Ergebnis beruht"
* insert Translation(derivedFrom ^short, en, "Findings behind the outcome")
