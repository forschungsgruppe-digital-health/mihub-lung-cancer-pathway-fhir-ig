// Module screening. Draft, not reviewed clinically.
//
// Questionnaire of the eligibility check, FHIR R4 with Structured Data Capture
// (SDC) 4.0.0. The items follow the data elements that the catalogue assigns to the
// tasks "Zulässigkeitsvoraussetzungen prüfen", "Aufklärungsgespräch", "Über
// Rauchentwöhnungsprogramm aufklären" and "Einwilligung zur Befundübermittlung
// einholen". item.definition names the element of the logical model.
//
// Calculation (LuKrFrühErkV, sections 1 (2) and 2 (1) no. 3, read on 2026-12-25).
// Year and month are separate whole numbers. Many forms turn a date that has only a
// year into 1 January, which would shorten a period by a year (seen in LHC-Forms
// 45.0.0). For the calculation both become months: a start without a month counts
// from January, an end without a month up to December, but never beyond the check.
// The month of the check itself does not count.
//   checkMonth       first month after the counted time
//   countFrom        end of the last complete interruption of ten years or more.
//                    What lies before it does not count. 0 without such an interruption.
//                    An interruption that lasts until today is treated the same way.
//                    That is the interpretation of the G-BA (Tragende Gründe of
//                    2025-06-18, section 2.1, footnote 7), not the wording of the regulation.
//   periodMonths     months of smoking after countFrom
//   pauseMonths      months of ended interruptions after countFrom. The months since
//                    a person stopped smoking are not added, see docs/adr/0003.
//   cigaretteMonths  cigarettes per day times months of the period, added up. Divided
//                    by 20 and by 12 this gives pack-years.
// Both results are cut after one decimal place and never rounded up.
//
// The questionnaire calculates and does not decide. The physician states the result.
Instance: mihub-qst-screening-eligibility
InstanceOf: http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-behave
Usage: #definition
Title: "Erhebungsbogen zur Zulässigkeitsprüfung der Früherkennung"
Description: "Fragebogen für die Praxis und die versicherte Person vor einer Niedrigdosis-CT zur Früherkennung. Er erfasst die Angaben zu den Voraussetzungen und berechnet Rauchdauer und Packungsjahre. Entwurf, fachlich nicht geprüft."
* insert PublisherInstance
* insert DefinitionVersion
* insert LoincLicenseInstance
* insert Translation(title, en, "Questionnaire for the eligibility check of the screening")
* insert Translation(description, en, [["Questionnaire for the practice and the insured person before a low-dose CT for early detection. It records the information on the conditions and calculates the duration of smoking and the pack-years. Draft, not reviewed clinically."]])
* meta.profile[+] = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-behave"
* meta.profile[+] = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-pop-exp"
* url = "https://mihub.digital/fhir/lung-cancer-pathway/Questionnaire/mihub-qst-screening-eligibility"
* name = "MiHUB_QST_Screening_Eligibility"
* title = "Erhebungsbogen zur Zulässigkeitsprüfung der Früherkennung"
* description = "Fragebogen für die Praxis und die versicherte Person vor einer Niedrigdosis-CT zur Früherkennung. Er erfasst die Angaben zu den Voraussetzungen und berechnet Rauchdauer und Packungsjahre. Entwurf, fachlich nicht geprüft."
* status = #draft
* experimental = true
* subjectType = #Patient
* extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-performerType"
* extension[=].valueCode = #Patient
* extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-performerType"
* extension[=].valueCode = #Practitioner
* extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
* extension[=].extension[+].url = "name"
* extension[=].extension[=].valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#patient
* extension[=].extension[+].url = "type"
* extension[=].extension[=].valueCode = #Patient
* extension[+].url = "http://hl7.org/fhir/StructureDefinition/variable"
* extension[=].valueExpression.name = "checkMonth"
* extension[=].valueExpression.language = #text/fhirpath
* extension[=].valueExpression.expression = "%resource.item.where(linkId = 'person').item.where(linkId = 'person.check-date').answer.value.toString().substring(0, 4).toInteger() * 12 + %resource.item.where(linkId = 'person').item.where(linkId = 'person.check-date').answer.value.toString().substring(5, 2).toInteger() - 1"
* extension[+].url = "http://hl7.org/fhir/StructureDefinition/variable"
* extension[=].valueExpression.name = "countFrom"
* extension[=].valueExpression.language = #text/fhirpath
* extension[=].valueExpression.expression = "%resource.item.where(linkId = 'smoking').item.where(linkId = 'smoking.interruption').where(iif((item.where(linkId = 'smoking.interruption.end-year').answer.value * 12 + iif(item.where(linkId = 'smoking.interruption.end-month').answer.value.exists(), item.where(linkId = 'smoking.interruption.end-month').answer.value, 12)) < %checkMonth, (item.where(linkId = 'smoking.interruption.end-year').answer.value * 12 + iif(item.where(linkId = 'smoking.interruption.end-month').answer.value.exists(), item.where(linkId = 'smoking.interruption.end-month').answer.value, 12)), %checkMonth) - (item.where(linkId = 'smoking.interruption.start-year').answer.value * 12 + iif(item.where(linkId = 'smoking.interruption.start-month').answer.value.exists(), item.where(linkId = 'smoking.interruption.start-month').answer.value - 1, 0)) >= 120).select(iif((item.where(linkId = 'smoking.interruption.end-year').answer.value * 12 + iif(item.where(linkId = 'smoking.interruption.end-month').answer.value.exists(), item.where(linkId = 'smoking.interruption.end-month').answer.value, 12)) < %checkMonth, (item.where(linkId = 'smoking.interruption.end-year').answer.value * 12 + iif(item.where(linkId = 'smoking.interruption.end-month').answer.value.exists(), item.where(linkId = 'smoking.interruption.end-month').answer.value, 12)), %checkMonth)).aggregate(iif($this > $total, $this, $total), 0)"
* extension[+].url = "http://hl7.org/fhir/StructureDefinition/variable"
* extension[=].valueExpression.name = "periodMonths"
* extension[=].valueExpression.language = #text/fhirpath
* extension[=].valueExpression.expression = "%resource.item.where(linkId = 'smoking').item.where(linkId = 'smoking.period').where((item.where(linkId = 'smoking.period.start-year').answer.value * 12 + iif(item.where(linkId = 'smoking.period.start-month').answer.value.exists(), item.where(linkId = 'smoking.period.start-month').answer.value - 1, 0)) >= %countFrom).select(iif((item.where(linkId = 'smoking.period.end-year').answer.value * 12 + iif(item.where(linkId = 'smoking.period.end-month').answer.value.exists(), item.where(linkId = 'smoking.period.end-month').answer.value, 12)) < %checkMonth, (item.where(linkId = 'smoking.period.end-year').answer.value * 12 + iif(item.where(linkId = 'smoking.period.end-month').answer.value.exists(), item.where(linkId = 'smoking.period.end-month').answer.value, 12)), %checkMonth) - (item.where(linkId = 'smoking.period.start-year').answer.value * 12 + iif(item.where(linkId = 'smoking.period.start-month').answer.value.exists(), item.where(linkId = 'smoking.period.start-month').answer.value - 1, 0))).aggregate($this + $total, 0)"
* extension[+].url = "http://hl7.org/fhir/StructureDefinition/variable"
* extension[=].valueExpression.name = "pauseMonths"
* extension[=].valueExpression.language = #text/fhirpath
* extension[=].valueExpression.expression = "%resource.item.where(linkId = 'smoking').item.where(linkId = 'smoking.interruption').where((item.where(linkId = 'smoking.interruption.start-year').answer.value * 12 + iif(item.where(linkId = 'smoking.interruption.start-month').answer.value.exists(), item.where(linkId = 'smoking.interruption.start-month').answer.value - 1, 0)) >= %countFrom and item.where(linkId = 'smoking.interruption.end-year').answer.value.exists()).select(iif((item.where(linkId = 'smoking.interruption.end-year').answer.value * 12 + iif(item.where(linkId = 'smoking.interruption.end-month').answer.value.exists(), item.where(linkId = 'smoking.interruption.end-month').answer.value, 12)) < %checkMonth, (item.where(linkId = 'smoking.interruption.end-year').answer.value * 12 + iif(item.where(linkId = 'smoking.interruption.end-month').answer.value.exists(), item.where(linkId = 'smoking.interruption.end-month').answer.value, 12)), %checkMonth) - (item.where(linkId = 'smoking.interruption.start-year').answer.value * 12 + iif(item.where(linkId = 'smoking.interruption.start-month').answer.value.exists(), item.where(linkId = 'smoking.interruption.start-month').answer.value - 1, 0))).aggregate($this + $total, 0)"
* extension[+].url = "http://hl7.org/fhir/StructureDefinition/variable"
* extension[=].valueExpression.name = "cigaretteMonths"
* extension[=].valueExpression.language = #text/fhirpath
* extension[=].valueExpression.expression = "%resource.item.where(linkId = 'smoking').item.where(linkId = 'smoking.period').where((item.where(linkId = 'smoking.period.start-year').answer.value * 12 + iif(item.where(linkId = 'smoking.period.start-month').answer.value.exists(), item.where(linkId = 'smoking.period.start-month').answer.value - 1, 0)) >= %countFrom).select(item.where(linkId = 'smoking.period.cigarettes').answer.value * (iif((item.where(linkId = 'smoking.period.end-year').answer.value * 12 + iif(item.where(linkId = 'smoking.period.end-month').answer.value.exists(), item.where(linkId = 'smoking.period.end-month').answer.value, 12)) < %checkMonth, (item.where(linkId = 'smoking.period.end-year').answer.value * 12 + iif(item.where(linkId = 'smoking.period.end-month').answer.value.exists(), item.where(linkId = 'smoking.period.end-month').answer.value, 12)), %checkMonth) - (item.where(linkId = 'smoking.period.start-year').answer.value * 12 + iif(item.where(linkId = 'smoking.period.start-month').answer.value.exists(), item.where(linkId = 'smoking.period.start-month').answer.value - 1, 0)))).aggregate($this + $total, 0)"
// The periods and interruptions together cover the time from the first cigarette
// to the check. A gap or an overlap makes both results wrong.
* extension[+].url = "http://hl7.org/fhir/StructureDefinition/targetConstraint"
* extension[=].extension[+].url = "key"
* extension[=].extension[=].valueId = "mihub-smoking-timeline"
* extension[=].extension[+].url = "severity"
* extension[=].extension[=].valueCode = #warning
* extension[=].extension[+].url = "expression"
* extension[=].extension[=].valueExpression.language = #text/fhirpath
* extension[=].extension[=].valueExpression.expression = "%resource.item.where(linkId = 'smoking').item.where(linkId = 'smoking.period').exists() implies (%resource.item.where(linkId = 'smoking').item.where(linkId = 'smoking.period').select(iif((item.where(linkId = 'smoking.period.end-year').answer.value * 12 + iif(item.where(linkId = 'smoking.period.end-month').answer.value.exists(), item.where(linkId = 'smoking.period.end-month').answer.value, 12)) < %checkMonth, (item.where(linkId = 'smoking.period.end-year').answer.value * 12 + iif(item.where(linkId = 'smoking.period.end-month').answer.value.exists(), item.where(linkId = 'smoking.period.end-month').answer.value, 12)), %checkMonth) - (item.where(linkId = 'smoking.period.start-year').answer.value * 12 + iif(item.where(linkId = 'smoking.period.start-month').answer.value.exists(), item.where(linkId = 'smoking.period.start-month').answer.value - 1, 0))).aggregate($this + $total, 0) + %resource.item.where(linkId = 'smoking').item.where(linkId = 'smoking.interruption').select(iif((item.where(linkId = 'smoking.interruption.end-year').answer.value * 12 + iif(item.where(linkId = 'smoking.interruption.end-month').answer.value.exists(), item.where(linkId = 'smoking.interruption.end-month').answer.value, 12)) < %checkMonth, (item.where(linkId = 'smoking.interruption.end-year').answer.value * 12 + iif(item.where(linkId = 'smoking.interruption.end-month').answer.value.exists(), item.where(linkId = 'smoking.interruption.end-month').answer.value, 12)), %checkMonth) - (item.where(linkId = 'smoking.interruption.start-year').answer.value * 12 + iif(item.where(linkId = 'smoking.interruption.start-month').answer.value.exists(), item.where(linkId = 'smoking.interruption.start-month').answer.value - 1, 0))).aggregate($this + $total, 0) - (%checkMonth - %resource.item.where(linkId = 'smoking').item.where(linkId = 'smoking.period').select((item.where(linkId = 'smoking.period.start-year').answer.value * 12 + iif(item.where(linkId = 'smoking.period.start-month').answer.value.exists(), item.where(linkId = 'smoking.period.start-month').answer.value - 1, 0))).aggregate(iif($this < $total, $this, $total), 999999))).abs() <= 1"
* extension[=].extension[+].url = "human"
* extension[=].extension[=].valueString = "Die Zeiträume mit und ohne Zigaretten haben eine Lücke oder überschneiden sich. Rauchdauer und Packungsjahre sind dann falsch."
* insert Translation(extension[=].extension[=].valueString, en, [["The periods with and without cigarettes have a gap or overlap. The duration of smoking and the pack-years are then wrong."]])

