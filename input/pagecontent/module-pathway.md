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
| [Ablaufdefinition](StructureDefinition-mihub-pr-pathway-workflow-definition.html) | Profil auf `PlanDefinition` | Schritte und Verzweigungen eines Pfads oder Teilpfads mit Reihenfolge, Beteiligten, Fristen, Eingaben, Ausgaben und Quellen |
| [Aktivitätsdefinition](StructureDefinition-mihub-pr-pathway-activity-definition.html) | Profil auf `ActivityDefinition` | Einzelne Aktivität des Pfads |
| [Datenelement](StructureDefinition-mihub-ext-pathway-data-element.html) | Extension auf `DataRequirement` | Verweis einer Eingabe oder Ausgabe auf ein Element der logischen Modelle |
| [Auswahl der Zweige](ValueSet-mihub-vs-pathway-branch-selection.html) | ValueSet | Welche Zweige einer Verzweigung laufen |
| [Beziehungen im Ablauf](ValueSet-mihub-vs-pathway-step-relationship.html) | ValueSet | Reihenfolge und Nachrichten |
| [Pfadinstanz](StructureDefinition-mihub-pr-pathway-care-plan.html) | Profil auf `CarePlan` | Pfad einer Person |
| [Pfadaufgabe](StructureDefinition-mihub-pr-pathway-task.html) | Profil auf `Task` | Aufgabe im Pfad einer Person |
| [Patientenpfad Lungenkrebs](PlanDefinition-mihub-pd-pathway-lung-cancer.html) | Pfaddefinition | Die acht Teilpfade mit Verweis auf ihren Ablauf |
| [Ablauf des Patientenpfads](PlanDefinition-mihub-pd-pathway-lung-cancer-workflow.html) | Ablaufdefinition | Die 13 Aufgaben und 11 Verzweigungen des übergreifenden Modells |
| [Pfadinstanz](CarePlan-mihub-exa-pathway-care-plan.html) und [Pfadaufgabe](Task-mihub-exa-pathway-task.html) | Beispiele | Synthetisch, eine Person in der Früherkennung |

### Aufbau

Der Pfad, sein Ablauf und seine Aktivitäten sind getrennte Artefakte. Die Trennung folgt CPG-on-FHIR.

1. Die **Pfaddefinition** nennt die Teilpfade und verweist auf ihren Ablauf.
2. Die **Ablaufdefinition** enthält die Schritte und Verzweigungen. Jeder Schritt trägt in `action.documentation` die Kennung seiner Aufgabe im BPMN-Modell und, soweit bekannt, die Rechtsgrundlage oder Leitlinie. Eine Verzweigung trägt dort die Kennung ihres Gateways. Eingaben und Ausgaben stehen in `action.input` und `action.output`.
3. Die **Aktivitätsdefinition** beschreibt, was in einem Schritt zu tun ist. Im Pfad einer Person wird daraus eine [Pfadaufgabe](StructureDefinition-mihub-pr-pathway-task.html).

### Reihenfolge und Verzweigungen

`relatedAction` gibt die Reihenfolge an. Ein Gateway des BPMN-Modells mit mehreren Ausgängen ist im Ablauf eine eigene Aktion, die Verzweigung. Ihre Zweige stehen als Aktionen darin. `selectionBehavior` sagt, ob sie gleichzeitig oder alternativ laufen:

| Gateway im BPMN-Modell | `selectionBehavior` | Welche Zweige laufen |
| --- | --- | --- |
| exklusiv | `exactly-one` | genau einer |
| ereignisbasiert | `exactly-one` | der, dessen Ereignis zuerst eintritt. Das Ereignis steht in `trigger`. |
| parallel | `all` | alle gleichzeitig |
| inklusiv | `one-or-more` | einer oder mehrere |

So ist ein Ablauf zu lesen:

- Nennt eine Aktion mehrere folgende, beginnen alle.
- Folgt eine Aktion auf mehrere, wartet sie auf alle, die im Verlauf erreicht werden. Ein nicht gewählter Zweig hält nichts auf.
- `before-start` führt zur nächsten Aktion. `before-end` steht für eine Nachricht an einen Schritt, der auf anderem Weg beginnt. Sie muss vor seinem Ende eintreffen.
- Ein `trigger` an einem Schritt oder einer Verzweigung nennt das Ereignis, mit dem der Ablauf dort beginnt.
- Die Position einer Aktion in der Liste hat keine Bedeutung.

