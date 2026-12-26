Das Modul **Früherkennung** (Kürzel `screening`) ist ein Entwurf. Es enthält den Ablauf des Teilpfads mit seinen Aktivitäten. Profile gibt es bisher nur für die Angaben zum Rauchen, siehe [Modul Raucheranamnese](module-smoking.html).

| | |
| --- | --- |
| Kürzel in Kennungen | `screening`, zum Beispiel `mihub-pr-screening-<name>` |
| Quelle | BPMN-Modell [`lung-cancer-screening-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-screening-pathway.bpmn) des Patientenpfads, Stand v0.7.0-rc.3 |
| Umfang | Aufforderung zur Lungenkrebs-Früherkennung oder eigenes Interesse bis Ende des Screenings oder Überweisung zur weiteren Behandlung. |
| Status der Artefakte | `draft` |
| Geplanter Status in Version 1.0.0 | Teil 1 verbindlich |

### Artefakte

| Artefakt | Art | Inhalt |
| --- | --- | --- |
| [Ablauf der Früherkennung](PlanDefinition-mihub-pd-screening-workflow.html) | Ablaufdefinition | Alle 28 Aufgaben des BPMN-Modells in 27 Schritten. Die gemeinsame Beurteilung steht im Modell zweimal und hier einmal. Jeder Schritt verweist auf seine Aktivitätsdefinition. |
| [Datenelemente der Früherkennung](StructureDefinition-MiHUBScreeningDataElements.html) | Logisches Modell | 51 Datenelemente der Phase `screening` aus dem [Katalog der Datenelemente Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements), Stand v0.3.0-rc.1. Das Modell wird aus dem Katalog erzeugt und enthält Name, Bezeichnung, Definition, Datentyp und Kardinalität. Codes sind noch nicht übernommen. |

Alle Datenelemente sind Autorenentwürfe und nicht klinisch geprüft.

### Ablauf

Schritte, Beteiligte und Reihenfolge stammen aus dem BPMN-Modell. Die Spalte „Folgt auf“ nennt die Nummern der Schritte davor. Eingaben und Ausgaben sind Datenelemente des Katalogs. Ein Test vergleicht den Ablauf bei jeder Änderung mit dem Modell. Die Richtung der Daten, die Bedingungen und die Quellen haben die Autoren zugeordnet. Eine fachliche Prüfung steht aus.

{% include steps-screening-de.md %}

Zwei Fristen sind maschinenlesbar. Der Schritt der Niedrigdosis-CT wiederholt sich alle 12 Monate (KFE-RL, § 38 Abs. 1). Zwischen der CT und der Rückmeldung liegen höchstens 14 Tage. Das ist eine Soll-Vorschrift (KFE-RL, Paragraf 42 Abs. 2).

### Offene Punkte

- Sieben Datenelemente haben im Katalog keine Stelle im Modell: Entscheidungshilfe der Versicherteninformation, Einwilligung in zentrale Speicherung, Registerabgleich und Forschung, Teilnahme an der Früherkennung (Episode), interdisziplinäre Fallkonferenz, invasive Abklärungsmaßnahme, Ergebnis der Abklärung und Rückmeldung der Teilnehmenden.
- Der Strukturierte Befundbericht ist eine Eingabe der Rückmeldung. Keine Aufgabe des Modells erstellt ihn.
- Für die Bilddaten hat der Katalog kein Datenelement. Die Befundungen haben deshalb keine Eingabe.
- Für „Termin und Ergebnis dokumentieren“ nennt der Katalog kein Datenelement.

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
