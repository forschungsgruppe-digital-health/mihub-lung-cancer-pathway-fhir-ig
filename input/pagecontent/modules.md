Der Leitfaden ist in Module gegliedert. Die Module folgen den Teilpfaden des [BPMN-Modells des Patientenpfads Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway), Stand v0.7.0-rc.3. Alle Module sind Entwürfe.

| Modul | Kürzel | Teilpfad im Pfadmodell | Geplanter Status in Version 1.0.0 |
| --- | --- | --- | --- |
| [Basis](module-base.html) | `base` | – | verbindlich |
| [Pfadrahmen](module-pathway.html) | `pathway` | `lung-cancer-overarching-pathway` | verbindlich, wenn das Modell abgenommen ist |
| [Raucheranamnese](module-smoking.html) | `smoking` | – | verbindlich |
| [Einstieg](module-entry.html) | `entry` | `lung-cancer-initial-entry-pathway` | verbindlich, wenn das Modell abgenommen ist |
| [Früherkennung](module-screening.html) | `screening` | `lung-cancer-screening-pathway` | Teil 1 verbindlich |
| [Diagnostik](module-diagnostic.html) | `diagnostic` | `lung-cancer-diagnostic-pathway` | Entwurf |
| [Behandlungsplanung](module-planning.html) | `planning` | `lung-cancer-treatment-planning-pathway` | Entwurf |
| [Behandlung](module-treatment.html) | `treatment` | `lung-cancer-treatment-pathway` | Entwurf |
| [Nachsorge](module-aftercare.html) | `aftercare` | `lung-cancer-aftercare-pathway` | Entwurf. Der Nachsorgeplan ist diesem Modul vorläufig zugeordnet |
| [Palliativversorgung](module-palliative.html) | `palliative` | `lung-cancer-palliative-care-pathway` | Entwurf |
| [Hausärztliche Versorgung](module-primarycare.html) | `primarycare` | – | Entwurf |

„Verbindlich“ bedeutet den Standards-Status `trial-use`. Alles andere bleibt `draft`. Ein Modul wird erst verbindlich, wenn seine fachliche Grundlage abgenommen ist.

### Studieneinschluss

Der Teilpfad zum Studieneinschluss ist kein Modul dieses Leitfadens. Sein Ablauf liegt als Entwurf vor, siehe [Studieneinschluss](study-inclusion.html).

### Lungengesundheitspass

Der Lungengesundheitspass wird in einem eigenen Leitfaden beschrieben. Dieser Leitfaden ist noch nicht veröffentlicht.
