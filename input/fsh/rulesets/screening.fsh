// Observation with one coded answer. The code is the name of the data element,
// see MiHUB_CS_Screening_DataElement. Further codes are allowed.
RuleSet: ScreeningObservation(element, valueSet, strength)
* insert RecordedObservation
* code = MiHUB_CS_Screening_DataElement#{element}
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
