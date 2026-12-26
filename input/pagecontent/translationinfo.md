Dieser Leitfaden ist auf **Deutsch** verfasst, der Standardsprache des IG. Verbindlich ist der deutsche Text. Die englische Fassung steht unter `/en/`. Die Sprache lässt sich in der Navigationsleiste umschalten.

Die englische Fassung wird im Repository von Hand gepflegt:

| Was übersetzt wird | Woher es kommt |
| --- | --- |
| Seiten | [`input/translations/en/pagecontent/`]({{site.data.repo.url}}/tree/{{site.data.repo.branch}}/input/translations/en/pagecontent), eine Datei je Seite mit gleichem Namen |
| Menü | `input/translations/en/includes/menu.xml` |
| Titel und Beschreibung des IG, Titel der Seiten und der Artefakte, Titel und Beschreibungen der Beispiele | `.po`-Datei unter `input/translations/en` |
| Titel, Beschreibungen und weitere Texte in den Artefakten | Extension `translation` in den FSH-Quellen, Bezeichnungen in CodeSystems als `designation` |
| Texte des Basis-Templates | Kataloge von `fhir2.base.template` |

Eine Seite ohne englische Fassung erscheint unter `/en/` auf Deutsch. Die Konventionsprüfung des Repositorys verhindert das.

### Nur auf Deutsch

Diese Inhalte erscheinen auch in der englischen Fassung auf Deutsch:

- Bezeichnungen und Definitionen der Datenelemente in den [logischen Modellen](logical-models.html). Sie stammen aus dem Katalog, der keine englischen Texte enthält. Auch die Tabellen der Abläufe zeigen diese Bezeichnungen.
- Namen der Aufgaben in `code.text` der Aktivitätsdefinitionen. Sie geben die Beschriftung im BPMN-Modell wieder. Der Titel ist übersetzt.
- Anmerkungen der Zuordnungen zu anderen Spezifikationen
- Titel und Fassung der Leitlinien und Rechtsgrundlagen
- Einheiten der Fristen in den Abläufen und Werte in den Beispielen, zum Beispiel Anzeigenamen und Notizen
- der Titel des Leitfadens in einzelnen Hinweisen des IG Publishers, zum Beispiel im gelben Kasten jeder Seite

LOINC bietet für die Antworten zum Raucherstatus keine deutsche Übersetzung. Sie sind in beiden Fassungen englisch.

Rückmeldungen zur Übersetzung bitte als Issue im Repository.
