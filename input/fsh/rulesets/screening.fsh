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

// Message to or conversation with the person or another practice.
RuleSet: ScreeningCommunication(element)
* status MS
* category 1..* MS
* category = MiHUB_CS_Screening_DataElement#{element}
* subject 1..1 MS
* subject only Reference(Patient)
* sent 1..1 MS
* medium MS
* sender 1..1 MS
* sender only Reference(Practitioner or PractitionerRole or Organization)
* recipient 1..* MS

// Main target of the catalogue: given is permit, refused is deny, withdrawn is the
// status inactive. The module Consent of the MII is made for research.
RuleSet: ScreeningConsent
* status MS
* category MS
* patient 1..1 MS
* dateTime 1..1 MS
* organization MS
* organization ^short = "Stelle, die die Einwilligung einholt"
* insert Translation(organization ^short, en, "Body that obtains the consent")
* source[x] MS
* policy 1..* MS
* policy.uri 1..1 MS
* provision 1..1 MS
* provision.type 1..1 MS

RuleSet: ReportSection(code)
* title 1..1
* code 1..1 MS
* code = MiHUB_CS_Screening_ReportSection#{code}
* text MS
* entry MS
