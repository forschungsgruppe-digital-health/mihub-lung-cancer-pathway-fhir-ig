> Diese Seite gehört zur [CPG-Vorschau](cpg.html). Sie erklärt CPG-on-FHIR in eigenen Worten und bewertet, ob es sich für D3.2 eignet. Grundlage ist Version 2.0.0, gelesen am 28. Dezember 2026. Die Bewertung ist ein Autorenentwurf. Es ist nichts entschieden.
{: .ig-highlight .ig-highlight-grey}

### Kurz gefasst

- **CPG** steht für Clinical Practice Guidelines, also klinische Leitlinien. CPG-on-FHIR ist ein Leitfaden von HL7. Er beschreibt, wie aus einer Leitlinie als Text FHIR-Artefakte werden, die ein System auswerten kann.
- CPG liefert die Bauart und **keine klinischen Inhalte**.
- Der wichtigste Gedanke ist eine Trennung: Was gilt für alle, was gilt für diese Person, und wie arbeitet das Haus vor Ort?
- **Eignung für D3.2:** Als Bauplan und gemeinsame Sprache passt CPG gut. Als formale Grundlage ist es zurzeit nicht zu empfehlen. Die Gründe stehen unter [Eignung für D3.2](#suitability).

### Vier Wissensstufen {#levels}

CPG beschreibt den Weg vom Text zum laufenden System in vier Stufen. Sein Schwerpunkt ist die dritte.

| Stufe | Was sie enthält | Bei MiHUB |
| --- | --- | --- |
| L1, Text | Leitlinie als Fließtext | S3-Leitlinien, Richtlinie und Verordnung zur Früherkennung |
| L2, halb strukturiert | Ablaufdiagramme, Datenwörterbuch, Entscheidungstabellen | BPMN-Modelle und Katalog der Datenelemente |
| L3, strukturiert | FHIR-Artefakte, Wertelisten, Logik | dieser Leitfaden, bisher ohne Logik |
| L4, ausführbar | laufende Software in einem Haus | noch nicht vorhanden |

Der Weg dorthin hat in der [Methodik](https://hl7.org/fhir/uv/cpg/STU2/methodology.html) vier Schritte: Empfehlungen auswählen, halb strukturiert darstellen, in FHIR übertragen, prüfen.

### Fall, Plan und Ablauf {#concerns}

CPG hält drei Dinge auseinander, damit sich eines ändern lässt, ohne die anderen anzufassen.

- **Fall:** Was ist über die Person bekannt? Die einzelnen Angaben heißen Fallmerkmale. Beispiel: 30 Packungsjahre.
- **Plan:** Was empfiehlt die Leitlinie, für wen und wann? Beispiel: Raucheranamnese für die Zulässigkeitsprüfung erheben.
- **Ablauf:** Wer macht es in welcher Reihenfolge mit welchen Mitteln? Beispiel: Die Praxis erhebt die Angaben und überweist an die Radiologie.

CPG behandelt den Ablauf nur allgemein. Die Abläufe eines einzelnen Hauses [nimmt es ausdrücklich aus](https://hl7.org/fhir/uv/cpg/STU2/documentation-approach-12-02-separating-and-defining-case-plan-and-workflow.html), weil sie zu unterschiedlich sind.

### Bausteine {#building-blocks}

<img src="cpg-basics-de.svg" alt="Oben die Vorlage: Der Pfad führt über Strategie und Empfehlung oder über den Ablauf zur Aktivität. Unten eine Person: Aus Fall und Vorlage entsteht der Plan der Person, daraus Aufgabe und Ergebnis. Das Ergebnis fließt in den Fall zurück." style="width: 100%; max-width: 1072px; float: none"/>

Die Vorlagen gelten für alle Personen:

| Baustein | Aufgabe | FHIR-Ressource | Beispiel |
| --- | --- | --- | --- |
| Pfad | klammert die ganze Leitlinie und nennt ihre Teile | `PlanDefinition` | [Patientenpfad Lungenkrebs](PlanDefinition-mihub-pd-pathway-lung-cancer.html) |
| Strategie | bündelt Empfehlungen, die zusammengehören | `PlanDefinition` | [Strategie Früherkennung](PlanDefinition-mihub-pd-screening-strategy.html) |
| Empfehlung | eine Empfehlung der Leitlinie als Regel: Auslöser, Bedingung, Handlung. Dazu Quelle, Empfehlungsgrad und Evidenz | `PlanDefinition` | [Raucheranamnese für die Zulässigkeitsprüfung erheben](PlanDefinition-mihub-pd-screening-smoking-history.html) |
| Ablauf | Schritte mit Reihenfolge, Beteiligten, Eingaben und Ausgaben | `PlanDefinition` | [Ablauf der Früherkennung](PlanDefinition-mihub-pd-screening-workflow.html) |
| Aktivität | eine einzelne Tätigkeit. CPG kennt dafür feste Arten, zum Beispiel Information erheben, Medikation verordnen, Leistung anfordern oder Nachricht senden | `ActivityDefinition` | [Raucheranamnese erheben](ActivityDefinition-mihub-ad-smoking-collect-history.html) |
| Fragebogen | erhebt Angaben | `Questionnaire` | [Fragebogen Raucheranamnese](Questionnaire-mihub-qst-smoking-history.html) |
| Fallmerkmal | beschreibt eine Angabe zur Person, erhoben oder berechnet | `StructureDefinition` | [Packungsjahre](StructureDefinition-mihub-pr-smoking-pack-years.html) |
| Logik | berechnet Fallmerkmale und prüft Bedingungen | `Library` mit CQL | fehlt |
| Kennzahl | misst, ob die Empfehlungen eingehalten wurden | `Measure` | fehlt |

Für eine Person entstehen daraus eigene Ressourcen:

| Baustein | Aufgabe | FHIR-Ressource | Beispiel |
| --- | --- | --- | --- |
| Fall | hält fest, dass eine Person dem Pfad folgt | `EpisodeOfCare` | fehlt |
| Plan der Person | nennt, was für diese Person vorgesehen ist | `CarePlan`, bei offener Auswahl `RequestGroup` | [Pfadinstanz](CarePlan-mihub-exa-pathway-care-plan.html) |
| Aufgabe | verfolgt, ob eine Tätigkeit erledigt ist | `Task` | [Pfadaufgabe](Task-mihub-exa-pathway-task.html) |
| Ergebnis | dokumentiert, was getan oder festgestellt wurde | zum Beispiel `Procedure` oder `Observation` | [Beispiele](examples.html) |

### Von der Vorlage zur erledigten Aufgabe {#lifecycle}

1. Die Person erfüllt die **Einschlusskriterien** des Pfads und wird **aufgenommen**. Beides sind getrennte Schritte, denn wer die Kriterien erfüllt, muss nicht teilnehmen wollen.
2. Die Operation **`$apply`** wendet die Vorlage auf die Person an. Sie prüft die Bedingungen und liefert **Vorschläge**.
3. Eine Fachperson nimmt einen Vorschlag an oder lehnt ihn ab. Angenommen wird er zum **Plan** und dann zum **Auftrag**.
4. Der Auftrag wird erledigt und als **Ereignis** dokumentiert.
5. Das Ereignis ist eine neue Angabe im Fall. Die nächste Anwendung der Vorlage berücksichtigt sie.

CPG verlangt nicht, dass ein System das alles kann. Es unterscheidet [Ausbaustufen](https://hl7.org/fhir/uv/cpg/STU2/documentation-approach-03-conformance-levels.html), vom durchsuchbaren Leitlinientext bis zur tiefen Einbindung in die Krankenhaussoftware.

### Weitere Begriffe {#terms}

| Begriff | Englisch | Bedeutung |
| --- | --- | --- |
| Wissensartefakt | knowledge artifact | Oberbegriff für alle Vorlagen, also Definitionen, Fragebögen, Wertelisten und Logik |
| erhobenes und abgeleitetes Fallmerkmal | asserted, inferred | selbst dokumentiert oder aus anderen Angaben berechnet, zum Beispiel Packungsjahre |
| Regel aus Auslöser, Bedingung und Handlung | event-condition-action rule | Bauform einer Empfehlung: Tritt etwas ein und gilt die Bedingung, dann folgt die Handlung |
| Empfehlungsgrad | strength of recommendation | wie nachdrücklich die Leitlinie etwas empfiehlt |
| Evidenzqualität | quality of evidence | wie sicher die Studienlage ist |
| allgemeine Prozesse | common pathway | 16 Codes für grobe Versorgungsschritte wie Aufnahme, Beratung oder Nachsorge |
| Aktivitätsprofil | activity profile | Profil für die Definition, den Auftrag oder das Ereignis einer Aktivitätsart |
| CQL | Clinical Quality Language | Sprache für Bedingungen und Berechnungen |
| CDS Hooks | CDS Hooks | Schnittstelle, über die ein Hinweis im passenden Moment in der Software erscheint |
| CRMI | Canonical Resource Management Infrastructure | HL7-Leitfaden zum Verwalten und Teilen von Artefakten, mit den Reifestufen teilbar, berechenbar, veröffentlichbar und ausführbar |
| SDC | Structured Data Capture | HL7-Leitfaden für Fragebögen |
| EBMonFHIR | Evidence-based Medicine on FHIR | HL7-Leitfaden für Studienlage und Bewertung der Evidenz |

### Was formale Konformität verlangt {#conformance}

Ein Leitfaden darf CPG als Vorbild nehmen, ohne konform zu sein. Wer Konformität zu Version 2.0.0 erklärt, muss mehr leisten. Die Tabelle nennt die wichtigsten Pflichten und den Stand auf `main` vom 28. Dezember 2026.

| Pflicht in 2.0.0 | Stand auf `main` |
| --- | --- |
| Eigene Profile von CPG für Pfad, Strategie und Empfehlung | Pfad, Ablauf und Aktivität sind getrennt, aber ohne Ableitung von CPG. Strategie und Empfehlung gibt es nicht |
| Quelle je Empfehlung | vorhanden, je Schritt statt je Empfehlung |
| Empfehlungsgrad und Evidenzqualität je Empfehlung, mit benanntem Bewertungssystem | Grad als Text, soweit die Quelle einen vergibt. Evidenzqualität fehlt |
| Aufträge und Ereignisse nach den Profilen von CPG | deutsche Profile und eigene Profile |
| Prozesse mit den 16 Codes für allgemeine Prozesse | keine Codes |
| Artefakte, Terminologie und Logik nach den teilbaren Profilen von CRMI | Mindestangaben übernommen, keine Ableitung |
| Erklärung zu Must Support | vorhanden, siehe [Umsetzungshinweise](guidance.html) |

Die Abstimmungsfassung [3.0.0-ballot](https://github.com/HL7/cqf-recommendations/tree/3.0.0-ballot) vom November 2026 empfiehlt die Profile von CRMI nur noch und stellt klar, dass CQL keine Pflicht ist. Die Einschränkungen an Pfad und Ablauf bleiben gleich.

### Eignung für D3.2 {#suitability}

Die Kriterien sind ein Vorschlag des Autorenentwurfs.

| Was der Leitfaden leisten soll | Eignung | Begründung |
| --- | --- | --- |
| Leitlinien nachvollziehbar abbilden | gut | Die Empfehlung mit Quelle, Grad und Evidenz ist der Kern von CPG. |
| Pfad, Ablauf und Aktivität trennen | gut | Die Teile lassen sich einzeln prüfen und wiederverwenden. `main` hat die Trennung übernommen. |
| Daten je Schritt benennen | gut | Fallmerkmale entsprechen den Datenelementen des Katalogs. Für den Verweis auf ein einzelnes Element braucht es eine eigene Extension. |
| BPMN-Modelle übertragen | teilweise | Reihenfolge, Beteiligte, Eingaben und Ausgaben gehen. Das Ablaufprofil verbietet aber `selectionBehavior`. Damit fehlt die Angabe, ob Zweige gleichzeitig oder alternativ laufen. Rücksprünge fehlen auch ohne CPG. |
| Den Pfad maschinell auswerten | teilweise | CPG sieht Bedingungen in CQL vor. Unsere Bedingungen sind Text und müssten erst fachlich geprüft und übersetzt werden. |
| Deutsche Profile nutzen | teilweise | Patient, Aufgabe und Auftrag müssten zu zwei Profilfamilien zugleich passen. Zwei Beispielpatienten aus ISiK 6.0.0 erfüllen das Patientenprofil von CPG. Für Aufgaben und Aufträge fehlt ein solcher Test. |
| An andere Vorhaben anschließen | teilweise | Die SMART Guidelines der WHO bauen auf CPG 2.0.0 auf. Das digitale Leitlinienregister der AWMF nutzt dagegen EBMonFHIR und eine Vorabversion von FHIR 6. |
| Rechtsgrundlagen der Früherkennung abbilden | gering | Von 61 Quellenverweisen der Früherkennung tragen nur zwei einen Empfehlungsgrad. Die übrigen verweisen auf Verordnung und Richtlinie oder auf Aussagen und Expertenkonsens der S3-Leitlinie. |
| Übergänge zwischen Einrichtungen abbilden | gering | Beteiligte sind Rollen. Für Einrichtungen und Sektoren gibt es keinen Baustein. Für vier der acht Teilpfade passt nur der Sammelcode `guideline-based-care`. |

Die Lücke bei Gateways, Beteiligten und Rücksprüngen haben auch andere gefunden. [Helm und andere](https://ebooks.iospress.nl/pdf/doi/10.3233/SHTI220311) übertrugen 2022 Pfade zwischen `PlanDefinition` und BPMN. Die Reihenfolge gelang. Entscheidungen, Swimlanes und Schleifen blieben offen.

#### Empfehlung {#recommendation}

> **CPG als Bauplan nutzen und keine formale Konformität erklären.** Das entspricht der vorläufigen Entscheidung vom 25. Dezember 2026.
{: .ig-highlight .ig-highlight-green}

1. **Jetzt:** Begriffe, Trennung und Mindestangaben von CPG behalten und die Zuordnung dokumentieren. Das ist auf `main` umgesetzt.
2. **Später möglich:** Einzelne Empfehlungen der S3-Leitlinie mit Grad und Evidenz als Empfehlung nach CPG abbilden. Dafür eignen sich Teilpfade mit vielen Empfehlungsgraden besser als die Früherkennung. Voraussetzung sind eine fachliche Prüfung und die Erlaubnis, die Inhalte zu nutzen.
3. **Neu bewerten,** sobald Version 3.0.0 veröffentlicht ist, ein Partner Konformität verlangt oder ein Zielsystem `$apply` und CQL ausführt.

> [TODO(MS): Entscheiden, ob D3.2 formale Konformität zu CPG braucht, siehe [Issue 5](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/issues/5).]
{: .ig-highlight .ig-highlight-grey}

### Quellen {#sources}

Alle Quellen wurden am 28. Dezember 2026 gelesen.

- HL7 International: [Clinical Practice Guidelines 2.0.0](https://hl7.org/fhir/uv/cpg/STU2/), STU 2 vom 26. November 2024, FHIR R4, gelesen am [Tag 2.0.0](https://github.com/HL7/cqf-recommendations/tree/2.0.0) des Quellrepositorys
- HL7 International: [3.0.0-ballot](https://github.com/HL7/cqf-recommendations/tree/3.0.0-ballot), Abstimmungsfassung vom November 2026
- WHO: Abhängigkeiten von [smart-base](https://github.com/WorldHealthOrganization/smart-base/blob/main/sushi-config.yaml) und [smart-immunizations](https://github.com/WorldHealthOrganization/smart-immunizations/blob/main/sushi-config.yaml)
- AWMF, Projekt Dissolve-E: [Leitfaden zum Leitlinienregister](https://fhir.awmf.org), Entwurf 0.3.0, Abhängigkeiten im [Quellrepository](https://github.com/Dissolve-E/awmf-ig)
- Helm und andere: [FHIR2BPMN](https://ebooks.iospress.nl/pdf/doi/10.3233/SHTI220311), 2022
- Eigene Befunde: [Analyse A1](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/blob/claude/cpg-preview/docs/analysis/A1-cpg-on-fhir.md) und [Quellenverweise je Schritt](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/blob/main/mappings/step-sources.csv)
