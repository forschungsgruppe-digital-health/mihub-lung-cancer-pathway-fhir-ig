Der Leitfaden ist in Module gegliedert. Die Module folgen den Teilpfaden des [BPMN-Modells des Patientenpfads Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway), Stand v0.7.0-rc.3. Alle Module sind Entwürfe.

| Modul | Kürzel | Teilpfad im Pfadmodell | Geplanter Status in Version 1.0.0 |
| --- | --- | --- | --- |
| [Basis](module-base.html) | `base` | – | verbindlich |
| [Pfadrahmen](module-pathway.html) | `pathway` | `lung-cancer-overarching-pathway` | verbindlich, wenn das Modell abgenommen ist |
| [Raucheranamnese](module-smoking.html) | `smoking` | – | verbindlich |
| [Einstieg](module-entry.html) | `entry` | `lung-cancer-initial-entry-pathway` | verbindlich, wenn das Modell abgenommen ist |
| [Früherkennung](module-screening.html) | `screening` | `lung-cancer-screening-pathway` | Teil 1 verbindlich, Teil 2 Entwurf |
| [Diagnostik](module-diagnostic.html) | `diagnostic` | `lung-cancer-diagnostic-pathway` | Entwurf |
| [Behandlungsplanung](module-planning.html) | `planning` | `lung-cancer-treatment-planning-pathway` | Entwurf |
| [Behandlung](module-treatment.html) | `treatment` | `lung-cancer-treatment-pathway` | Entwurf |
| [Nachsorge](module-aftercare.html) | `aftercare` | `lung-cancer-aftercare-pathway` | Entwurf. Der Nachsorgeplan ist diesem Modul vorläufig zugeordnet |
| [Palliativversorgung](module-palliative.html) | `palliative` | `lung-cancer-palliative-care-pathway` | Entwurf |
| [Hausärztliche Versorgung](module-primarycare.html) | `primarycare` | – | Entwurf |

„Verbindlich“ bedeutet den Standards-Status `trial-use`. Alles andere bleibt `draft`. Ein Modul wird erst verbindlich, wenn seine fachliche Grundlage abgenommen ist.

Die Früherkennung hat zwei Teile. Teil 1 ist die Zulässigkeitsprüfung in der zuweisenden Praxis mit Raucheranamnese, Information, Einwilligung und Bericht. Teil 2 umfasst die Untersuchung mit der Niedrigdosis-CT, den Befund und die Empfehlung.

> [TODO: HL7 vergibt den Status `trial-use` erst nach einer Abstimmung (Ballot). Festzulegen ist, welches Verfahren im Projekt an diese Stelle tritt.]
{: .ig-highlight .ig-highlight-grey}

### Studieneinschluss

Der Teilpfad zum Studieneinschluss ist kein Modul dieses Leitfadens. Sein Ablauf liegt als Entwurf vor, siehe [Studieneinschluss](study-inclusion.html).

### Gesundheitspass

Den Gesundheitspass beschreibt ein eigener [Leitfaden](https://github.com/forschungsgruppe-digital-health/mihub-health-pass-fhir-ig). Er enthält bisher nur das Gerüst und keine fachlichen Profile.