// Person
* item[+]
  * insert QuestionnaireItem(person, group, [["Person"]], [["Person"]])
  * item[+]
    * insert QuestionnaireItem(person.birth-date, date, [["Geburtsdatum"]], [["Date of birth"]])
    * required = true
    * definition = "http://hl7.org/fhir/StructureDefinition/Patient#Patient.birthDate"
    * extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-initialExpression"
    * extension[=].valueExpression.language = #text/fhirpath
    * extension[=].valueExpression.expression = "%patient.birthDate"
  * item[+]
    * insert QuestionnaireItem(person.check-date, date, [["Datum der Prüfung"]], [["Date of the check"]])
    * required = true
    * extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-initialExpression"
    * extension[=].valueExpression.language = #text/fhirpath
    * extension[=].valueExpression.expression = "today()"

// Smoking. Can be filled in by the person before the appointment, the practice confirms it.
* item[+]
  * insert QuestionnaireItem(smoking, group, [["Zigarettenrauchen"]], [["Cigarette smoking"]])
  * item[+]
    * insert QuestionnaireItem(smoking.scope, display, [["Gezählt werden nur Zigaretten. Andere Tabak- und Nikotinprodukte stehen in einer eigenen Frage."]], [["Only cigarettes count. Other tobacco and nicotine products have their own question."]])
  // Five of the eight answers of LOINC LL2201-3, the ones that match the values of the
  // catalogue. LOINC has no German text for them (tx.fhir.org, LOINC 2.83, 2026-12-25).
  * item[+]
    * insert QuestionnaireItem(smoking.status, choice, [["Raucherstatus"]], [["Smoking status"]])
    * required = true
    * insert ScreeningElement(smokingStatusScreening)
    * answerOption[+].valueCoding = $loinc#LA18976-3 "Current every day smoker"
    * answerOption[+].valueCoding = $loinc#LA18977-1 "Current some day smoker"
    * answerOption[+].valueCoding = $loinc#LA15920-4 "Former smoker"
    * answerOption[+].valueCoding = $loinc#LA18978-9 "Never smoker"
    * answerOption[+].valueCoding = $loinc#LA18980-5 "Unknown if ever smoked"
  * item[+]
    * insert QuestionnaireItem(smoking.period, group, [["Zeitraum mit etwa gleich vielen Zigaretten pro Tag"]], [["Period with roughly the same number of cigarettes per day"]])
    * repeats = true
    * insert ScreeningElement(cigaretteConsumptionPeriod)
    * enableWhen[+].question = "smoking.status"
    * enableWhen[=].operator = #!=
    * enableWhen[=].answerCoding = $loinc#LA18978-9 "Never smoker"
    * item[+]
      * insert QuestionnaireItem(smoking.period.start-year, integer, [["Erstes Jahr mit Zigaretten"]], [["First year with cigarettes"]])
      * required = true
      * extension[+].url = "http://hl7.org/fhir/StructureDefinition/minValue"
      * extension[=].valueInteger = 1900
      * extension[+].url = "http://hl7.org/fhir/StructureDefinition/maxValue"
      * extension[=].valueInteger = 2100
    * item[+]
      * insert QuestionnaireItem(smoking.period.start-month, integer, [["Monat (1 bis 12), falls bekannt"]], [["Month (1 to 12), if known"]])
      * extension[+].url = "http://hl7.org/fhir/StructureDefinition/minValue"
      * extension[=].valueInteger = 1
      * extension[+].url = "http://hl7.org/fhir/StructureDefinition/maxValue"
      * extension[=].valueInteger = 12
    * item[+]
      * insert QuestionnaireItem(smoking.period.end-year, integer, [["Letztes Jahr mit Zigaretten. Leer lassen, wenn der Zeitraum andauert."]], [["Last year with cigarettes. Leave empty when the period is ongoing."]])
      * extension[+].url = "http://hl7.org/fhir/StructureDefinition/minValue"
      * extension[=].valueInteger = 1900
      * extension[+].url = "http://hl7.org/fhir/StructureDefinition/maxValue"
      * extension[=].valueInteger = 2100
    * item[+]
      * insert QuestionnaireItem(smoking.period.end-month, integer, [["Monat (1 bis 12), falls bekannt"]], [["Month (1 to 12), if known"]])
      * extension[+].url = "http://hl7.org/fhir/StructureDefinition/minValue"
      * extension[=].valueInteger = 1
      * extension[+].url = "http://hl7.org/fhir/StructureDefinition/maxValue"
      * extension[=].valueInteger = 12
      * enableWhen[+].question = "smoking.period.end-year"
      * enableWhen[=].operator = #exists
      * enableWhen[=].answerBoolean = true
    * item[+]
      * insert QuestionnaireItem(smoking.period.cigarettes, decimal, [["Zigaretten pro Tag im Durchschnitt. Eine Packung zählt als 20 Zigaretten."]], [["Cigarettes per day on average. One pack counts as 20 cigarettes."]])
      * required = true
      * insert ScreeningElement(cigarettesPerDayInPeriod)
      * extension[+].url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unit"
      * extension[=].valueCoding = $ucum#/d
      * extension[+].url = "http://hl7.org/fhir/StructureDefinition/minValue"
      * extension[=].valueDecimal = 0.01
  * item[+]
    * insert QuestionnaireItem(smoking.interruption, group, [["Vollständige Rauchpause"]], [["Complete interruption of smoking"]])
    * repeats = true
    * insert ScreeningElement(smokingInterruptionPeriod)
    * enableWhen[+].question = "smoking.status"
    * enableWhen[=].operator = #!=
    * enableWhen[=].answerCoding = $loinc#LA18978-9 "Never smoker"
    * item[+]
      * insert QuestionnaireItem(smoking.interruption.start-year, integer, [["Jahr, in dem die Pause beginnt. Ohne Monat zählt das ganze Jahr als Pause."]], [["Year in which the pause starts. Without a month the whole year counts as a pause."]])
      * required = true
      * extension[+].url = "http://hl7.org/fhir/StructureDefinition/minValue"
      * extension[=].valueInteger = 1900
      * extension[+].url = "http://hl7.org/fhir/StructureDefinition/maxValue"
      * extension[=].valueInteger = 2100
    * item[+]
      * insert QuestionnaireItem(smoking.interruption.start-month, integer, [["Monat (1 bis 12), falls bekannt"]], [["Month (1 to 12), if known"]])
      * extension[+].url = "http://hl7.org/fhir/StructureDefinition/minValue"
      * extension[=].valueInteger = 1
      * extension[+].url = "http://hl7.org/fhir/StructureDefinition/maxValue"
      * extension[=].valueInteger = 12
    * item[+]
      * insert QuestionnaireItem(smoking.interruption.end-year, integer, [["Jahr, in dem die Pause endet. Ohne Monat zählt das ganze Jahr als Pause. Leer lassen, wenn weiterhin nicht geraucht wird."]], [["Year in which the pause ends. Without a month the whole year counts as a pause. Leave empty when the person still does not smoke."]])
      * extension[+].url = "http://hl7.org/fhir/StructureDefinition/minValue"
      * extension[=].valueInteger = 1900
      * extension[+].url = "http://hl7.org/fhir/StructureDefinition/maxValue"
      * extension[=].valueInteger = 2100
    * item[+]
      * insert QuestionnaireItem(smoking.interruption.end-month, integer, [["Monat (1 bis 12), falls bekannt"]], [["Month (1 to 12), if known"]])
      * extension[+].url = "http://hl7.org/fhir/StructureDefinition/minValue"
      * extension[=].valueInteger = 1
      * extension[+].url = "http://hl7.org/fhir/StructureDefinition/maxValue"
      * extension[=].valueInteger = 12
      * enableWhen[+].question = "smoking.interruption.end-year"
      * enableWhen[=].operator = #exists
      * enableWhen[=].answerBoolean = true
  // Text for now. The catalogue names SNOMED CT codes that are not in the allowlist yet.
  * item[+]
    * insert QuestionnaireItem(smoking.other-products, string, [["Andere Tabak- und Nikotinprodukte, zum Beispiel Pfeife, Wasserpfeife oder E-Zigarette"]], [["Other tobacco and nicotine products, for example pipe, water pipe or e-cigarette"]])
    * repeats = true
    * insert ScreeningElement(otherTobaccoNicotineProductUse)
  * item[+]
    * insert QuestionnaireItem(smoking.duration, decimal, [["Anrechenbare Rauchdauer in Jahren (berechnet)"]], [["Creditable duration of smoking in years (calculated)"]])
    * insert ScreeningElement(creditableSmokingDurationYears)
    * extension[+].url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unit"
    * extension[=].valueCoding = $ucum#a
    * readOnly = true
    * extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-calculatedExpression"
    * extension[=].valueExpression.language = #text/fhirpath
    * extension[=].valueExpression.expression = "iif(%resource.item.where(linkId = 'smoking').item.where(linkId = 'smoking.period').exists(), ((%periodMonths + %pauseMonths) * 10 / 12).truncate() / 10)"
  * item[+]
    * insert QuestionnaireItem(smoking.pack-years, decimal, [["Packungsjahre (berechnet)"]], [["Pack-years (calculated)"]])
    * insert ScreeningElement(packYearsCalculated)
    * extension[+].url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unit"
    * extension[=].valueCoding = $ucum#{PackYears}
    * readOnly = true
    * extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-calculatedExpression"
    * extension[=].valueExpression.language = #text/fhirpath
    * extension[=].valueExpression.expression = "iif(%resource.item.where(linkId = 'smoking').item.where(linkId = 'smoking.period').exists(), (%cigaretteMonths / 24).truncate() / 10)"

