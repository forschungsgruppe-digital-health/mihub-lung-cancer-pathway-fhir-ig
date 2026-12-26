Das Modul **Raucheranamnese** (Kürzel `smoking`) ist ein Entwurf. Es enthält vier Profile, ein CodeSystem mit ValueSet und sieben synthetische Beispiele.

| | |
| --- | --- |
| Kürzel in Kennungen | `smoking`, zum Beispiel `mihub-pr-smoking-<name>` |
| Quelle | Vorarbeiten zur Raucheranamnese für die Lungenkrebs-Früherkennung. Kein eigenes BPMN-Modell |
| Umfang | Raucherstatus, Konsumabschnitte und Packungsjahre als Grundlage der Eignungsprüfung für die Früherkennung. Dazu weitere Tabak- und Nikotinprodukte. |
| Status der Artefakte | `draft` |
| Geplanter Status in Version 1.0.0 | verbindlich |

### Artefakte

| Artefakt | Art | Inhalt |
| --- | --- | --- |
| [Raucherstatus](StructureDefinition-mihub-pr-smoking-status.html) | Profil auf `ISiKRaucherStatus` (ISiK 6.0.0) | Raucherstatus mit LOINC 72166-2 und den Antworten des ValueSets von ISiK. Das Profil ändert die Vorgaben von ISiK nicht. |
| [Packungsjahre](StructureDefinition-mihub-pr-smoking-pack-years.html) | Profil auf `Observation` | Packungsjahre mit SNOMED CT 401201003 als Pflichtcode und LOINC 8664-5 als zusätzlichem Code für berichtete Werte. Der Wert ist eine Menge mit der UCUM-Annotation `{PackYears}` als Einheit, weil UCUM keine Einheit für Packungsjahre hat. Das Profil folgt dem Datenelement `packYearsCalculated` des Katalogs. |
| [Konsumabschnitt Zigaretten](StructureDefinition-mihub-pr-smoking-consumption-period.html) | Profil auf `Observation` | Zeitraum mit der durchschnittlichen Zahl der Zigaretten pro Tag, SNOMED CT 230056004, Einheit `/d`. Der Wert 0 beschreibt eine vollständige Rauchunterbrechung. Das Profil fasst die Datenelemente `cigaretteConsumptionPeriod`, `cigarettesPerDayInPeriod` und `smokingInterruptionPeriod` zusammen. |
| [Weiteres Tabak- oder Nikotinprodukt](StructureDefinition-mihub-pr-smoking-other-product.html) | Profil auf `Observation` | Ein Produkt außer Zigaretten als Text, mit Zeitraum und Menge, soweit bekannt. Es zählt weder für die Rauchdauer noch für die Packungsjahre. Das Profil folgt dem Datenelement `otherTobaccoNicotineProductUse` des Katalogs. |
| [Rechenweg der Packungsjahre](CodeSystem-mihub-cs-smoking-pack-years-method.html) | CodeSystem und [ValueSet](ValueSet-mihub-vs-smoking-pack-years-method.html) | Drei Rechenwege. Für sie gibt es keinen Standardcode. |
| [Raucherstatus: raucht nicht mehr](Observation-mihub-exa-smoking-status-former.html) | Beispiel | Synthetisch |
| [Packungsjahre: 30, jahrweise berechnet](Observation-mihub-exa-smoking-pack-years-30.html) | Beispiel | Synthetisch. Verweist auf die drei folgenden Abschnitte |
| [Konsumabschnitt: 1990 bis 2004](Observation-mihub-exa-smoking-consumption-1990-2004.html) | Beispiel | Synthetisch, 20 Zigaretten pro Tag |
| [Rauchunterbrechung: 2005 bis 2007](Observation-mihub-exa-smoking-interruption-2005-2007.html) | Beispiel | Synthetisch, 0 Zigaretten pro Tag |
| [Konsumabschnitt: 2008 bis 2017](Observation-mihub-exa-smoking-consumption-2008-2017.html) | Beispiel | Synthetisch, 30 Zigaretten pro Tag |
| [Packungsjahre: 25, Selbstschätzung](Observation-mihub-exa-smoking-pack-years-self-estimate.html) | Beispiel | Synthetisch |
| [Weiteres Produkt: E-Zigarette](Observation-mihub-exa-smoking-other-product-e-cigarette.html) | Beispiel | Synthetisch |

Die Datenelemente der Raucheranamnese stehen im logischen Modell [Datenelemente der Früherkennung](StructureDefinition-MiHUBScreeningDataElements.html), weil der Katalog sie in der Phase `screening` führt.

ISiK 6.0.0 enthält kein Profil für Packungsjahre. Deshalb definiert der Leitfaden dafür ein eigenes Profil.

### Rechenweg der Packungsjahre

Jeder Wert nennt in `method`, wie er entstanden ist. `performer` nennt die Praxis oder die Person, von der er stammt.

| Code | Rechenweg | Verwendung |
| --- | --- | --- |
| `yearly` | Für jedes Rauchjahr die durchschnittliche Zahl der Zigaretten pro Tag geteilt durch 20, über alle Jahre addiert. Konsum vor einer vollständigen Unterbrechung zählt nur, wenn sie weniger als zehn Jahre dauerte. | Anspruch auf die Früherkennung nach der [Lungenkrebs-Früherkennungs-Verordnung](https://www.gesetze-im-internet.de/lukrfr_herkv/), § 1 Abs. 2 |
| `simple-estimate` | Packungen pro Tag mal Raucherjahre | Anamnese im konventionellen Einstieg |
| `self-estimate` | Schätzung der Person selbst | Vorbereitung, zum Beispiel in einem Portal |

Bei `yearly` verweist `derivedFrom` auf die Konsumabschnitte. Fehlen sie, meldet die Validierung eine Warnung. Der Leitfaden prüft den Zahlenwert nicht nach.

Das Beispiel rechnet so: 1990 bis 2004 sind 15 Jahre mit 20 Zigaretten pro Tag, also 15 Packungsjahre. Die Unterbrechung von 2005 bis 2007 dauerte weniger als zehn Jahre, die Jahre davor zählen also mit. 2008 bis 2017 sind 10 Jahre mit 30 Zigaretten pro Tag, also weitere 15 Packungsjahre. Die Summe ist 30.

### Offene Punkte

Der Katalog der Datenelemente führt diese Punkte als offen. Die Profile legen sie nicht fest:

- Stichtag der Berechnung und Umgang mit angebrochenen Jahren
- Umgang mit selbst gedrehten Zigaretten
- Zählung eines andauernden Rauchstopps als Unterbrechung
- Zählung einer Unterbrechung, in der die Person ein anderes Produkt nutzt
- Einordnung von Nikotinersatz als weiteres Produkt oder als Arzneimittel

Der [Erhebungsbogen der Früherkennung](module-screening.html#erhebungsbogen) braucht für den ersten und den dritten Punkt eine Regel, um zu rechnen. Er behandelt einen andauernden Rauchstopp wie jede andere Unterbrechung. Das folgt der Auslegung des G-BA. Beide Regeln sind ein Vorschlag und fachlich zu bestätigen.

Die anrechenbare Rauchdauer (`creditableSmokingDurationYears`) ist ein eigenes Anspruchskriterium und gehört nicht zum Rechenweg der Packungsjahre. Ihr [Profil](StructureDefinition-mihub-pr-screening-smoking-duration.html) steht im Modul [Früherkennung](module-screening.html#profile).

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
