> **Preview, not the state of `main`.** This build shows the guide with a formal relation to CPG-on-FHIR 2.0.0. Start here: [CPG preview](cpg.html).
{: .ig-highlight .ig-highlight-grey}

This is the **Lung Cancer Patient Pathway FHIR Implementation Guide** of the MiHUB project. The guide is a draft and is not approved for use in patient care.

The guide transfers the [lung cancer patient pathway](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway), which the MiHUB project develops as a BPMN model, into FHIR R4 artifacts. The data elements of the pathway come from the [catalogue of data elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). The guide is a reference artifact for research, education and interoperability. It has not been clinically validated.

This version contains the division into [modules](modules.html), [logical models](logical-models.html) from the catalogue of data elements and first profiles in the modules [Smoking history](module-smoking.html) and [Pathway frame](module-pathway.html). The other modules contain no profiles yet.

> [TODO: Describe the audience and the scope of the guide.]
{: .ig-highlight .ig-highlight-grey}

### Structure

| Page | Content |
| --- | --- |
| [Modules](modules.html) | division by the sub-pathways of the patient pathway |
| [Guidance](guidance.html) | rules that apply to all profiles |
| [Profiles](profiles.html), [Extensions](extensions.html), [Logical models](logical-models.html) | data format |
| [Terminologies and licences](terminology.html) | value sets, code systems and the licences of their publishers |
| [Interfaces](interfaces.html) | actors, capability statements, operations |
| [Examples](examples.html) | synthetic example instances |

### Language

The German text is binding. The English version is a complete translation, see [Translation information](translationinfo.html).

### Publisher and licence

The publisher is MiHUB – Medical Informatics Hub (Forschungsgruppe Digital Health, TU Dresden). The content of this guide is licensed under `CC-BY-SA-4.0`. Codes of external code systems are subject to the terms of their publishers, see [Terminologies and licences](terminology.html).