// Earlier CT of the lung
* item[+]
  * insert QuestionnaireItem(ct, group, [["Frühere CT der Lunge"]], [["Earlier CT of the lung"]])
  * item[+]
    * insert QuestionnaireItem(ct.known, boolean, [["Gibt es eine frühere CT der Lunge, deren Qualität für die Beurteilung auf Lungenkrebs ausreicht?"]], [["Is there an earlier CT of the lung with a quality sufficient for an assessment of lung cancer?"]])
    * required = true
  * item[+]
    * insert QuestionnaireItem(ct.last-date, date, [["Datum der letzten geeigneten CT"]], [["Date of the last suitable CT"]])
    * required = true
    * insert ScreeningElement(lastQualifyingChestCtDate)
    * enableWhen[+].question = "ct.known"
    * enableWhen[=].operator = #=
    * enableWhen[=].answerBoolean = true
  * item[+]
    * insert QuestionnaireItem(ct.control-needed, boolean, [["War dies eine Untersuchung der Früherkennung mit kontrollbedürftigem Befund?"]], [["Was it an examination of the screening with a finding that needs control?"]])
    * enableWhen[+].question = "ct.known"
    * enableWhen[=].operator = #=
    * enableWhen[=].answerBoolean = true

// Assessment by the physician
* item[+]
  * insert QuestionnaireItem(health, group, [["Gesundheit"]], [["Health"]])
  * item[+]
    * insert QuestionnaireItem(health.symptom-status, choice, [["Beschwerden oder Behandlung wegen Lungenkrebs"]], [["Complaints or treatment because of lung cancer"]])
    * required = true
    * insert ScreeningElement(symptomAndLungCancerCareStatus)
    * insert LocalAnswer(MiHUB_CS_Screening_SymptomStatus, asymptomatic-no-lung-cancer-care, [["Keine Symptome, keine Behandlung oder Nachbehandlung wegen Lungenkrebs"]], [["No symptoms, no treatment or aftercare because of lung cancer"]])
    * insert LocalAnswer(MiHUB_CS_Screening_SymptomStatus, symptoms-or-suspicion, [["Symptome oder konkreter Verdacht auf Lungenkrebs"]], [["Symptoms or concrete suspicion of lung cancer"]])
    * insert LocalAnswer(MiHUB_CS_Screening_SymptomStatus, lung-cancer-treatment-or-aftercare, [["In Behandlung oder Nachbehandlung wegen Lungenkrebs"]], [["In treatment or aftercare because of lung cancer"]])
  * item[+]
    * insert QuestionnaireItem(health.suitability, choice, [["Medizinisches Eignungsprofil"]], [["Medical suitability profile"]])
    * required = true
    * insert ScreeningElement(medicalSuitabilityProfile)
    * insert LocalAnswer(MiHUB_CS_Screening_MedicalSuitability, suitable, [["Geeignet"]], [["Suitable"]])
    * insert LocalAnswer(MiHUB_CS_Screening_MedicalSuitability, suitable-with-overdiagnosis-risk, [["Geeignet, mit Hinweis auf erhöhtes Risiko von Überdiagnose und Übertherapie"]], [["Suitable, with a note on a higher risk of overdiagnosis and overtreatment"]])
    * insert LocalAnswer(MiHUB_CS_Screening_MedicalSuitability, not-suitable, [["Nicht geeignet"]], [["Not suitable"]])
  * item[+]
    * insert QuestionnaireItem(health.findings, text, [["Vorerkrankungen und Befunde, auf denen die Beurteilung beruht"]], [["Previous diseases and findings the assessment is based on"]])

