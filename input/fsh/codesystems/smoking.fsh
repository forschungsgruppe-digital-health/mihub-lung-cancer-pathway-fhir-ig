// Methods of the element packYearsCalculated of the catalogue of data elements,
// v0.3.0-rc.1. The catalogue found no standard code for them and keeps them as
// text. The guide defines codes, so that a system can tell a value calculated
// by the rule of the regulation from an estimate.
CodeSystem: MiHUB_CS_Smoking_PackYearsMethod
Id: mihub-cs-smoking-pack-years-method
Title: "Rechenweg der Packungsjahre"
Description: "Rechenwege, mit denen Packungsjahre ermittelt werden. Quelle ist das Datenelement packYearsCalculated des Katalogs der Datenelemente Lungenkrebs."
* insert Publisher
* insert Translation(^title, en, "Method of calculating pack-years")
* insert Translation(^description, en, [["Methods used to determine pack-years. The source is the data element packYearsCalculated of the catalogue of lung cancer data elements."]])
* ^status = #draft
* ^experimental = true
* ^caseSensitive = true
* #yearly "Jahrweise Berechnung" "Für jedes Rauchjahr wird die durchschnittliche Zahl der Zigaretten pro Tag durch 20 geteilt. Die Jahreswerte werden addiert. Konsum vor einer vollständigen Unterbrechung zählt nur, wenn sie weniger als zehn Jahre dauerte (LuKrFrühErkV § 1 Abs. 2)."
* #simple-estimate "Einfache Schätzung" "Packungen pro Tag mal Raucherjahre. Eine Packung entspricht 20 Zigaretten."
* #self-estimate "Selbstschätzung" "Die Person hat ihre Packungsjahre selbst geschätzt."
* insert ConceptTranslation(#yearly, "Calculation year by year", [["For each year of smoking the average number of cigarettes per day is divided by 20. The values of the years are added up. Consumption before a complete interruption counts only when the interruption lasted less than ten years (LuKrFrühErkV section 1 paragraph 2)."]])
* insert ConceptTranslation(#simple-estimate, "Simple estimate", "Packs per day times years of smoking. One pack is 20 cigarettes.")
* insert ConceptTranslation(#self-estimate, "Self-estimate", "The person estimated the pack-years.")

RuleSet: ConceptTranslation(code, display, definition)
* {code} ^designation[+].language = #en
* {code} ^designation[=].value = {display}
* {code} ^definition.extension[+].url = "http://hl7.org/fhir/StructureDefinition/translation"
* {code} ^definition.extension[=].extension[+].url = "lang"
* {code} ^definition.extension[=].extension[=].valueCode = #en
* {code} ^definition.extension[=].extension[+].url = "content"
* {code} ^definition.extension[=].extension[=].valueString = {definition}
