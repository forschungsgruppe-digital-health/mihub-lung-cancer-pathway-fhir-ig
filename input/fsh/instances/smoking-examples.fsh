// Synthetic examples of the module smoking. Never use real patient data.
Instance: mihub-exa-smoking-status-former
InstanceOf: MiHUB_PR_Smoking_Status
Usage: #example
Title: "Raucherstatus: raucht nicht mehr"
Description: "Synthetisches Beispiel eines Raucherstatus."
* status = #final
* category = http://terminology.hl7.org/CodeSystem/observation-category#social-history
* code.coding[loinc] = $loinc#72166-2
* subject = Reference(mihub-exa-base-patient)
* effectiveDateTime = "2026-11-02"
* performer.display = "Ärztliche Praxis (synthetisch)"
* valueCodeableConcept = $loinc#LA15920-4 "Former smoker"

// The example calculates as follows: 1990 to 2004 are 15 years with 20 cigarettes
// per day, which gives 15 pack-years. The interruption from 2005 to 2007 lasted
// less than ten years, so the earlier years count. 2008 to 2017 are 10 years with
// 30 cigarettes per day, which gives 15 pack-years. The sum is 30.
Instance: mihub-exa-smoking-pack-years-30
InstanceOf: MiHUB_PR_Smoking_PackYears
Usage: #example
Title: "Packungsjahre: 30, jahrweise berechnet"
Description: "Synthetisches Beispiel für 30 Packungsjahre, berechnet aus zwei Konsumabschnitten und einer Rauchunterbrechung."
* status = #final
* code.coding[snomed-ct] = $sct#401201003 "Cigarette pack-years"
* subject = Reference(mihub-exa-base-patient)
* effectiveDateTime = "2026-11-02"
* performer.display = "Ärztliche Praxis (synthetisch)"
* valueQuantity = 30 '{PackYears}' "Packungsjahre"
* method = MiHUB_CS_Smoking_PackYearsMethod#yearly "Jahrweise Berechnung"
* derivedFrom[+] = Reference(mihub-exa-smoking-consumption-1990-2004)
* derivedFrom[+] = Reference(mihub-exa-smoking-interruption-2005-2007)
* derivedFrom[+] = Reference(mihub-exa-smoking-consumption-2008-2017)

Instance: mihub-exa-smoking-pack-years-self-estimate
InstanceOf: MiHUB_PR_Smoking_PackYears
Usage: #example
Title: "Packungsjahre: 25, Selbstschätzung"
Description: "Synthetisches Beispiel für eine Selbstschätzung der Person. Der zusätzliche Code aus LOINC steht für berichtete Werte."
* status = #final
* code.coding[snomed-ct] = $sct#401201003 "Cigarette pack-years"
* code.coding[loinc] = $loinc#8664-5
* subject = Reference(mihub-exa-base-patient)
* effectiveDateTime = "2026-10-20"
* performer = Reference(mihub-exa-base-patient)
* valueQuantity = 25 '{PackYears}' "Packungsjahre"
* method = MiHUB_CS_Smoking_PackYearsMethod#self-estimate "Selbstschätzung"

Instance: mihub-exa-smoking-consumption-1990-2004
InstanceOf: MiHUB_PR_Smoking_ConsumptionPeriod
Usage: #example
Title: "Konsumabschnitt: 1990 bis 2004"
Description: "Synthetisches Beispiel: 15 Jahre mit 20 Zigaretten pro Tag."
* insert ConsumptionPeriodExample(1990, 2004, 20)

Instance: mihub-exa-smoking-interruption-2005-2007
InstanceOf: MiHUB_PR_Smoking_ConsumptionPeriod
Usage: #example
Title: "Rauchunterbrechung: 2005 bis 2007"
Description: "Synthetisches Beispiel: vollständige Unterbrechung von drei Jahren."
* insert ConsumptionPeriodExample(2005, 2007, 0)

Instance: mihub-exa-smoking-consumption-2008-2017
InstanceOf: MiHUB_PR_Smoking_ConsumptionPeriod
Usage: #example
Title: "Konsumabschnitt: 2008 bis 2017"
Description: "Synthetisches Beispiel: 10 Jahre mit 30 Zigaretten pro Tag."
* insert ConsumptionPeriodExample(2008, 2017, 30)

Instance: mihub-exa-smoking-other-product-e-cigarette
InstanceOf: MiHUB_PR_Smoking_OtherProduct
Usage: #example
Title: "Weiteres Produkt: E-Zigarette"
Description: "Synthetisches Beispiel: Die Person raucht keine Zigaretten mehr und nutzt eine E-Zigarette."
* status = #final
* subject = Reference(mihub-exa-base-patient)
* effectiveDateTime = "2026-11-02"
* performer = Reference(mihub-exa-base-patient)
* valueCodeableConcept.text = "E-Zigarette mit Nikotin"

RuleSet: ConsumptionPeriodExample(start, end, cigarettes)
* status = #final
* code = $sct#230056004 "Cigarette consumption"
* subject = Reference(mihub-exa-base-patient)
* effectivePeriod.start = "{start}"
* effectivePeriod.end = "{end}"
* performer = Reference(mihub-exa-base-patient)
* valueQuantity = {cigarettes} '/d' "Zigaretten pro Tag"
