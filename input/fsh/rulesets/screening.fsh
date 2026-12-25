// Data profiles of the module screening. The metadata repeats title and
// description, because the English text sits in an extension of both.
RuleSet: ScreeningArtifact(titleEn, descriptionEn)
* insert Publisher
* insert Translation(^title, en, [[{titleEn}]])
* insert Translation(^description, en, [[{descriptionEn}]])
* ^status = #draft
* ^experimental = true

// Observation with one coded answer. The code is the name of the data element,
// see MiHUB_CS_Screening_DataElement. Further codes are allowed.
RuleSet: ScreeningObservation(element, valueSet, strength)
* status MS
* code MS
* code = MiHUB_CS_Screening_DataElement#{element}
* subject 1..1 MS
* subject only Reference(Patient)
* effective[x] 1..1 MS
* effective[x] only dateTime
* performer 1..* MS
* performer only Reference(Practitioner or PractitionerRole or Organization)
* value[x] 1..1 MS
* value[x] only CodeableConcept
* valueCodeableConcept from {valueSet} ({strength})
* derivedFrom MS

// Procedure for something the practice did for the person at one point in time.
RuleSet: ScreeningProcedure
* status MS
* code 1..1 MS
* subject 1..1 MS
* subject only Reference(Patient)
* performed[x] 1..1 MS
* performed[x] only dateTime
* performer 1..* MS
* performer.actor only Reference(Practitioner or PractitionerRole or Organization)

RuleSet: ReportSection(code)
* title 1..1
* code 1..1 MS
* code = MiHUB_CS_Screening_ReportSection#{code}
* text MS
* entry MS
