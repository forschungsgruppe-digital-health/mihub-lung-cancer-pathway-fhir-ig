// What a practice or another facility records about a person at one point in time.
// The profile adds the code of the observation and the type of the value.
RuleSet: RecordedObservation
* status MS
* code MS
* subject 1..1 MS
* subject only Reference(Patient)
* effective[x] 1..1 MS
* effective[x] only dateTime
* performer 1..* MS
* performer only Reference(Practitioner or PractitionerRole or Organization)
* value[x] 1..1 MS
