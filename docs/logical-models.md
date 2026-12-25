# Logical models

The logical models under `input/fsh/logicals` are generated from the catalogue of data elements, repository [mihub-lung-cancer-pathway-data-elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). Do not edit them by hand. Change the catalogue and generate again.

```bash
git clone --branch v0.3.0-rc.1 https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements /tmp/data-elements
node scripts/generate-logical-models.mjs --catalog /tmp/data-elements --source-version v0.3.0-rc.1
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

Codes, units, guideline references and the care process are not taken over. The next section describes the mappings. Codes come later, after each code system has passed the checks of `docs/conventions.md`. SNOMED CT codes of the catalogue must be members of the Global Patient Set first.

Labels and definitions exist in German only. The titles and descriptions of the models are translated in the script.

## Mappings to other specifications

The script also writes `input/fsh/mappings/<module>.fsh`. SUSHI turns the entries into `mapping` elements of the logical models. Two sources feed them.

| Source | Specifications |
| --- | --- |
| `catalog/mappings.csv` of the catalogue | HL7 Europe Imaging Report, International Patient Summary, mCODE and six modules of the MII core data set: oncology, imaging, symptom, patient-reported outcomes, lung function, document. All other rows of the file are ignored |
| `mappings/european-models.csv` of this repository | EHDS logical models, HL7 Europe Common Cancer Model |

The script keeps the name of the profile and the element paths. It drops codes, values and remarks of the catalogue, because they can contain licensed content. It fails when a row names an element that does not exist.

The catalogue names the profiles of the module lung function by their address in the ballot version. The final version 2027.0.0 uses another address with the same profile names. The script accepts the old address as `formerBase` and writes the current one. Remove `formerBase` once the catalogue names the current address.

The mappings are provisional and not clinically reviewed. An entry names the related place and claims no equivalence. Change the first source in the catalogue and the second one here, then generate again. `docs/analysis/A2-european-specifications.md` holds the reasons for the selection.

## Phases and modules

| Phase of the catalogue | Elements in v0.3.0-rc.1 | Module of the guide | File |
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