// Information and decision of the person
* item[+]
  * insert QuestionnaireItem(information, group, [["Information und Entscheidung"]], [["Information and decision"]])
  * item[+]
    * insert QuestionnaireItem(information.consultation, dateTime, [["Zeitpunkt des Informationsgesprächs"]], [["Time of the information consultation"]])
    * insert ScreeningElement(screeningInformationConsultation)
  * item[+]
    * insert QuestionnaireItem(information.leaflet, dateTime, [["Zeitpunkt, zu dem die Versicherteninformation übergeben wurde"]], [["Time the information for insured persons was handed over"]])
    * insert ScreeningElement(patientInformationLeafletProvided)
  * item[+]
    * insert QuestionnaireItem(information.cessation, choice, [["Information und Angebot zur Tabakentwöhnung"]], [["Information on and offer of smoking cessation"]])
    * repeats = true
    * insert ScreeningElement(tobaccoCessationOfferScreening)
    * insert LocalAnswer(MiHUB_CS_Screening_CessationOffer, informiert, [["Über Tabakentwöhnung informiert"]], [["Informed about smoking cessation"]])
    * insert LocalAnswer(MiHUB_CS_Screening_CessationOffer, angenommen, [["Angebot angenommen"]], [["Offer accepted"]])
    * insert LocalAnswer(MiHUB_CS_Screening_CessationOffer, abgelehnt, [["Angebot abgelehnt"]], [["Offer declined"]])
    * insert LocalAnswer(MiHUB_CS_Screening_CessationOffer, spaeter, [["Entscheidung später"]], [["Decision later"]])
  * item[+]
    * insert QuestionnaireItem(information.decision, choice, [["Möchte die Person an der Früherkennung teilnehmen?"]], [["Does the person want to take part in the screening?"]])
    * insert ScreeningElement(participationDecision)
    * insert LocalAnswer(MiHUB_CS_Screening_ParticipationDecision, angenommen, [["Teilnahme"]], [["Participation"]])
    * insert LocalAnswer(MiHUB_CS_Screening_ParticipationDecision, abgelehnt, [["Keine Teilnahme"]], [["No participation"]])
    * insert LocalAnswer(MiHUB_CS_Screening_ParticipationDecision, unentschieden, [["Noch unentschieden (Bedenkzeit)"]], [["Still undecided (time to think)"]])
  * item[+]
    * insert QuestionnaireItem(information.result-consent, boolean, [["Willigt die Person ein, dass die Radiologie den Befundbericht auch an diese Praxis schickt?"]], [["Does the person agree that the radiology also sends the report of the findings to this practice?"]])
    * insert ScreeningElement(resultTransmissionConsentReferrer)
    * enableWhen[+].question = "information.decision"
    * enableWhen[=].operator = #=
    * enableWhen[=].answerCoding = MiHUB_CS_Screening_ParticipationDecision#angenommen "Teilnahme"

