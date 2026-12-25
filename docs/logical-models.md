# Logical models

The logical models under `input/fsh/logicals` are generated from the catalogue of data elements, repository [mihub-lung-cancer-pathway-data-elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). Do not edit them by hand. Change the catalogue and generate again.

```bash
git clone --branch v0.2.0-rc.1 https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements /tmp/data-elements
node scripts/generate-logical-models.mjs --catalog /tmp/data-elements --source-version v0.2.0-rc.1
```

The script refuses a checkout that is not at the named tag. Each generated file names the tag and the commit in its header. Record a new version in `docs/source-versions.md`.

## What is taken over

| Catalogue | Logical model |
| --- | --- |
| `name` | name of the element |
| `label_de` | short text |
| `definition_de` | definition |
| `datatype` | type. `Reference` becomes `Reference(Resource)` |
| `cardinality` | cardinality |

Codes, units, mappings to other standards, guideline references and the care process are not taken over. Codes come later, after each code system has passed the checks of `docs/conventions.md`. SNOMED CT codes of the catalogue must be members of the Global Patient Set first.

Labels and definitions exist in German only. The titles and descriptions of the models are translated in the script.

## Phases and modules

| Phase of the catalogue | Elements in v0.2.0-rc.1 | Module of the guide | File |
| --- | --- | --- | --- |
| `followup` | 34 | `aftercare` | `input/fsh/logicals/aftercare.fsh` |
| `palliative` | 20 | `palliative` | `input/fsh/logicals/palliative.fsh` |
| `surveillance` | 20 | open | none |
| `primarycare` | 38 | open | none |
| `screening` | 0 | `screening`, `smoking` | none |

TODO(MS): assign the phases `surveillance` and `primarycare` to modules of the guide. The guide has no module for either of them. The catalogue has no elements for screening and smoking history yet, so the module `smoking` has profiles but no logical model.

## Licence

The catalogue is licensed under CC BY 4.0. `NOTICE.md` names it as a source. All elements have the status `AuthorDraft` in the catalogue and are not clinically reviewed.

## Known warnings

The IG Publisher reports the warning `eld-20` for every element of a logical model. The path of an element starts with the id of the model, and the ids of this guide contain hyphens (`mihub-lm-<module>-<name>`, rule C8). The warning says that code generators may fail on such paths.

TODO(MS): decide whether logical models get an id without hyphens as an exception to rule C8.
