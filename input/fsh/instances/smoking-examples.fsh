// Synthetic examples of the module smoking. Never use real patient data.
Instance: mihub-exa-smoking-status-former
InstanceOf: MiHUB_PR_Smoking_Status
Usage: #example
Title: "Raucherstatus: ehemalige Raucherin"
Description: "Synthetisches Beispiel eines Raucherstatus."
* status = #final
* category = http://terminology.hl7.org/CodeSystem/observation-category#social-history
* code.coding[loinc] = $loinc#72166-2
* subject = Reference(mihub-exa-core-example-patient)
* effectiveDateTime = "2026-11-02"
* valueCodeableConcept = $loinc#LA15920-4 "Former smoker"

Instance: mihub-exa-smoking-pack-years-30
InstanceOf: MiHUB_PR_Smoking_PackYears
Usage: #example
Title: "Packungsjahre: 30"
Description: "Synthetisches Beispiel für 30 Packungsjahre."
* status = #final
* code.coding[snomed-ct] = $sct#401201003 "Cigarette pack-years"
* subject = Reference(mihub-exa-core-example-patient)
* effectiveDateTime = "2026-11-02"
// The unit follows the catalogue of data elements. The profile does not fix it yet, see the TODO(MS) there.
* valueQuantity = 30 '{PackYears}' "Packungsjahre"
