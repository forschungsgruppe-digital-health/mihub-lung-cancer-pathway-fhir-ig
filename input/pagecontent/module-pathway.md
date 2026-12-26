Das Modul **Pfadrahmen** (Kürzel `pathway`) ist ein Entwurf.

| | |
| --- | --- |
| Kürzel in Kennungen | `pathway`, zum Beispiel `mihub-pr-pathway-<name>` |
| Quelle | BPMN-Modell [`lung-cancer-overarching-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-overarching-pathway.bpmn) des Patientenpfads, Stand v0.7.0-rc.3 |
| Umfang | Zugang zur Versorgung bis Ende der Versorgung, kein Lungenkarzinom, Screeningzyklus beendet oder keine Teilnahme. |
| Status der Artefakte | `draft` |
| Geplanter Status in Version 1.0.0 | verbindlich, wenn das Modell abgenommen ist |

### Artefakte

| Artefakt | Art | Inhalt |
| --- | --- | --- |
| [Pfaddefinition](StructureDefinition-mihub-pr-pathway-pathway-definition.html) | Profil auf `PlanDefinition` | Pfad als Liste seiner Teilpfade, ohne Reihenfolge |
| [Ablaufdefinition](StructureDefinition-mihub-pr-pathway-workflow-definition.html) | Profil auf `PlanDefinition` | Schritte eines Pfads oder Teilpfads mit Reihenfolge, Beteiligten, Fristen, Eingaben, Ausgaben und Quellen |
| [Aktivitätsdefinition](StructureDefinition-mihub-pr-pathway-activity-definition.html) | Profil auf `ActivityDefinition` | Einzelne Aktivität des Pfads |
| [Datenelement](StructureDefinition-mihub-ext-pathway-data-element.html) | Extension auf `DataRequirement` | Verweis einer Eingabe oder Ausgabe auf ein Element der logischen Modelle |
| [Pfadinstanz](StructureDefinition-mihub-pr-pathway-care-plan.html) | Profil auf `CarePlan` | Pfad einer Person |
| [Pfadaufgabe](StructureDefinition-mihub-pr-pathway-task.html) | Profil auf `Task` | Aufgabe im Pfad einer Person |
| [Patientenpfad Lungenkrebs](PlanDefinition-mihub-pd-pathway-lung-cancer.html) | Pfaddefinition | Die acht Teilpfade mit Verweis auf ihren Ablauf |
| [Ablauf des Patientenpfads](PlanDefinition-mihub-pd-pathway-lung-cancer-workflow.html) | Ablaufdefinition | Die 13 Aufgaben des übergreifenden Modells als Schritte |
| [Pfadinstanz](CarePlan-mihub-exa-pathway-care-plan.html) und [Pfadaufgabe](Task-mihub-exa-pathway-task.html) | Beispiele | Synthetisch, eine Person in der Früherkennung |

### Aufbau

Der Pfad, sein Ablauf und seine Aktivitäten sind getrennte Artefakte. Die Trennung folgt CPG-on-FHIR.

1. Die **Pfaddefinition** nennt die Teilpfade und verweist auf ihren Ablauf.
2. Die **Ablaufdefinition** enthält die Schritte. Jeder Schritt trägt in `action.documentation` die Kennung seiner Aufgabe im BPMN-Modell und, soweit bekannt, die Rechtsgrundlage oder Leitlinie.
3. Die **Aktivitätsdefinition** beschreibt, was in einem Schritt zu tun ist. Im Pfad einer Person wird daraus eine [Pfadaufgabe](StructureDefinition-mihub-pr-pathway-task.html).

Die Reihenfolge steht nur in `relatedAction` mit der Beziehung `before-start`. Bedingungen und Rücksprünge stehen als Text in der Beschreibung des Schritts und sind nicht maschinenlesbar.

### Stand der Teilpfade

Der Rahmen umfasst alle Teilpfade des Pfadmodells. Ihre Abläufe sind Entwürfe, auch wenn das Modell abgenommen ist. Die Abnahme gilt dem BPMN-Modell und nicht seiner Umsetzung in FHIR.

| Teilpfad | Schritte | Aktivitätsdefinitionen | Stand des BPMN-Modells |
| --- | --- | --- | --- |
| [Einstieg](module-entry.html) | 23 | ja | abgenommen am 16.11.2026 |
| [Früherkennung](module-screening.html) | 27 | ja | abgenommen am 16.11.2026 |
| [Diagnostik](module-diagnostic.html) | 28 | ja | in Abnahme, Fassung vom 03.12.2026 |
| [Behandlungsplanung](module-planning.html) | 18 | ja | in Abnahme, Fassung vom 03.12.2026 |
| [Behandlung](module-treatment.html) | 22 | ja | in Abnahme, Fassung vom 03.12.2026 |
| [Studieneinschluss](study-inclusion.html) | 67 | nein | aus dem Vorprojekt MiHUBx, keine Abnahme vorgesehen |
| [Nachsorge](module-aftercare.html) | 25 | ja | in Sichtung, noch keine Abnahme, Fassung vom 15.12.2026 |
| [Palliativversorgung](module-palliative.html) | 17 | ja | unfertiger Entwurf ohne Abnahme |

### Übergreifender Ablauf

Schritte, Beteiligte und Reihenfolge stammen aus dem BPMN-Modell. Die Spalte „Folgt auf“ nennt die Nummern der Schritte davor. Eingaben und Ausgaben sind Datenelemente des Katalogs. Sie stehen hier nur, wo das Modell ein passendes Datenobjekt nennt. Ein Test vergleicht den Ablauf bei jeder Änderung mit dem Modell. Die Richtung der Daten, die Bedingungen und die Quellen haben die Autoren zugeordnet. Eine fachliche Prüfung steht aus. Das Modell nennt als Beteiligten nur das Versorgungsnetzwerk, deshalb fehlen die Beteiligten.

{% include steps-pathway-de.md %}

Die Wartezeit auf die Diagnostik von unter zwei Wochen steht als Frist im Ablauf. Sie stammt aus dem Modell.

Folgende Datenobjekte des Modells haben im Katalog kein Datenelement: Behandlungsplan, Strukturierter Versorgungsplan, Empfehlungen des molekularen Tumorboards und Patienteninformationsmaterialien. Beim Nachsorgeplan sagt das Datenelement nur, ob ein Plan vorliegt.

### Bezug zu CPG-on-FHIR und CRMI

Die Profile sind bewusst schlank. Sie übernehmen die Trennung und die meisten Pflichtangaben von CPG-on-FHIR 2.0.0 und die Mindestangaben der teilbaren Profile von CRMI 2.0.0. Sie leiten nicht von ihnen ab, und der Leitfaden hängt von keinem der beiden Pakete ab. Die Zuordnung steht im Reiter „Mappings“ der Profile. Diese Festlegung ist vorläufig.

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
