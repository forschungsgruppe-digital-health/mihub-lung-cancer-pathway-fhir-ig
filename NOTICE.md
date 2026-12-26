# Notice

Copyright 2026 Forschungsgruppe Digital Health, Technische Universität Dresden.

The content of this guide is licensed under CC-BY-SA-4.0, see [LICENSE](LICENSE). [REUSE.toml](REUSE.toml) maps the licences file by file.

## Origin

The repository was created from **mihub-fhir-ig-template** v0.1.0 (CC BY 4.0). Scripts, workflows and the documents `docs/build.md`, `docs/conventions.md` and `docs/workflows.md` come from there. That template is derived in part from mii-kds-module-template v1.0.3 of the Medical Informatics Initiative (CC BY 4.0).

The pages use the publisher template **ig-template-mihub** v0.1.0 (CC0 1.0, https://github.com/forschungsgruppe-digital-health/ig-template-mihub), which is derived from ig-template-mii-kds v1.4.2 of the Medical Informatics Initiative (CC0 1.0). `input/includes/fragment-header.html` is a copy of one of its fragments with the notice on AI generation added. `input/liquid/plandefinition-action.html` is a changed copy of a file of fhir2.base.template 1.1.1 by HL7 (CC0 1.0), on which the template rests.

The division into modules follows the BPMN model of the lung cancer patient pathway, **mihub-lung-cancer-pathway** v0.7.0-rc.3 (https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway), models licensed under CC BY-SA 4.0. The guide refers to the models and does not contain them. The workflow definitions, `mappings/bpmn-tasks.csv` and `mappings/bpmn-branches.csv` take over ids, names, participants, order and conditions of the tasks and gateways from all nine models, changed into FHIR and translated into English. The data elements come from **mihub-lung-cancer-pathway-data-elements** (https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). The logical models under `input/fsh/logicals` are generated from its catalogue (content CC BY 4.0), see [docs/logical-models.md](docs/logical-models.md). The code systems in `input/fsh/codesystems/screening.fsh` and `screening-data-elements.fsh`, descriptions of the profiles of the screening and questions of the questionnaire for the eligibility check take over value lists and definitions of the same catalogue, changed and translated into English. [docs/source-versions.md](docs/source-versions.md) records the versions.

The tables on guidelines and `mappings/step-sources.csv` name numbers, grades and pages of the S3 guidelines and of Onkopedia. They describe the content in own words and hold no text of a guideline.

TODO(MS): name further sources of the content of this guide and their licences when content is added.

## Not covered by the licence of this repository

- Names and logos of MiHUB, the Medical Informatics Initiative, NUM-DIZ and HL7. FHIR® is a registered trade mark of Health Level Seven International.
- Codes and content of external code systems. They are subject to the terms of their publishers. This includes SNOMED CT (SNOMED International), LOINC (Regenstrief Institute) and the classifications of the BfArM. The page "Terminologien und Lizenzen" of the guide lists the code systems in use.
