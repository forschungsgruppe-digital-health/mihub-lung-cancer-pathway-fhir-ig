Das Modul **Raucheranamnese** (Kürzel `smoking`) ist ein Entwurf. Es enthält zwei Profile und zwei synthetische Beispiele.

| | |
| --- | --- |
| Kürzel in Kennungen | `smoking`, zum Beispiel `mihub-pr-smoking-<name>` |
| Quelle | Vorarbeiten zur Raucheranamnese für die Lungenkrebs-Früherkennung. Kein eigenes BPMN-Modell |
| Umfang | Raucherstatus und Packungsjahre als Grundlage der Eignungsprüfung für die Früherkennung. |
| Status der Artefakte | `draft` |
| Geplanter Status in Version 1.0.0 | verbindlich |

### Artefakte

| Artefakt | Art | Inhalt |
| --- | --- | --- |
| [Raucherstatus](StructureDefinition-mihub-pr-smoking-status.html) | Profil auf `ISiKRaucherStatus` (ISiK 6.0.0) | Raucherstatus mit LOINC 72166-2 und den Antworten des ValueSets von ISiK. Das Profil ändert die Vorgaben von ISiK nicht. |
| [Packungsjahre](StructureDefinition-mihub-pr-smoking-pack-years.html) | Profil auf `Observation` | Berechnete Packungsjahre mit SNOMED CT 782516008 als Pflichtcode und LOINC 8664-5 als zusätzlichem Code. Der Wert ist eine Menge. |
| [Raucherstatus: ehemalige Raucherin](Observation-mihub-exa-smoking-status-former.html) | Beispiel | Synthetisch |
| [Packungsjahre: 30](Observation-mihub-exa-smoking-pack-years-30.html) | Beispiel | Synthetisch |

ISiK 6.0.0 enthält kein Profil für Packungsjahre. Deshalb definiert der Leitfaden dafür ein eigenes Profil.

### Offene Punkte

> [TODO(MS): Einheit der Packungsjahre festlegen. UCUM kennt keine Einheit dafür. Bis zur Entscheidung trägt das Beispiel die Einheit als Freitext.]
{: .ig-highlight .ig-highlight-grey}

> [TODO(MS): Festlegen, ob das Profil die Berechnung der Packungsjahre nach der Lungenkrebs-Früherkennungs-Verordnung vorschreibt und ob Rauchbeginn, Rauchende und Zigaretten je Tag eigene Elemente werden. Ein logisches Modell des Moduls fehlt noch.]
{: .ig-highlight .ig-highlight-grey}

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
