Diese Seite beschreibt die logischen Modelle des Leitfadens. Ein logisches Modell zeigt die fachlichen Datenelemente unabhängig von der Abbildung auf FHIR-Ressourcen.

Die Modelle werden aus dem [Katalog der Datenelemente Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements) erzeugt. Grundlage ist der [Stand vom 26. Dezember 2026](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements/commit/5a1c64c128417afecfe3d8ef355b8d533964b5bf). Er folgt auf die Fassung v0.3.0-rc.1 und ist noch nicht als Fassung veröffentlicht. Alle Datenelemente sind Autorenentwürfe und nicht klinisch geprüft.

| Logisches Modell | Datenelemente |
| --- | --- |
| [Datenelemente der Nachsorge](StructureDefinition-MiHUBAftercareDataElements.html) | 34 |
| [Datenelemente des Einstiegs](StructureDefinition-MiHUBEntryDataElements.html) | 12 |
| [Datenelemente der Palliativversorgung](StructureDefinition-MiHUBPalliativeDataElements.html) | 20 |
| [Datenelemente der hausärztlichen Versorgung](StructureDefinition-MiHUBPrimaryCareDataElements.html) | 38 |
| [Datenelemente der Früherkennung](StructureDefinition-MiHUBScreeningDataElements.html) | 51 |
| [Datenelemente der Verlaufskontrolle unter Therapie](StructureDefinition-MiHUBTreatmentDataElements.html) | 20 |

### Zuordnung zu anderen Spezifikationen

Die Modelle nennen je Datenelement die verwandte Stelle in europäischen Spezifikationen, in Onkologie-Profilen und in Modulen des MII-Kerndatensatzes. Die Zuordnung steht im Reiter „Mappings“ jedes Modells. Über die Kontrollkästchen oberhalb der Tabelle lassen sich einzelne Spezifikationen ausblenden. Sie ist vorläufig, nicht fachlich geprüft und behauptet keine Gleichheit. Gilt ein Eintrag nur für einen Teil des Datenelements oder nur unter einer Bedingung, steht das als Anmerkung dabei. Anmerkungen gibt es bisher für die Module Bildgebung, Symptom, Patient-Reported Outcomes, Lungenfunktion und Dokument des MII-Kerndatensatzes.

| Spezifikation | Zugeordnete Datenelemente von 175 | Quelle der Zuordnung |
| --- | --- | --- |
| EHDS | 139 | dieser Leitfaden |
| HL7 Europe Imaging Report | 17 | Katalog der Datenelemente |
| HL7 Europe Common Cancer Model | 15 | dieser Leitfaden |
| International Patient Summary | 16 | Katalog der Datenelemente |
| MII Onkologie | 27 | Katalog der Datenelemente |
| MII Bildgebung | 36 | Katalog der Datenelemente |
| MII Symptom | 4 | Katalog der Datenelemente |
| MII Patient-Reported Outcomes | 11 | Katalog der Datenelemente |
| MII Lungenfunktion | 3 | Katalog der Datenelemente |
| MII Dokument | 11 | Katalog der Datenelemente |
| mCODE | 15 | Katalog der Datenelemente |

