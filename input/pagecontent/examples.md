Diese Seite führt die Beispiele des Leitfadens auf. Sie beschreiben zwei synthetische Personen und passen je Person zueinander. Die [Person der Beispiele](Patient-mihub-exa-base-patient.html) nimmt ohne Beschwerden an der Früherkennung teil und wird danach zur Abklärung überwiesen. Die [Person der Beispiele des Einstiegs](Patient-mihub-exa-entry-patient.html) stellt sich mit Husten in einer Praxis vor.

**Nur synthetische Daten.** Beispiele enthalten nie echte oder realistisch wirkende Patientendaten.
{:.bg-warning}

### Pfadrahmen

| Beispiel | Profil |
| --- | --- |
| [Pfadinstanz der Früherkennung](CarePlan-mihub-exa-pathway-care-plan.html) | [Pfadinstanz](StructureDefinition-mihub-pr-pathway-care-plan.html) |
| [Erledigte Aufgabe „Aufklärungsgespräch“](Task-mihub-exa-pathway-task.html) | [Pfadaufgabe](StructureDefinition-mihub-pr-pathway-task.html) |

### Raucheranamnese

| Beispiel | Profil |
| --- | --- |
| [Raucht nicht mehr](Observation-mihub-exa-smoking-status-former.html) | [Raucherstatus](StructureDefinition-mihub-pr-smoking-status.html) |
| [1990 bis 2004 mit 20 Zigaretten pro Tag](Observation-mihub-exa-smoking-consumption-1990-2004.html) | [Konsumabschnitt Zigaretten](StructureDefinition-mihub-pr-smoking-consumption-period.html) |
| [Unterbrechung von 2005 bis 2007](Observation-mihub-exa-smoking-interruption-2005-2007.html) | [Konsumabschnitt Zigaretten](StructureDefinition-mihub-pr-smoking-consumption-period.html) |
| [2008 bis 2017 mit 30 Zigaretten pro Tag](Observation-mihub-exa-smoking-consumption-2008-2017.html) | [Konsumabschnitt Zigaretten](StructureDefinition-mihub-pr-smoking-consumption-period.html) |
| [30 Packungsjahre, jahrweise berechnet](Observation-mihub-exa-smoking-pack-years-30.html) | [Packungsjahre](StructureDefinition-mihub-pr-smoking-pack-years.html) |
| [25 Packungsjahre, Selbstschätzung](Observation-mihub-exa-smoking-pack-years-self-estimate.html) | [Packungsjahre](StructureDefinition-mihub-pr-smoking-pack-years.html) |
| [E-Zigarette](Observation-mihub-exa-smoking-other-product-e-cigarette.html) | [Weiteres Tabak- oder Nikotinprodukt](StructureDefinition-mihub-pr-smoking-other-product.html) |

### Einstieg

| Beispiel | Profil |
| --- | --- |
| [Symptome, Vorstellung in der Praxis](Observation-mihub-exa-entry-route.html) | [Zugangsweg in den Lungenkrebs-Pfad](StructureDefinition-mihub-pr-entry-route.html) |
| [Husten](Observation-mihub-exa-entry-symptom-cough.html) | [Symptom bei der Erstvorstellung](StructureDefinition-mihub-pr-entry-presenting-symptom.html) |
| [Untersuchung ohne auffälligen Befund](Observation-mihub-exa-entry-clinical-evaluation.html) | [Klinische Erstevaluation](StructureDefinition-mihub-pr-entry-clinical-evaluation.html) |
| [ECOG-Status Grad 1](Observation-mihub-exa-entry-ecog-1.html) | [ECOG-Status bei der Erstvorstellung](StructureDefinition-mihub-pr-entry-ecog-status.html) |
| [Familienanamnese unbekannt](Observation-mihub-exa-entry-family-history-unknown.html) | [Aussage zur Familienanamnese](StructureDefinition-mihub-pr-entry-family-history.html) |
| [Vater mit Lungenkarzinom](FamilyMemberHistory-mihub-exa-entry-family-member-father.html) | [Krebserkrankung in der Familie](StructureDefinition-mihub-pr-entry-family-member-cancer.html) |
| [Zwei Abschnitte des Berufslebens](Observation-mihub-exa-entry-occupational-history.html) | [Arbeitsanamnese](StructureDefinition-mihub-pr-entry-occupational-history.html) |
| [Asbest von 1982 bis 1990](Observation-mihub-exa-entry-carcinogen-asbestos.html) | [Berufliche Belastung mit einem Lungenkarzinogen](StructureDefinition-mihub-pr-entry-carcinogen-exposure.html) |
| [Laborbefund mit Blutbild und LDH](DiagnosticReport-mihub-exa-entry-laboratory-report.html) | [Basislabor bei Erstdiagnostik](StructureDefinition-mihub-pr-entry-laboratory-report.html) |
| [Blutbild als Laborgruppe](Observation-mihub-exa-entry-laboratory-blood-count.html) | `ISiKLaboruntersuchung` aus ISiK 6.0.0 |
| [Hämoglobin als Einzelwert des Blutbilds](Observation-mihub-exa-entry-laboratory-haemoglobin.html) | `ISiKLaboruntersuchung` aus ISiK 6.0.0 |
| [LDH als einzelner Wert](Observation-mihub-exa-entry-laboratory-ldh.html) | `ISiKLaboruntersuchung` aus ISiK 6.0.0 |
| [Überweisung zur weiteren Abklärung](Observation-mihub-exa-entry-outcome-referral.html) | [Ergebnis der ambulanten Verdachtsabklärung](StructureDefinition-mihub-pr-entry-outcome.html) |

