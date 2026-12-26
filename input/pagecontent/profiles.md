Diese Seite ordnet die Profile des Leitfadens den Modulen zu und zeigt, wie sie zusammenhängen. Alle Profile sind Entwürfe. Die übrigen Module haben noch keine eigenen Profile.

### Pfadrahmen

| Profil | Ressource | Zweck |
| --- | --- | --- |
| [Pfaddefinition](StructureDefinition-mihub-pr-pathway-pathway-definition.html) | `PlanDefinition` | Liste der Teilpfade |
| [Ablaufdefinition](StructureDefinition-mihub-pr-pathway-workflow-definition.html) | `PlanDefinition` | Schritte und Verzweigungen eines Pfads oder Teilpfads mit Reihenfolge, Beteiligten, Ein- und Ausgaben und Quellen |
| [Aktivitätsdefinition](StructureDefinition-mihub-pr-pathway-activity-definition.html) | `ActivityDefinition` | eine einzelne Aktivität, auf die ein Schritt verweist |
| [Pfadinstanz](StructureDefinition-mihub-pr-pathway-care-plan.html) | `CarePlan` | Patientenpfad einer Person |
| [Pfadaufgabe](StructureDefinition-mihub-pr-pathway-task.html) | `Task` | eine Aufgabe im Patientenpfad einer Person |

### Raucheranamnese

| Profil | Ressource | Zweck |
| --- | --- | --- |
| [Raucherstatus](StructureDefinition-mihub-pr-smoking-status.html) | `Observation`, abgeleitet von `ISiKRaucherStatus` | Raucherstatus nach ISiK 6.0.0 |
| [Konsumabschnitt Zigaretten](StructureDefinition-mihub-pr-smoking-consumption-period.html) | `Observation` | Zeitraum mit der Zahl der Zigaretten pro Tag |
| [Packungsjahre](StructureDefinition-mihub-pr-smoking-pack-years.html) | `Observation` | Packungsjahre mit Rechenweg |

### Einstieg

| Profil | Ressource | Zweck |
| --- | --- | --- |
| [Zugangsweg in den Lungenkrebs-Pfad](StructureDefinition-mihub-pr-entry-route.html) | `Observation` | Weg, auf dem der Verdacht entstanden ist |
| [Symptom bei der Erstvorstellung](StructureDefinition-mihub-pr-entry-presenting-symptom.html) | `Observation` | ein Symptom oder „keine Symptome“ |
| [Klinische Erstevaluation](StructureDefinition-mihub-pr-entry-clinical-evaluation.html) | `Observation` | ein Befund der körperlichen Untersuchung |
| [ECOG-Status bei der Erstvorstellung](StructureDefinition-mihub-pr-entry-ecog-status.html) | `Observation` | Allgemeinzustand als Grad 0 bis 4 |
| [Krebserkrankung in der Familie](StructureDefinition-mihub-pr-entry-family-member-cancer.html) | `FamilyMemberHistory` | Krebserkrankung einer verwandten Person |
| [Aussage zur Familienanamnese](StructureDefinition-mihub-pr-entry-family-history.html) | `Observation` | keine Krebserkrankung bekannt oder unbekannt |
| [Arbeitsanamnese](StructureDefinition-mihub-pr-entry-occupational-history.html) | `Observation` | berufliche Tätigkeiten als Text |
| [Berufliche Belastung mit einem Lungenkarzinogen](StructureDefinition-mihub-pr-entry-carcinogen-exposure.html) | `Observation` | ein Arbeitsstoff mit Zeitraum |
| [Basislabor bei Erstdiagnostik](StructureDefinition-mihub-pr-entry-laboratory-report.html) | `DiagnosticReport`, abgeleitet von `ISiKLaborbefund` | Laborbefund mit Zeitpunkt der Blutabnahme |
| [Ergebnis der ambulanten Verdachtsabklärung](StructureDefinition-mihub-pr-entry-outcome.html) | `Observation` | Ergebnis der Abklärung mit Zeitpunkt |

### Früherkennung

| Profil | Ressource | Zweck |
| --- | --- | --- |
| [Anrechenbare Rauchdauer](StructureDefinition-mihub-pr-screening-smoking-duration.html) | `Observation` | Rauchdauer in Jahren nach der Zählregel der Verordnung |
| [Symptomfreiheit und kein laufender Behandlungskontext](StructureDefinition-mihub-pr-screening-symptom-status.html) | `Observation` | Voraussetzung der Teilnahme |
| [Medizinisches Eignungsprofil](StructureDefinition-mihub-pr-screening-medical-suitability.html) | `Observation` | ärztliche Beurteilung der Eignung |
| [Ergebnis der Zulässigkeitsprüfung](StructureDefinition-mihub-pr-screening-eligibility-result.html) | `Observation` | Ergebnis insgesamt und je Voraussetzung |
| [Teilnahmeentscheidung](StructureDefinition-mihub-pr-screening-participation-decision.html) | `Observation` | Entscheidung der Person |
| [Information vor der Früherkennung](StructureDefinition-mihub-pr-screening-information.html) | `Procedure` | Informationsgespräch oder Aushändigung der Versicherteninformation |
| [Tabakentwöhnung: Information und Angebot](StructureDefinition-mihub-pr-screening-cessation-offer.html) | `Procedure` | Information und Reaktion auf ein Angebot |
| [Einwilligung in die Befundübermittlung an die Praxis](StructureDefinition-mihub-pr-screening-transmission-consent.html) | `Consent` | Einwilligung der Person |
| [Bericht der zuweisenden Praxis](StructureDefinition-mihub-pr-screening-eligibility-report.html) | `Composition` | Bericht vor der Niedrigdosis-CT |

### Beziehungen

- Ein Schritt der Ablaufdefinition verweist auf eine Aktivitätsdefinition. Seine Ein- und Ausgaben nennen das Datenelement und, wo es eines gibt, das Profil.
- Die Pfadinstanz verweist in `instantiatesCanonical` auf die Definition, der sie folgt, und in `activity.reference` auf ihre Pfadaufgaben. Eine Pfadaufgabe verweist auf ihre Aktivitätsdefinition.
- Packungsjahre und Rauchdauer verweisen in `derivedFrom` auf die Konsumabschnitte, aus denen sie berechnet sind.
- Das Ergebnis der Zulässigkeitsprüfung verweist in `derivedFrom` auf die Angaben, auf denen es beruht.
- Der Bericht der zuweisenden Praxis führt die Angaben in Abschnitten zusammen.
- Das Basislabor verweist in `result` auf Untersuchungen nach `ISiKLaboruntersuchung`. Eine Laborgruppe verweist in `hasMember` auf ihre Einzelwerte.
- Das Ergebnis der ambulanten Verdachtsabklärung kann in `derivedFrom` auf die Befunde verweisen, auf denen es beruht.

Die vollständige Liste steht unter [Artefakte](artifacts.html).