// Result, stated by the physician. The texts give the conditions of LuKrFrühErkV
// section 2 and KFE-RL section 38 (3).
* item[+]
  * insert QuestionnaireItem(result, group, [["Ergebnis der Prüfung"]], [["Result of the check"]])
  * item[+]
    * insert QuestionnaireItem(result.note, display, [["Der Bogen berechnet nur Rauchdauer und Packungsjahre. Ob eine Voraussetzung erfüllt ist, entscheidet die Ärztin oder der Arzt."]], [["The questionnaire only calculates the duration of smoking and the pack-years. The physician decides whether a condition is met."]])
  * item[+]
    * insert QuestionnaireItem(result.age, choice, [["50. Lebensjahr vollendet und 76. Lebensjahr noch nicht vollendet"]], [["50th year of life completed and 76th year of life not yet completed"]])
    * insert ScreeningElement(eligibilityCheckResult)
    * insert EligibilityResultAnswers
  * item[+]
    * insert QuestionnaireItem(result.duration, choice, [["Mindestens 25 anrechenbare Jahre Zigarettenrauchen"]], [["At least 25 creditable years of cigarette smoking"]])
    * insert ScreeningElement(eligibilityCheckResult)
    * insert EligibilityResultAnswers
  * item[+]
    * insert QuestionnaireItem(result.pack-years, choice, [["Mindestens 15 Packungsjahre"]], [["At least 15 pack-years"]])
    * insert ScreeningElement(eligibilityCheckResult)
    * insert EligibilityResultAnswers
  * item[+]
    * insert QuestionnaireItem(result.ct-interval, choice, [["Letzte geeignete CT der Lunge mindestens zwölf Monate her oder letzter Befund kontrollbedürftig"]], [["Last suitable CT of the lung at least twelve months ago or last finding in need of control"]])
    * insert ScreeningElement(eligibilityCheckResult)
    * insert EligibilityResultAnswers
  * item[+]
    * insert QuestionnaireItem(result.suitability, choice, [["Medizinisches Eignungsprofil liegt vor"]], [["Medical suitability profile is available"]])
    * insert ScreeningElement(eligibilityCheckResult)
    * insert EligibilityResultAnswers
  * item[+]
    * insert QuestionnaireItem(result.information, choice, [["Mündlich und in Textform informiert"]], [["Informed orally and in text form"]])
    * insert ScreeningElement(eligibilityCheckResult)
    * insert EligibilityResultAnswers
  * item[+]
    * insert QuestionnaireItem(result.no-suspicion, choice, [["Kein konkreter Verdacht auf Lungenkrebs, keine Behandlung oder Nachbehandlung deswegen"]], [["No concrete suspicion of lung cancer, no treatment or aftercare because of it"]])
    * insert ScreeningElement(eligibilityCheckResult)
    * insert EligibilityResultAnswers
  * item[+]
    * insert QuestionnaireItem(result.overall, choice, [["Gesamtergebnis: alle Voraussetzungen"]], [["Overall result: all conditions"]])
    * required = true
    * insert ScreeningElement(eligibilityCheckResult)
    * insert EligibilityResultAnswers
