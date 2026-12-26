Das Modul **Einstieg** (Kürzel `entry`) ist ein Entwurf. Es enthält den Ablauf des Teilpfads mit seinen Aktivitäten und [Profile](#profile) für neun der zwölf Datenelemente. Profile für Röntgen, CT und das Ergebnis der ersten Bildgebung fehlen noch.

| | |
| --- | --- |
| Kürzel in Kennungen | `entry`, zum Beispiel `mihub-pr-entry-<name>` |
| Quelle | BPMN-Modell [`lung-cancer-initial-entry-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-initial-entry-pathway.bpmn) des Patientenpfads, Stand v0.7.0-rc.3 |
| Umfang | Symptome bemerkt oder Zufallsbefund erhalten bis Verweis ins klinische Setting oder Abschluss der Abklärung. |
| Status der Artefakte | `draft` |
| Geplanter Status in Version 1.0.0 | verbindlich, wenn das Modell abgenommen ist |

### Artefakte

| Artefakt | Art | Inhalt |
| --- | --- | --- |
| [Ablauf des Einstiegs](PlanDefinition-mihub-pd-entry-workflow.html) | Ablaufdefinition | Alle 23 Aufgaben des BPMN-Modells als Schritte. Jeder Schritt verweist auf seine Aktivitätsdefinition. |
| [Datenelemente des Einstiegs](StructureDefinition-MiHUBEntryDataElements.html) | Logisches Modell | 12 Datenelemente der Phase `initialentry` aus dem [Katalog der Datenelemente Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). Den Stand nennt die Seite [Logische Modelle](logical-models.html). Das Modell wird aus dem Katalog erzeugt und enthält Name, Bezeichnung, Definition, Datentyp und Kardinalität. Codes sind noch nicht übernommen. |

Alle Datenelemente sind Autorenentwürfe und nicht klinisch geprüft.

### Ablauf

Schritte, Verzweigungen, Beteiligte und Reihenfolge stammen aus dem BPMN-Modell. Ein Test vergleicht den Ablauf bei jeder Änderung mit dem Modell. Die Spalte „Folgt auf“ nennt die Nummern der Schritte und Verzweigungen davor. Die Seite [Pfadrahmen](module-pathway.html#reihenfolge-und-verzweigungen) erklärt, wie Verzweigungen zu lesen sind. Eingaben und Ausgaben sind Datenelemente des Katalogs. Wie sie zugeordnet sind, steht auf der Seite [Pfadrahmen](module-pathway.html#eingaben-und-ausgaben). Die Bedingungen und die Richtung der Daten hat die KI vorgeschlagen. Eine fachliche Prüfung steht aus.

{% include steps-entry-de.md %}

### Leitlinien und Rechtsgrundlagen

Die Tabelle nennt je Schritt die Stellen, die das BPMN-Modell angibt, und weitere, die der Abgleich mit der Quelle vorschlägt. Fassungen und Vorgehen stehen auf der Seite [Pfadrahmen](module-pathway.html#leitlinien-und-rechtsgrundlagen). Eine fachliche Prüfung steht aus.

{% include sources-entry-de.md %}

Beim Abgleich ist aufgefallen:

- Für einen Rundherd empfiehlt die S3-Leitlinie CT-Kontrollen ab 5 mm bis unter 8 mm (6.33) und die pathologische Klärung über 8 mm (6.42). Genau 8 mm nennt sie nicht. Das Modell beginnt die Klärung bei 8 mm.
- Das Modell unterscheidet subsolide Rundherde nicht (6.38 bis 6.40). Eine PET-CT bei einem Malignitätsrisiko über 10 Prozent (6.41) hat keinen eigenen Schritt.
- Den Weg zur Operation oder Strahlentherapie ohne vorherige Biopsie (6.43, 6.44) zeigt das Modell nicht.

### Profile

Die Profile decken die Angaben von der Erstvorstellung über das Basislabor bis zum Ergebnis der Abklärung ab. Die Beispiele beschreiben eine [synthetische Person](Patient-mihub-exa-entry-patient.html), die sich mit Husten vorstellt.

| Datenelement | Profil | Beispiel |
| --- | --- | --- |
| `pathwayEntryRoute` | [Zugangsweg in den Lungenkrebs-Pfad](StructureDefinition-mihub-pr-entry-route.html) | [Observation](Observation-mihub-exa-entry-route.html) |
| `presentingSymptom` | [Symptom bei der Erstvorstellung](StructureDefinition-mihub-pr-entry-presenting-symptom.html) | [Observation](Observation-mihub-exa-entry-symptom-cough.html) |
| `initialClinicalEvaluation` | [Klinische Erstevaluation](StructureDefinition-mihub-pr-entry-clinical-evaluation.html) | [Observation](Observation-mihub-exa-entry-clinical-evaluation.html) |
| `ecogPerformanceStatusInitialEntry` | [ECOG-Status bei der Erstvorstellung](StructureDefinition-mihub-pr-entry-ecog-status.html) | [Observation](Observation-mihub-exa-entry-ecog-1.html) |
| `familyHistoryOfCancer` | [Krebserkrankung in der Familie](StructureDefinition-mihub-pr-entry-family-member-cancer.html) | [FamilyMemberHistory](FamilyMemberHistory-mihub-exa-entry-family-member-father.html) |
| `familyHistoryOfCancer` | [Aussage zur Familienanamnese](StructureDefinition-mihub-pr-entry-family-history.html) | [Observation](Observation-mihub-exa-entry-family-history-unknown.html) |
| `occupationalHistory` | [Arbeitsanamnese](StructureDefinition-mihub-pr-entry-occupational-history.html) | [Observation](Observation-mihub-exa-entry-occupational-history.html) |
| `occupationalCarcinogenExposure` | [Berufliche Belastung mit einem Lungenkarzinogen](StructureDefinition-mihub-pr-entry-carcinogen-exposure.html) | [Observation](Observation-mihub-exa-entry-carcinogen-asbestos.html) |
| `baselineLaboratoryPanel` | [Basislabor bei Erstdiagnostik](StructureDefinition-mihub-pr-entry-laboratory-report.html) | [DiagnosticReport](DiagnosticReport-mihub-exa-entry-laboratory-report.html) |
| `initialEntryOutcome` | [Ergebnis der ambulanten Verdachtsabklärung](StructureDefinition-mihub-pr-entry-outcome.html) | [Observation](Observation-mihub-exa-entry-outcome-referral.html) |

- Eine Erkrankung einer verwandten Person und eine Aussage zur ganzen Familie haben zwei Profile, weil `FamilyMemberHistory` immer einen Verwandtschaftsgrad verlangt. Name, Geburts- und Sterbedatum der verwandten Person sind ausgeschlossen. Auch Textfelder dürfen diese Angaben nicht enthalten.
- Das Basislabor leitet von ISiK 6.0.0 ab. Der Befund verweist je Laborgruppe auf eine Untersuchung nach `ISiKLaboruntersuchung` und diese auf ihre Einzelwerte. Welche Gruppen der Katalog nennt, steht in der [Auswahl der Laborgruppen](ValueSet-mihub-vs-entry-laboratory-group.html). Der Laborbefund des MII-Kerndatensatzes 2027.0.1 ist genauso aufgebaut, verlangt aber zusätzlich den Auftrag, den Zeitpunkt der Freigabe und den Herausgeber der Befundnummer.
- Eine Angabe nach dem Profil für Symptome erfüllt auch das Profil `finding-observation` des MII-Moduls Symptom 2027.0.0. Dieses Profil stellt keine weiteren Anforderungen.

### Offene Punkte

- Symptome, Untersuchungsbefunde, Tumorarten und Arbeitsstoffe sind Text. Der Katalog nennt dafür Codes aus SNOMED CT. Sie kommen in den Leitfaden, sobald sie gegen die Ausgabe 2026 des Global Patient Set geprüft sind. Bis dahin stehen auch für die klinische Erstevaluation, die Aussagen zur Familie, die Akuteinweisung und die Entlassung aus der Kontrolle eigene Codes.
- Der ECOG-Status trägt den LOINC-Code 89262-0 aus dem Katalog und eine Zahl als Wert. LOINC führt diesen Code als Einstufung und hat für die Zahl den Code 89247-1, den auch mCODE nutzt. Das MII-Modul Onkologie verlangt einen kodierten Wert. Der Katalog muss entscheiden, was gilt.
- Die Profile für Röntgen, CT und das Ergebnis der ersten Bildgebung warten auf das MII-Modul Bildgebung 2027.0.0. Es lässt sich noch nicht einbinden, weil zwei Pakete fehlen.
- Der Beginn der Beschwerden steht als Text in `note`. Ob er ein eigenes Feld braucht, ist im Katalog offen.
- Der Katalog hat noch keinen Wert für einen unbekannten Zugangsweg und keinen für „keine berufliche Belastung bekannt“.
- Für Angaben zu Verwandten und zum Beruf führt der Katalog als offen, auf welcher Rechtsgrundlage sie erhoben werden und wer sie lesen darf.
- Für die Rückmeldung an die Praxis und für die Empfehlung an Pneumologie oder Zentrum hat der Katalog kein eigenes Dokument. Die Schritte nennen ersatzweise den Befund und die Empfehlung zum weiteren Vorgehen.
- Der Weg über die Notaufnahme endet im Modell ohne weitere Aufgabe.

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