Bedingungen, Enden und Rücksprünge stehen als Text in den Beschreibungen. Ein System kann deshalb nicht selbst entscheiden, welcher Zweig gilt. Auch ob ein Zweig ohne folgende Aktion endet oder zurückspringt, sagt nur der Text.

In den Tabellen tragen Verzweigungen die Nummern V1, V2 und so weiter. „Ende: … Weiter mit …“ heißt, dass der Ablauf für eine beteiligte Stelle mit einer Nachricht endet und bei einer anderen weitergeht.

### Stand der Teilpfade

Der Rahmen umfasst alle Teilpfade des Pfadmodells. Ihre Abläufe sind Entwürfe, auch wenn das Modell abgenommen ist. Die Abnahme gilt dem BPMN-Modell und nicht seiner Umsetzung in FHIR.

| Teilpfad | Schritte | Verzweigungen | Aktivitätsdefinitionen | Stand des BPMN-Modells |
| --- | --- | --- | --- | --- |
| [Einstieg](module-entry.html) | 23 | 9 | ja | abgenommen am 16.11.2026 |
| [Früherkennung](module-screening.html) | 27 | 9 | ja | abgenommen am 16.11.2026 |
| [Diagnostik](module-diagnostic.html) | 28 | 19 | ja | in Abnahme, Fassung vom 03.12.2026 |
| [Behandlungsplanung](module-planning.html) | 18 | 8 | ja | in Abnahme, Fassung vom 03.12.2026 |
| [Behandlung](module-treatment.html) | 22 | 24 | ja | in Abnahme, Fassung vom 03.12.2026 |
| [Studieneinschluss](study-inclusion.html) | 67 | 22 | nein | aus dem Vorprojekt MiHUBx, keine Abnahme vorgesehen |
| [Nachsorge](module-aftercare.html) | 25 | 17 | ja | in Sichtung, noch keine Abnahme, Fassung vom 15.12.2026 |
| [Palliativversorgung](module-palliative.html) | 17 | 9 | ja | unfertiger Entwurf ohne Abnahme |

### Übergreifender Ablauf

Schritte, Verzweigungen und Reihenfolge stammen aus dem BPMN-Modell. Ein Test vergleicht den Ablauf bei jeder Änderung mit dem Modell. Die Spalte „Folgt auf“ nennt die Nummern der Schritte und Verzweigungen davor. Das Modell nennt als Beteiligten nur das Versorgungsnetzwerk, deshalb fehlen die Beteiligten. Die Bedingungen und die Richtung der Daten hat die KI vorgeschlagen. Eine fachliche Prüfung steht aus.

{% include steps-pathway-de.md %}

Die Wartezeit auf die Diagnostik von unter zwei Wochen steht als Frist im Ablauf. Sie stammt aus dem Modell.

### Eingaben und Ausgaben

Eingaben und Ausgaben sind Datenelemente des Katalogs. Die Zuordnung hat drei Quellen:

1. **Katalog**: Er nennt zu 165 der 175 Datenelemente Aufgaben, Verzweigungen oder Ereignisse der BPMN-Modelle. Ein Element an einer Verzweigung oder einem Ereignis steht beim Schritt daneben.
2. **BPMN-Modell**: Datenobjekte und Nachrichten des Modells ergänzen, was der Katalog nicht nennt.
3. **Vorschlag**: Wo der nächste Schritt eine Angabe braucht und keine der beiden Quellen sie nennt, schlägt der Leitfaden sie vor. Diese Einträge tragen in den Tabellen einen Stern.

Der Katalog sagt nicht, ob ein Schritt eine Angabe braucht oder liefert. Diese Richtung hat die KI vorgeschlagen. Fordert ein Schritt eine Untersuchung oder Leistung an, ist seine Ausgabe die Anforderung (`ServiceRequest`).

164 der 175 Datenelemente kommen in einem Ablauf vor. Elf haben keinen Schritt:

