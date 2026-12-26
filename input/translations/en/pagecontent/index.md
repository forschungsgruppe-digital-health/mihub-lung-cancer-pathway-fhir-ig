This is the **Lung Cancer Patient Pathway FHIR Implementation Guide** of the MiHUB project. The guide is a draft and is not approved for use in patient care.

The guide transfers the [lung cancer patient pathway](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway), which the MiHUB project develops as a BPMN model, into FHIR R4 artifacts. The data elements of the pathway come from the [catalogue of data elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). The guide is a reference artifact for research, education and interoperability. It has not been clinically validated.

This version contains the division into [modules](modules.html), [logical models](logical-models.html) from the catalogue of data elements and [profiles](profiles.html) in the modules [Pathway frame](module-pathway.html), [Smoking history](module-smoking.html), [Initial entry](module-entry.html) and [Early detection](module-screening.html). A draft of the sequence is available for all eight sub-pathways. It is derived from the BPMN models. Only the models for the [Initial entry](module-entry.html) and [Early detection](module-screening.html) are accepted so far, see [State of the sub-pathways](module-pathway.html#state-of-the-sub-pathways).

### Audience and scope

The guide is for people who develop or connect systems for the care of lung cancer or for research on it, and for experts who review the patient pathway and its data elements.

It applies to the lung cancer patient pathway of the MiHUB project in Germany and to FHIR R4. It describes sequences and data formats. It replaces neither a guideline nor a regulation, takes no clinical decision and defines no interface in this version.

> [TODO: Audience and scope are a proposal. The project has not decided on them yet.]
{: .ig-highlight .ig-highlight-grey}

### AI generation and state of the review {#ai-notice}

This guide was created with the AI agent Claude by Anthropic. Content, examples, scripts, texts and the English translation were generated largely autonomously. **The review by humans is pending.** Until then the guide is a working basis of the research group. It must not be used in production or in patient care.

| Check | State |
| --- | --- |
| Automatic checks with SUSHI, the IG Publisher and own tests | with every change |
| Technical review by humans | pending |
| Domain and clinical review | pending |
| Review of the English translation | pending |
| Legal review of the disclaimer | pending |

Details are in the [AI usage disclosure](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/blob/main/AI_USAGE.md) and in the [disclaimer](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/blob/main/DISCLAIMER.md).

### Structure

| Page | Content |
| --- | --- |
| [Modules](modules.html) | division by the sub-pathways of the patient pathway |
| [Guidance](guidance.html) | rules that apply to all profiles |
| [Related work and delimitation](related-work.html) | related specifications and points of contact |
| [Profiles](profiles.html), [Extensions](extensions.html), [Logical models](logical-models.html) | data format |
| [Terminologies and licences](terminology.html) | value sets, code systems and the licences of their publishers |
| [Interfaces](interfaces.html) | actors, capability statements, operations |
| [Examples](examples.html) | synthetic example instances |

### Language {#language-of-the-guide}

The German text is binding. Pages, titles and descriptions are also available in English. The page [Translation information](translationinfo.html) names what exists in German only.

### Publisher and licence

The publisher is MiHUB – Medical Informatics Hub (Forschungsgruppe Digital Health, TU Dresden). The content of this guide is licensed under `CC-BY-SA-4.0`. The guide transfers content of the [BPMN model](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway) (models under CC BY-SA 4.0) and of the [catalogue of data elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements) (content under CC BY 4.0) into FHIR and translates parts of it into English. Codes of external code systems are subject to the terms of their publishers, see [Terminologies and licences](terminology.html).
