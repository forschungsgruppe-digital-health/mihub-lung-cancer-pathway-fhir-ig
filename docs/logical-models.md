# Logical models

The logical models under `input/fsh/logicals` are generated from the catalogue of data elements, repository [mihub-lung-cancer-pathway-data-elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). Do not edit them by hand. Change the catalogue and generate again.

```bash
git clone --branch dev https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements /tmp/data-elements
git -C /tmp/data-elements reset --hard 5a1c64c128417afecfe3d8ef355b8d533964b5bf
node scripts/generate-logical-models.mjs --catalog /tmp/data-elements --source-version dev
```

The script refuses a checkout that is not at the named tag or branch. Each generated file names it together with the commit in its header. Record a new version in `docs/source-versions.md` and on the page `logical-models.md`.

The commit is not a release. It follows v0.3.0-rc.1 and has two things that the release does not have: corrected references to the guidelines, and the assignment of the data elements to the tasks of the pathway models, which the maintainer approved on 2026-12-25. Names, labels, data types and cardinalities are the same in both. Move to the next release of the catalogue before the first release of this guide.

## What is taken over

| Catalogue | Logical model |
| --- | --- |
| `name` | name of the element |
| `label_de` | short text |
| `definition_de` | definition |
| `datatype` | type. `Reference` becomes `Reference(Resource)` |
| `cardinality` | cardinality |

Codes, units and guideline references are not taken over. Of the care process the script takes over only the references to the tasks, gateways and events of the BPMN models. It writes them to `mappings/catalogue-steps.csv`, see `docs/conventions.md`. The next section describes the mappings. Codes come later, after each code system has passed the checks of `docs/conventions.md`. SNOMED CT codes of the catalogue must be members of the Global Patient Set first.

Labels and definitions exist in German only. The titles and descriptions of the models are translated in the script.

## Mappings to other specifications

The script also writes `input/fsh/mappings/<module>.fsh`. SUSHI turns the entries into `mapping` elements of the logical models. Two sources feed them, and a third file limits them.

| Source | Specifications |
| --- | --- |
| `catalog/mappings.csv` of the catalogue | HL7 Europe Imaging Report, International Patient Summary, mCODE and six modules of the MII core data set: oncology, imaging, symptom, patient-reported outcomes, lung function, document. All other rows of the file are ignored |
| `mappings/european-models.csv` of this repository | EHDS logical models, HL7 Europe Common Cancer Model |
| `mappings/mapping-remarks.csv` of this repository | no mappings of its own, only remarks on entries of the other two |

The script keeps the name of the profile and the element paths. It drops codes, values and remarks of the catalogue, because they can contain licensed content. It fails when a row names an element that does not exist.

Some entries hold only for a part of the data element or only under a condition. The profile of a radiology report, for example, has no room for an endoscopy. `mappings/mapping-remarks.csv` says so for each entry concerned, and the script writes the remark into `mapping.comment`. The remarks summarise the notes of the catalogue and the content of the profiles in own words. They cover the five modules of the MII core data set besides oncology. The script fails when a remark matches no mapping.

The mappings are provisional and not clinically reviewed. An entry names the related place and claims no equivalence. Change the first source in the catalogue and the other two here, then generate again. `docs/analysis/A2-european-specifications.md` holds the reasons for the selection.

## Phases and modules

| Phase of the catalogue | Elements | Module of the guide | File |
| --- | --- | --- | --- |
| `followup` | 34 | `aftercare` | `input/fsh/logicals/aftercare.fsh` |
| `initialentry` | 12 | `entry` | `input/fsh/logicals/entry.fsh` |
| `palliative` | 20 | `palliative` | `input/fsh/logicals/palliative.fsh` |
| `screening` | 51 | `screening` | `input/fsh/logicals/screening.fsh` |
| `surveillance` | 20 | `treatment` | `input/fsh/logicals/treatment.fsh` |
| `primarycare` | 38 | `primarycare` | `input/fsh/logicals/primarycare.fsh` |

The catalogue keeps the elements of the smoking history in the phase `screening`. They are part of the model of the module `screening`. The profiles of the module `smoking` refer to them.

The maintainer decided on 2026-12-25 to assign the two phases by best fit. `primarycare` has a module of its own, because its elements serve the general practice along the whole pathway. `surveillance` is the monitoring during systemic therapy. It fits neither early detection nor primary care and belongs to the module `treatment`. The maintainer confirmed this on 2026-12-25.

## Licence

The catalogue is licensed under CC BY 4.0. `NOTICE.md` names it as a source. All elements have the status `AuthorDraft` in the catalogue and are not clinically reviewed.

## Identifiers

The models are named `MiHUB<Module>DataElements`. Id, name and the root of the element paths are the same word without hyphens. The maintainer decided on 2026-12-25 to follow the models of the EHDS, of HL7 Europe and of xShare here. `docs/conventions.md` holds the comparison and rule C8 checks the names.
