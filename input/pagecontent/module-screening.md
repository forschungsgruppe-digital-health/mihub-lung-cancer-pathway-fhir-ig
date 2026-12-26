Das Modul **Früherkennung** (Kürzel `screening`) ist ein Entwurf. Es enthält den Ablauf des Teilpfads mit seinen Aktivitäten und einen Erhebungsbogen für die Zulässigkeitsprüfung. Profile gibt es bisher nur für die Angaben zum Rauchen, siehe [Modul Raucheranamnese](module-smoking.html).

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
| [Erhebungsbogen zur Zulässigkeitsprüfung](Questionnaire-mihub-qst-screening-eligibility.html) | Fragebogen nach [SDC 4.0.0](https://hl7.org/fhir/uv/sdc/) | Angaben für vier Schritte der Praxis, mit Berechnung von Rauchdauer und Packungsjahren. Dazu ein [ausgefülltes Beispiel](QuestionnaireResponse-mihub-exa-screening-eligibility-response.html) und fünf CodeSystems für die Antworten. |
| [Datenelemente der Früherkennung](StructureDefinition-MiHUBScreeningDataElements.html) | Logisches Modell | 51 Datenelemente der Phase `screening` aus dem [Katalog der Datenelemente Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements), Stand v0.3.0-rc.1. Das Modell wird aus dem Katalog erzeugt und enthält Name, Bezeichnung, Definition, Datentyp und Kardinalität. Codes sind noch nicht übernommen. |

Alle Datenelemente sind Autorenentwürfe und nicht klinisch geprüft.

### Ablauf

Schritte, Beteiligte und Reihenfolge stammen aus dem BPMN-Modell. Die Spalte „Folgt auf“ nennt die Nummern der Schritte davor. Eingaben und Ausgaben sind Datenelemente des Katalogs. Ein Test vergleicht den Ablauf bei jeder Änderung mit dem Modell. Die Richtung der Daten, die Bedingungen und die Quellen haben die Autoren zugeordnet. Eine fachliche Prüfung steht aus.

{% include steps-screening-de.md %}

Zwei Fristen sind maschinenlesbar. Der Schritt der Niedrigdosis-CT wiederholt sich alle 12 Monate (KFE-RL, § 38 Abs. 1). Zwischen der CT und der Rückmeldung liegen höchstens 14 Tage. Das ist eine Soll-Vorschrift (KFE-RL, Paragraf 42 Abs. 2).

### Erhebungsbogen

Der Bogen gehört zu den Schritten „Zulässigkeitsvoraussetzungen prüfen“, „Aufklärungsgespräch“, „Über Rauchentwöhnungsprogramm aufklären“ und „Einwilligung zur Befundübermittlung einholen“. Jede Frage nach einem Datenelement verweist auf das logische Modell.

| Abschnitt | Wer füllt aus | Inhalt |
| --- | --- | --- |
| Person | System oder Praxis | Geburtsdatum und Datum der Prüfung, beide vorbefüllt |
| Zigarettenrauchen | versicherte Person, die Praxis bestätigt | Raucherstatus, Zeiträume mit Zigaretten pro Tag, Rauchpausen, andere Produkte. Berechnet: Rauchdauer und Packungsjahre |
| Frühere CT der Lunge | Praxis | Datum der letzten geeigneten CT |
| Gesundheit | Praxis | Beschwerden oder Behandlung wegen Lungenkrebs, medizinisches Eignungsprofil |
| Information und Entscheidung | Praxis | Informationsgespräch, Versicherteninformation, Tabakentwöhnung, Teilnahme, Einwilligung in die Übermittlung |
| Ergebnis der Prüfung | Praxis | Je Voraussetzung und insgesamt: erfüllt, nicht erfüllt oder Nachweis unvollständig |

Der Bogen rechnet, er entscheidet nicht. Ob eine Voraussetzung erfüllt ist, trägt die Ärztin oder der Arzt ein.

**So rechnet der Bogen** (LuKrFrühErkV, § 1 Abs. 2 und Paragraf 2 Abs. 1):

- Eine Rauchpause von zehn Jahren oder mehr löscht alles davor. Das gilt auch, wenn die Person seit zehn Jahren oder länger nicht mehr raucht. So legt es der G-BA in den [Tragenden Gründen](https://www.g-ba.de/downloads/40-268-11634/2025-06-18_KFE-RL_Einf-Lungenkrebsfrueherkennung-Niedrigdosis-CT-Raucher_TrG.pdf) aus.
- Kürzere Pausen zählen zur Rauchdauer, wenn die Person danach wieder geraucht hat.
- Packungsjahre sind die Zigaretten pro Tag, geteilt durch 20, mal die Jahre des Zeitraums, addiert über alle Zeiträume.
- Fehlt ein Monat, beginnt ein Zeitraum im Januar und endet im Dezember.
- Die Ergebnisse haben eine Nachkommastelle und werden nie aufgerundet.
- Bei einer Lücke oder Überschneidung der Zeiträume soll das Formular warnen.

### Offene Punkte

- Ob die Zeit seit einem Rauchstopp vor weniger als zehn Jahren zur Rauchdauer zählt, sagen die Quellen nicht. Der Bogen zählt sie nicht mit. Das ist fachlich zu bestätigen.
- Der Stichtag und der Umgang mit angebrochenen Jahren sind in der Verordnung nicht geregelt. Der Bogen rechnet bis zum Monat vor der Prüfung.
- LOINC bietet für die Antworten zum Raucherstatus keine deutsche Übersetzung. Die Anzeige ist deshalb englisch.
- Andere Tabak- und Nikotinprodukte sind Freitext, bis die SNOMED-CT-Codes des Katalogs gegen das Global Patient Set geprüft sind.
- Aus den Antworten entstehen noch keine eigenen Ressourcen. Das folgt mit den Profilen der Datenelemente.
- Sieben Datenelemente haben im Katalog keine Stelle im Modell: Entscheidungshilfe der Versicherteninformation, Einwilligung in zentrale Speicherung, Registerabgleich und Forschung, Teilnahme an der Früherkennung (Episode), interdisziplinäre Fallkonferenz, invasive Abklärungsmaßnahme, Ergebnis der Abklärung und Rückmeldung der Teilnehmenden.
- Der Strukturierte Befundbericht ist eine Eingabe der Rückmeldung. Keine Aufgabe des Modells erstellt ihn.
- Für die Bilddaten hat der Katalog kein Datenelement. Die Befundungen haben deshalb keine Eingabe.
- Für „Termin und Ergebnis dokumentieren“ nennt der Katalog kein Datenelement.

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
