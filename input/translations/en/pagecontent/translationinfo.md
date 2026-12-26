This guide is written in **German**, the default language of the IG. The German text is binding. The English version is under `/en/`. The language can be switched in the navigation bar.

The English version is maintained by hand in the repository:

| What is translated | Where it comes from |
| --- | --- |
| Pages | [`input/translations/en/pagecontent/`]({{site.data.repo.url}}/tree/{{site.data.repo.branch}}/input/translations/en/pagecontent), one file per page with the same name |
| Menu | `input/translations/en/includes/menu.xml` |
| Title and description of the IG, titles of the pages and of the artifacts, titles and descriptions of the examples | `.po` file under `input/translations/en` |
| Titles, descriptions and further texts in the artifacts | extension `translation` in the FSH sources, terms of code systems as `designation` |
| Texts of the base template | catalogues of `fhir2.base.template` |

A page without an English version appears in German under `/en/`. The convention check of the repository prevents that.

### German only

The following content appears in German in the English version as well:

- Labels and definitions of the data elements in the [logical models](logical-models.html). They come from the catalogue, which has no English texts. The tables of the sequences show these labels too.
- Names of the tasks in `code.text` of the activity definitions. They repeat the label in the BPMN model. The title is translated.
- Remarks on the mappings to other specifications
- Titles and versions of the guidelines and regulations
- Units of the time limits in the sequences and values in the examples, for example display names and notes
- The title of the guide in some notes of the IG Publisher, for example in the yellow box of every page

LOINC has no German translation for the answers on the smoking status. They are in English in both versions.

Please report translation issues as an issue in the repository.
