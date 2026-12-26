Das Modul **Nachsorge** (Kürzel `aftercare`) ist ein Entwurf. Es enthält den Ablauf des Teilpfads mit seinen Aktivitäten. Eigene Profile für die Datenelemente fehlen noch.

| | |
| --- | --- |
| Kürzel in Kennungen | `aftercare`, zum Beispiel `mihub-pr-aftercare-<name>` |
| Quelle | BPMN-Modell [`lung-cancer-aftercare-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-aftercare-pathway.bpmn) des Patientenpfads, Stand v0.7.0-rc.3 |
| Umfang | Nach kurativer Therapie bis Abschluss der spezialfachärztlichen Nachsorge, Versorgung Langzeitüberlebender oder Vorstellung in der Tumorkonferenz. |
| Stand des Modells | in Sichtung, noch keine Abnahme, Fassung vom 15.12.2026 |
| Status der Artefakte | `draft` |
| Geplanter Status in Version 1.0.0 | Entwurf. Der Nachsorgeplan ist diesem Modul vorläufig zugeordnet |

### Artefakte

| Artefakt | Art | Inhalt |
| --- | --- | --- |
| [Ablauf der Nachsorge](PlanDefinition-mihub-pd-aftercare-workflow.html) | Ablaufdefinition | Alle 25 Aufgaben des BPMN-Modells als Schritte. Jeder Schritt verweist auf seine Aktivitätsdefinition. |
| [Datenelemente der Nachsorge](StructureDefinition-MiHUBAftercareDataElements.html) | Logisches Modell | 34 Datenelemente der Phase `followup` aus dem [Katalog der Datenelemente Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). Den Stand nennt die Seite [Logische Modelle](logical-models.html). Das Modell wird aus dem Katalog erzeugt und enthält Name, Bezeichnung, Definition, Datentyp und Kardinalität. Codes sind noch nicht übernommen. |

Alle Datenelemente sind Autorenentwürfe und nicht klinisch geprüft.

### Ablauf

Schritte, Beteiligte und Reihenfolge stammen aus dem BPMN-Modell. Die Spalte „Folgt auf“ nennt die Nummern der Schritte davor. Ein Test vergleicht den Ablauf bei jeder Änderung mit dem Modell. Eingaben und Ausgaben stammen aus der Nachsorge und der hausärztlichen Versorgung. Der Katalog ordnet sie keiner Aufgabe dieses Modells zu. Die Zuordnung, die Richtung der Daten, die Bedingungen und die Quellen sind ein Vorschlag, den die KI erstellt hat. Eine fachliche Prüfung steht aus.

{% include steps-aftercare-de.md %}

### Offene Punkte

- Das Modell nennt für die Termine zwei Schemata, eines aus der S3-Leitlinie und eines aus Onkopedia. Der Ablauf verweist auf den Nachsorgeplan und enthält kein Intervall.
- Zum Nachsorgeplan sagt das Datenelement des Katalogs nur, ob ein Plan vorliegt. Ein Profil für den Plan fehlt noch.
- Die Symptomabklärung und die Anforderungen und Verordnungen sind im Modell Unterprozesse. Ihre Aufgaben stehen als eigene Schritte im Ablauf.
- Der Übergang in die Versorgung Langzeitüberlebender ist im Modell ein Endereignis ohne Aufgabe.

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
