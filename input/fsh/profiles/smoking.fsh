// Module smoking (Raucheranamnese). Draft.
// Basis: ISiKRaucherStatus of de.gematik.isik 6.0.0 for the status. ISiK has no
// profile for pack-years, so the guide defines its own Observation profile.
// The pack-years profile follows the element packYearsCalculated of the
// catalogue of data elements, v0.3.0-rc.1: SNOMED CT 401201003 "Cigarette
// pack-years". 782516008 covers all tobacco and is not used. LOINC 8664-5 is
// an optional additional code. 401201003 was checked on 2026-12-25 on
// tx.fhir.org and as an active member of the Global Patient Set release of
// 2025-07-01.

Profile: MiHUB_PR_Smoking_Status
Parent: https://gematik.de/fhir/isik/StructureDefinition/ISiKRaucherStatus
Id: mihub-pr-smoking-status
Title: "Raucherstatus"
Description: "Raucherstatus einer Person. Das Profil übernimmt ISiKRaucherStatus aus ISiK 6.0.0 unverändert und dient als Bezugspunkt für die Raucheranamnese dieses Leitfadens."
* insert Publisher
* insert Translation(^title, en, "Smoking status")
* insert Translation(^description, en, [["Smoking status of a person. The profile takes over ISiKRaucherStatus of ISiK 6.0.0 unchanged and serves as the anchor for the smoking history of this guide."]])
* ^status = #draft
* ^experimental = true
// ISiKRaucherStatus fixes codes of SNOMED CT and LOINC. Both notices apply.
* ^copyright = "This material includes SNOMED Clinical Terms® (SNOMED CT®) which is used by permission of SNOMED International. All rights reserved. SNOMED CT®, was originally created by The College of American Pathologists. SNOMED and SNOMED CT are registered trademarks of SNOMED International. Implementers of these artefacts must have the appropriate SNOMED CT Affiliate license. This material contains content from LOINC (http://loinc.org). LOINC is copyright © Regenstrief Institute, Inc. and the Logical Observation Identifiers Names and Codes (LOINC) Committee and is available at no cost under the license at http://loinc.org/license. LOINC® is a registered United States trademark of Regenstrief Institute, Inc."

Profile: MiHUB_PR_Smoking_PackYears
Parent: Observation
Id: mihub-pr-smoking-pack-years
Title: "Packungsjahre"
Description: "Berechneter Zigarettenkonsum einer Person in Packungsjahren. Gezählt werden nur Zigaretten."
* insert Publisher
* insert Translation(^title, en, "Pack-years")
* insert Translation(^description, en, [["Calculated cigarette consumption of a person in pack-years. Only cigarettes are counted."]])
* ^status = #draft
* ^experimental = true
* ^copyright = "This material includes SNOMED Clinical Terms® (SNOMED CT®) which is used by permission of SNOMED International. All rights reserved. SNOMED CT®, was originally created by The College of American Pathologists. SNOMED and SNOMED CT are registered trademarks of SNOMED International. Implementers of these artefacts must have the appropriate SNOMED CT Affiliate license. This material contains content from LOINC (http://loinc.org). LOINC is copyright © Regenstrief Institute, Inc. and the Logical Observation Identifiers Names and Codes (LOINC) Committee and is available at no cost under the license at http://loinc.org/license. LOINC® is a registered United States trademark of Regenstrief Institute, Inc."
* status MS
* category 1..* MS
* category = http://terminology.hl7.org/CodeSystem/observation-category#social-history
* code MS
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open
* code.coding contains snomed-ct 1..1 MS and loinc 0..1 MS
* code.coding[snomed-ct] = $sct#401201003
// LOINC has one code for pack-years. Its method is "Reported", so it is an
// additional code for values that the person reported and never the only code.
* code.coding[loinc] = $loinc#8664-5
* subject 1..1 MS
* subject only Reference(Patient)
* effective[x] 1..1 MS
* effective[x] only dateTime
* value[x] 1..1 MS
* value[x] only Quantity
// Unit: UCUM has no unit for pack-years. The maintainer decided on 2026-12-25
// for the annotation {PackYears}, as the catalogue of data elements proposes it
// (issue I4 of packYearsCalculated). LOINC names {#}/a as example unit of
// 8664-5. That is a rate per year and does not fit a cumulative amount.
// The validator warns that {PackYears} cannot be converted to {#}/a. That
// warning is expected when an instance carries LOINC 8664-5.
* valueQuantity.system 1..1
* valueQuantity.system = $ucum
* valueQuantity.code 1..1
* valueQuantity.code = #{PackYears}
