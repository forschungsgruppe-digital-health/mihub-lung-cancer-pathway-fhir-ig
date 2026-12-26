// Codes of the module entry. The catalogue of data elements found no standard code
// for most of them. For four of them it names a code of SNOMED CT that is not in
// terminology/snomed-gps-allowlist.txt yet: initialClinicalEvaluation, both codes of
// MiHUB_CS_Entry_FamilyHistory, "emergency-admission" and
// "discharged-from-follow-up". A code of this guide stands in for it. All codes are
// provisional and not reviewed clinically.

CodeSystem: MiHUB_CS_Entry_DataElement
Id: mihub-cs-entry-data-element
Title: "Angaben des Einstiegs ohne Standardcode"
Description: "Codes für Angaben des Einstiegs, für die noch kein geprüfter Standardcode vorliegt. Der Code ist der Name des Datenelements im Katalog der Datenelemente Lungenkrebs."
* insert DraftArtifact([["Items of the initial entry without a standard code"]], [["Codes for items of the initial entry without a checked standard code. The code is the name of the data element in the catalogue of lung cancer data elements."]])
* ^caseSensitive = true
* #pathwayEntryRoute "Zugangsweg in den Lungenkrebs-Pfad" "Weg, auf dem der Verdacht auf ein Lungenkarzinom entstanden ist."
* #initialClinicalEvaluation "Klinische Erstevaluation" "Anamnese und körperliche Untersuchung bei der ersten Vorstellung mit Verdacht auf Lungenkarzinom, mit Datum und Befund."
* #initialEntryOutcome "Ergebnis der ambulanten Verdachtsabklärung" "Ergebnis, mit dem die ambulante Abklärung eines Lungenkrebsverdachts endet oder in eine Kontrolle übergeht."
* insert ConceptTranslation(#pathwayEntryRoute, [["Route into the lung cancer pathway"]], [["Way in which the suspicion of lung cancer arose."]])
* insert ConceptTranslation(#initialClinicalEvaluation, [["Initial clinical evaluation"]], [["Medical history and physical examination at the first presentation with a suspicion of lung cancer, with date and finding."]])
* insert ConceptTranslation(#initialEntryOutcome, [["Outcome of the outpatient work-up"]], [["Outcome with which the outpatient work-up of a suspicion of lung cancer ends or changes into a follow-up."]])

CodeSystem: MiHUB_CS_Entry_Route
Id: mihub-cs-entry-route
Title: "Zugangswege in den Lungenkrebs-Pfad"
Description: "Antworten zum Datenelement pathwayEntryRoute des Katalogs der Datenelemente Lungenkrebs."
* insert DraftArtifact([["Routes into the lung cancer pathway"]], [["Answers for the data element pathwayEntryRoute of the catalogue of lung cancer data elements."]])
* ^caseSensitive = true
* #symptoms-via-practice "Symptome, Vorstellung in der Praxis" "Die Person hat Beschwerden und stellt sich in einer Praxis vor."
* #emergency-presentation "Notfall" "Der Verdacht entsteht bei der Vorstellung als Notfall."
* #incidental-finding "Zufallsbefund" "Eine Bildgebung aus einem anderen Grund war auffällig."
* #early-detection "Früherkennung" "Eine Untersuchung im Programm der Lungenkrebs-Früherkennung war auffällig."
* #diagnosis-confirmed-elsewhere "Andernorts gesicherte Diagnose" "Die Diagnose wurde bereits an anderer Stelle gesichert."
* insert ConceptTranslation(#symptoms-via-practice, [["Symptoms, presentation in a practice"]], [["The person has symptoms and presents in a practice."]])
* insert ConceptTranslation(#emergency-presentation, [["Emergency"]], [["The suspicion arises when the person presents as an emergency."]])
* insert ConceptTranslation(#incidental-finding, [["Incidental finding"]], [["Imaging for another reason showed an abnormality."]])
* insert ConceptTranslation(#early-detection, [["Screening"]], [["An examination in the lung cancer screening programme showed an abnormality."]])
* insert ConceptTranslation(#diagnosis-confirmed-elsewhere, [["Diagnosis confirmed elsewhere"]], [["The diagnosis was already confirmed at another place."]])

CodeSystem: MiHUB_CS_Entry_FamilyHistory
Id: mihub-cs-entry-family-history
Title: "Aussagen zur Familienanamnese"
Description: "Antworten zum Datenelement familyHistoryOfCancer des Katalogs der Datenelemente Lungenkrebs, die für die ganze Familie gelten."
* insert DraftArtifact([["Statements on the family history"]], [["Answers for the data element familyHistoryOfCancer of the catalogue of lung cancer data elements that hold for the whole family."]])
* ^caseSensitive = true
* #no-known-cancer "Keine Krebserkrankung in der Familie bekannt" "Der Person ist keine Krebserkrankung bei Verwandten bekannt."
* #unknown "Familienanamnese unbekannt" "Die Person weiß nichts über Krebserkrankungen in ihrer Familie."
* insert ConceptTranslation(#no-known-cancer, [["No cancer known in the family"]], [["The person knows of no cancer among relatives."]])
* insert ConceptTranslation(#unknown, [["Family history unknown"]], [["The person knows nothing about cancer in the family."]])

CodeSystem: MiHUB_CS_Entry_Outcome
Id: mihub-cs-entry-outcome
Title: "Ergebnisse der ambulanten Verdachtsabklärung"
Description: "Antworten zum Datenelement initialEntryOutcome des Katalogs der Datenelemente Lungenkrebs."
* insert DraftArtifact([["Outcomes of the outpatient work-up"]], [["Answers for the data element initialEntryOutcome of the catalogue of lung cancer data elements."]])
* ^caseSensitive = true
* #referral-to-pulmonology-or-centre "Überweisung an Pneumologie oder Zentrum" "Die weitere Abklärung übernimmt die Pneumologie oder ein Zentrum."
* #emergency-admission "Akuteinweisung" "Die Person wird akut in ein Krankenhaus eingewiesen."
* #ct-follow-up "CT-Verlaufskontrolle" "Der Befund wird mit einer weiteren CT kontrolliert."
* #no-further-workup-needed "Keine weitere Abklärung nötig" "Der Befund braucht keine weitere Abklärung."
* #no-workup-general-condition "Keine Abklärung wegen des Allgemeinzustands" "Der Allgemeinzustand lässt eine Abklärung oder Therapie nicht zu."
* #workup-declined "Abklärung abgelehnt" "Die Person lehnt die weitere Abklärung ab."
* #discharged-from-follow-up "Entlassung aus der Kontrolle" "Die CT-Verlaufskontrollen sind beendet."
* insert ConceptTranslation(#referral-to-pulmonology-or-centre, [["Referral to pulmonology or a centre"]], [["Pulmonology or a centre takes over the further work-up."]])
* insert ConceptTranslation(#emergency-admission, [["Emergency admission"]], [["The person is admitted to a hospital as an emergency."]])
* insert ConceptTranslation(#ct-follow-up, [["Follow-up CT"]], [["The finding is followed up with a further CT."]])
* insert ConceptTranslation(#no-further-workup-needed, [["No further work-up needed"]], [["The finding needs no further work-up."]])
* insert ConceptTranslation(#no-workup-general-condition, [["No work-up because of the general condition"]], [["The general condition does not allow a work-up or a therapy."]])
* insert ConceptTranslation(#workup-declined, [["Work-up declined"]], [["The person declines the further work-up."]])
* insert ConceptTranslation(#discharged-from-follow-up, [["Discharge from the follow-up"]], [["The follow-up CTs have ended."]])
