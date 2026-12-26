// One value set per code system of answers, and the groups of the basic laboratory
// tests.

ValueSet: MiHUB_VS_Entry_Route
Id: mihub-vs-entry-route
Title: "Auswahl zum Zugangsweg"
Description: "Alle Codes des CodeSystems MiHUB_CS_Entry_Route."
* insert DraftArtifact([["Selection for the entry route"]], [["All codes of the CodeSystem MiHUB_CS_Entry_Route."]])
* include codes from system MiHUB_CS_Entry_Route

ValueSet: MiHUB_VS_Entry_FamilyHistory
Id: mihub-vs-entry-family-history
Title: "Auswahl zur Familienanamnese"
Description: "Alle Codes des CodeSystems MiHUB_CS_Entry_FamilyHistory."
* insert DraftArtifact([["Selection for the family history"]], [["All codes of the CodeSystem MiHUB_CS_Entry_FamilyHistory."]])
* include codes from system MiHUB_CS_Entry_FamilyHistory

ValueSet: MiHUB_VS_Entry_Outcome
Id: mihub-vs-entry-outcome
Title: "Auswahl zum Ergebnis der ambulanten Abklärung"
Description: "Alle Codes des CodeSystems MiHUB_CS_Entry_Outcome."
* insert DraftArtifact([["Selection for the outcome of the outpatient work-up"]], [["All codes of the CodeSystem MiHUB_CS_Entry_Outcome."]])
* include codes from system MiHUB_CS_Entry_Outcome

// LOINC codes that the catalogue names for baselineLaboratoryPanel, checked on
// 2026-12-26 on tx.fhir.org against LOINC 2.83. LDH is a single value and no panel.
ValueSet: MiHUB_VS_Entry_LaboratoryGroup
Id: mihub-vs-entry-laboratory-group
Title: "Auswahl der Laborgruppen des Basislabors"
Description: "Laborgruppen, die der Katalog der Datenelemente Lungenkrebs für das Basislabor nennt. Die Liste dient als Beispiel, weil die Quellen die Zusammensetzung nicht festlegen."
* insert DraftArtifact([["Selection of the groups of the basic laboratory tests"]], [["Groups of laboratory tests that the catalogue of lung cancer data elements names for the basic laboratory tests. The list serves as an example, because the sources do not define the composition."]])
* insert LoincLicense
* $loinc#57021-8 "CBC W Auto Differential panel - Blood"
* $loinc#24326-1 "Electrolytes 1998 panel - Serum or Plasma"
* $loinc#24325-3 "Hepatic function 2000 panel - Serum or Plasma"
* $loinc#24362-6 "Renal function 2000 panel - Serum or Plasma"
* $loinc#34529-8 "PT and aPTT panel - Platelet poor plasma by Coagulation assay"
* $loinc#14804-9 "Lactate dehydrogenase [Enzymatic activity/volume] in Serum or Plasma by Lactate to pyruvate reaction"
