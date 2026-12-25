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
| [Packungsjahre](StructureDefinition-mihub-pr-smoking-pack-years.html) | Profil auf `Observation` | Berechnete Packungsjahre mit SNOMED CT 401201003 als Pflichtcode. Der Wert ist eine Menge. Das Profil folgt dem Datenelement `packYearsCalculated` des Katalogs. |
| [Raucherstatus: ehemalige Raucherin](Observation-mihub-exa-smoking-status-former.html) | Beispiel | Synthetisch |
| [Packungsjahre: 30](Observation-mihub-exa-smoking-pack-years-30.html) | Beispiel | Synthetisch |

Die Datenelemente der Raucheranamnese stehen im logischen Modell [Datenelemente der Früherkennung](StructureDefinition-mihub-lm-screening-data-elements.html), weil der Katalog sie in der Phase `screening` führt.

ISiK 6.0.0 enthält kein Profil für Packungsjahre. Deshalb definiert der Leitfaden dafür ein eigenes Profil.

### Offene Punkte

> [TODO(MS): Einheit der Packungsjahre festlegen. Der Katalog der Datenelemente schlägt die UCUM-Angabe `{PackYears}` vor und führt als offenen Punkt, ob es `{pack-years}` heißen soll. Das Beispiel nutzt `{PackYears}`.]
{: .ig-highlight .ig-highlight-grey}

> [TODO(MS): Festlegen, ob das Profil den Rechenweg der Packungsjahre abbildet. Der Katalog nennt drei Rechenwege und führt Konsumabschnitte, Zigaretten je Tag, Unterbrechungen und anrechenbare Raucherjahre als eigene Datenelemente. Dafür gibt es noch keine Profile.]
{: .ig-highlight .ig-highlight-grey}

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
