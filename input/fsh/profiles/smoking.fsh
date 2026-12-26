// Module smoking (Raucheranamnese). Draft.
// Basis: ISiKRaucherStatus of de.gematik.isik 6.0.0 for the status. ISiK has no
// profile for pack-years, so the guide defines its own Observation profile.
// The pack-years profile follows the element packYearsCalculated of the
// catalogue of data elements: SNOMED CT 401201003 "Cigarette pack-years". The
// concept for pack-years of all tobacco products is not used. LOINC 8664-5 is an
// optional additional code. 401201003 and 230056004 were checked on 2026-12-25 on
// tx.fhir.org and as active members of the Global Patient Set release of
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
Description: "Zigarettenkonsum einer Person in Packungsjahren mit Angabe des Rechenwegs. Gezählt werden nur Zigaretten."
* insert Publisher
* insert Translation(^title, en, "Pack-years")
* insert Translation(^description, en, [["Cigarette consumption of a person in pack-years with the method of calculation. Only cigarettes are counted."]])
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
* valueQuantity.value 1..1 MS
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
// Method, author and source of the value, as the catalogue describes them for
// packYearsCalculated. The maintainer decided on 2026-12-25 that the profile
// represents the method.
* method 1..1 MS
* method from MiHUB_VS_Smoking_PackYearsMethod (extensible)
* performer MS
* performer only Reference(Patient or Practitioner or PractitionerRole or Organization)
* derivedFrom MS
* derivedFrom only Reference(MiHUB_PR_Smoking_ConsumptionPeriod)
* obeys mihub-pack-years-1

// A warning and not an error: without an interruption the average over the whole
// time gives the same sum, so a value without periods is not wrong.
Invariant: mihub-pack-years-1
Description: "Ein jahrweise berechneter Wert verweist auf die Konsumabschnitte, aus denen er berechnet ist."
* insert Translation(human, en, [["A value calculated year by year points to the consumption periods that it is calculated from."]])
* severity = #warning
* expression = "method.coding.where(system = 'https://mihub.digital/fhir/lung-cancer-pathway/CodeSystem/mihub-cs-smoking-pack-years-method' and code = 'yearly').exists() implies derivedFrom.exists()"

// One period of the elements cigaretteConsumptionPeriod, cigarettesPerDayInPeriod
// and smokingInterruptionPeriod of the catalogue. A complete interruption is a
// period with the value 0, so it needs no code of its own. The catalogue found no
// exact code for "cigarettes per day in a period" and names 230056004 as the
// concept. It is the parent of 401201003.
Profile: MiHUB_PR_Smoking_ConsumptionPeriod
Parent: Observation
Id: mihub-pr-smoking-consumption-period
Title: "Konsumabschnitt Zigaretten"
Description: "Zeitraum, in dem eine Person annähernd gleich viele Zigaretten geraucht hat, mit der durchschnittlichen Zahl der Zigaretten pro Tag. Der Wert 0 beschreibt eine vollständige Rauchunterbrechung."
* insert Publisher
* insert Translation(^title, en, "Cigarette consumption period")
* insert Translation(^description, en, [["Period in which a person smoked roughly the same number of cigarettes, with the average number of cigarettes per day. The value 0 describes a complete interruption of smoking."]])
* ^status = #draft
* ^experimental = true
* ^copyright = "This material includes SNOMED Clinical Terms® (SNOMED CT®) which is used by permission of SNOMED International. All rights reserved. SNOMED CT®, was originally created by The College of American Pathologists. SNOMED and SNOMED CT are registered trademarks of SNOMED International. Implementers of these artefacts must have the appropriate SNOMED CT Affiliate license."
* status MS
* category 1..* MS
* category = http://terminology.hl7.org/CodeSystem/observation-category#social-history
* code MS
* code = $sct#230056004
* subject 1..1 MS
* subject only Reference(Patient)
* effective[x] 1..1 MS
* effective[x] only Period
* effectivePeriod.start 1..1 MS
* effectivePeriod.end MS
* effectivePeriod.end ^short = "Ende des Abschnitts. Fehlt es, dauert der Abschnitt an"
* insert Translation(effectivePeriod.end ^short, en, "End of the period. Without it the period is ongoing")
* performer MS
* performer only Reference(Patient or Practitioner or PractitionerRole or Organization)
* value[x] 1..1 MS
* value[x] only Quantity
* valueQuantity.value 1..1 MS
* valueQuantity.system 1..1
* valueQuantity.system = $ucum
* valueQuantity.code 1..1
* valueQuantity.code = #/d

// The catalogue codes the product with SNOMED CT. It is text until each code is
// checked against the current release of the Global Patient Set. ISiKRaucherStatus is
// not the parent, because it allows the status only.
Profile: MiHUB_PR_Smoking_OtherProduct
Parent: Observation
Id: mihub-pr-smoking-other-product
Title: "Weiteres Tabak- oder Nikotinprodukt"
Description: "Tabak- oder Nikotinprodukt außer Zigaretten, das die Person nutzt, zum Beispiel Zigarre, Wasserpfeife oder E-Zigarette. Je Produkt gibt es einen Eintrag. Er zählt weder für die Rauchdauer noch für die Packungsjahre."
* insert DraftArtifact([["Other tobacco or nicotine product"]], [["Tobacco or nicotine product other than cigarettes that the person uses, for example cigars, a water pipe or an e-cigarette. There is one entry per product. It counts neither for the smoking duration nor for the pack-years."]])
* status MS
* category 1..* MS
* category = http://terminology.hl7.org/CodeSystem/observation-category#social-history
* code MS
* code = MiHUB_CS_Screening_DataElement#otherTobaccoNicotineProductUse
* subject 1..1 MS
* subject only Reference(Patient)
* effective[x] 1..1 MS
* effective[x] only dateTime or Period
* effective[x] ^short = "Datum der Angabe oder Zeitraum der Nutzung"
* insert Translation(effective[x] ^short, en, "Date of the statement or period of use")
* performer MS
* performer only Reference(Patient or Practitioner or PractitionerRole or Organization)
* value[x] 1..1 MS
* value[x] only CodeableConcept
* value[x] ^short = "Produkt"
* insert Translation(value[x] ^short, en, "Product")
* note MS
* note ^short = "Menge, soweit bekannt"
* insert Translation(note ^short, en, [["Amount, if known"]])