- Stammdaten: Geschlecht, Geburtsjahr, Name, Kontaktdaten, zuständige Hausarztpraxis und mitbehandelnde Stellen
- Früherkennung: Antworten zur Entscheidungshilfe, Rückmeldung der Teilnehmenden, interdisziplinäre Fallkonferenz
- Behandlung: strukturierter Verlaufsplan im Stadium IV
- Nachsorge: Übergang in ein Früherkennungsprogramm, im Modell nur ein Endereignis

Umgekehrt haben einige Datenobjekte der Modelle kein Datenelement im Katalog, zum Beispiel der Molekularstatus, die Lungenfunktion vor der Behandlung, der strukturierte Versorgungsplan, die Patienteninformationsmaterialien und die Unterlagen des Studieneinschlusses. Beim Nachsorgeplan sagt das Datenelement nur, ob ein Plan vorliegt.

### Leitlinien und Rechtsgrundlagen

Die Seiten der Teilpfade nennen je Schritt die Leitlinien und Rechtsgrundlagen. Jede Stelle, die ein BPMN-Modell angibt, ist mit der Quelle verglichen. Dazu kommen Stellen, die beim Abgleich als passend aufgefallen sind. Sie stehen in einer eigenen Spalte und tragen im Ablauf bei `action.documentation` einen Hinweis. Beides hat die KI erarbeitet. Eine fachliche Prüfung steht aus.

Diese Fassungen lagen zugrunde, gelesen am 26.12.2026:

| Quelle | Fassung |
| --- | --- |
| [S3-Leitlinie Lungenkarzinom](https://www.leitlinienprogramm-onkologie.de/leitlinien/lungenkarzinom), AWMF 020-007OL | Version 5.1, Juli 2026 |
| [S3-Leitlinie Palliativmedizin](https://www.leitlinienprogramm-onkologie.de/leitlinien/palliativmedizin), AWMF 128-001OL | Version 3.1, Dezember 2026 |
| [Onkopedia, Lungenkarzinom, nicht-kleinzellig](https://www.onkopedia.com/de/onkopedia/guidelines/lungenkarzinom-nicht-kleinzellig-nsclc/@@guideline/html/index.html) | April 2025 |
| [Lungenkrebs-Früherkennungs-Verordnung (LuKrFrühErkV)](https://www.gesetze-im-internet.de/lukrfr_herkv/BJNR0A20A0024.html) | 15.05.2024 |
| [Krebsfrüherkennungs-Richtlinie (KFE-RL)](https://www.g-ba.de/richtlinien/17/), Abschnitt D. III | 18.12.2025, in Kraft seit 12.03.2026 |

Die Tabellen nennen nur Nummern und ersetzen die Leitlinie nicht. Viele Empfehlungen gelten nur unter Bedingungen, zum Beispiel für ein Stadium, eine Histologie oder einen molekularen Befund.

{% include sources-pathway-de.md %}

Beim Abgleich ist aufgefallen:

- Version 5.1 der S3-Leitlinie Lungenkarzinom setzt Kapitel 6.7 zur Operabilität und Kapitel 15 zur Rehabilitation aus, weil sie veraltet sind. Das Modell vermerkt das.
- Das Modell nennt für die S3-Leitlinie Palliativmedizin Version 3.0. Aktuell ist Version 3.1.

### Bezug zu CPG-on-FHIR und CRMI

Die Profile sind bewusst schlank. Sie übernehmen die Trennung und die meisten Pflichtangaben von CPG-on-FHIR 2.0.0 und die Mindestangaben der teilbaren Profile von CRMI 2.0.0. Sie leiten nicht von ihnen ab, und der Leitfaden hängt von keinem der beiden Pakete ab. In einem Punkt weicht die Ablaufdefinition ab: `cpg-workflowdefinition` lässt `selectionBehavior` nicht zu. Die [Methodikseite von CPG](https://hl7.org/fhir/uv/cpg/documentation-methodology.html) stellt Verzweigungen aus BPMN trotzdem damit dar. Die Zuordnung steht im Reiter „Mappings“ der Profile. Diese Festlegung ist vorläufig.

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