### Früherkennung

| Beispiel | Profil |
| --- | --- |
| [Erster Hinweis als Brief](Communication-mihub-exa-screening-invitation.html) | [Hinweis oder Erinnerung zur Früherkennung](StructureDefinition-mihub-pr-screening-invitation.html) |
| [Ausgefüllter Erhebungsbogen](QuestionnaireResponse-mihub-exa-screening-eligibility-response.html) | [Erhebungsbogen zur Zulässigkeitsprüfung](Questionnaire-mihub-qst-screening-eligibility.html) |
| [28 Jahre anrechenbare Rauchdauer](Observation-mihub-exa-screening-smoking-duration-28.html) | [Anrechenbare Rauchdauer](StructureDefinition-mihub-pr-screening-smoking-duration.html) |
| [Keine Symptome, keine Behandlung wegen Lungenkrebs](Observation-mihub-exa-screening-symptom-status.html) | [Symptomfreiheit und kein laufender Behandlungskontext](StructureDefinition-mihub-pr-screening-symptom-status.html) |
| [Eignungsprofil: geeignet](Observation-mihub-exa-screening-medical-suitability.html) | [Medizinisches Eignungsprofil](StructureDefinition-mihub-pr-screening-medical-suitability.html) |
| [CT aus einem anderen Anlass im März 2024](Procedure-mihub-exa-screening-prior-chest-ct.html) | [Letzte geeignete CT der Lunge](StructureDefinition-mihub-pr-screening-prior-chest-ct.html) |
| [Alle Voraussetzungen erfüllt](Observation-mihub-exa-screening-eligibility-result.html) | [Ergebnis der Zulässigkeitsprüfung](StructureDefinition-mihub-pr-screening-eligibility-result.html) |
| [Entscheidung für die Teilnahme](Observation-mihub-exa-screening-participation-decision.html) | [Teilnahmeentscheidung](StructureDefinition-mihub-pr-screening-participation-decision.html) |
| [Informationsgespräch](Procedure-mihub-exa-screening-consultation.html) | [Information vor der Früherkennung](StructureDefinition-mihub-pr-screening-information.html) |
| [Aushändigung der Versicherteninformation](Procedure-mihub-exa-screening-leaflet.html) | [Information vor der Früherkennung](StructureDefinition-mihub-pr-screening-information.html) |
| [Über Tabakentwöhnung informiert](Procedure-mihub-exa-screening-cessation-information.html) | [Tabakentwöhnung: Information und Angebot](StructureDefinition-mihub-pr-screening-cessation-offer.html) |
| [Einwilligung in die Forschung](Consent-mihub-exa-screening-data-use-consent-research.html) | [Einwilligung in die weitere Nutzung der Daten](StructureDefinition-mihub-pr-screening-data-use-consent.html) |
| [Einwilligung in die Befundübermittlung](Consent-mihub-exa-screening-transmission-consent.html) | [Einwilligung in die Befundübermittlung an die Praxis](StructureDefinition-mihub-pr-screening-transmission-consent.html) |
| [Bericht vor der Niedrigdosis-CT](Composition-mihub-exa-screening-eligibility-report.html) | [Bericht der zuweisenden Praxis](StructureDefinition-mihub-pr-screening-eligibility-report.html) |
| [Rechtfertigende Indikation gestellt](Procedure-mihub-exa-screening-justifying-indication.html) | [Rechtfertigende Indikation](StructureDefinition-mihub-pr-screening-justifying-indication.html) |
| [Einwilligung in die Niedrigdosis-CT](Procedure-mihub-exa-screening-ct-consent.html) | [Aufklärung und Einwilligung in die Niedrigdosis-CT](StructureDefinition-mihub-pr-screening-ct-consent.html) |
| [Persönliches Gespräch über den Befund](Communication-mihub-exa-screening-result-discussion.html) | [Besprechung eines abklärungsbedürftigen Befunds](StructureDefinition-mihub-pr-screening-result-discussion.html) |
| [Überweisung mit zwei vorgeschlagenen Einrichtungen](ServiceRequest-mihub-exa-screening-clarification-referral.html) | [Überweisung zur Abklärung](StructureDefinition-mihub-pr-screening-clarification-referral.html) |
| [Teilnahme beendet wegen eines konkreten Verdachts](EpisodeOfCare-mihub-exa-screening-episode-ended.html) | [Teilnahme an der Früherkennung](StructureDefinition-mihub-pr-screening-episode.html) |
| [Befundbericht als Brief an die Person](Communication-mihub-exa-screening-result-communication.html) | [Übermittlung des Befundberichts](StructureDefinition-mihub-pr-screening-result-communication.html) |
