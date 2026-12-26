// The synthetic persons of the examples. Never use real or realistic patient data.
// The guide has no profile for the person yet. The parent is Patient of FHIR R4.
// The first person takes part in the screening and has no symptoms. The examples of
// the entry need a person with symptoms, so there is a second one.
Instance: mihub-exa-base-patient
InstanceOf: Patient
Usage: #example
Title: "Person der Beispiele"
Description: "Synthetische Person, auf die sich die Beispiele beziehen. Nur der Einstieg hat eine eigene Beispielperson."
* name.family = "Mustermann"
* name.given = "Max"
* birthDate = "1970-01-01"

Instance: mihub-exa-entry-patient
InstanceOf: Patient
Usage: #example
Title: "Person der Beispiele des Einstiegs"
Description: "Synthetische Person mit Husten, bei der ein Verdacht auf Lungenkarzinom abgeklärt wird."
* name.family = "Mustermann"
* name.given = "Erika"
* birthDate = "1962-03-14"
