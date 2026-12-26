# Lung Cancer Patient Pathway FHIR Implementation Guide

> **Not for production use — AI-generated working basis.** This implementation guide was
> created by *vibe coding* with an AI coding agent, not by *augmented coding*:
> the content, scripts, workflows and documentation were generated largely
> autonomously and have not been reviewed line by line by a human. It is a
> working basis of the research group. Do not use it in production or in any
> clinical setting.

**FHIR-Implementierungsleitfaden für den Patientenpfad Lungenkrebs**

FHIR Implementation Guide of the MiHUB project. German is the default language of the guide and the binding text. Pages, titles and descriptions are translated into English.

| | |
| --- | --- |
| Package | `de.mihub.lung-cancer-pathway` |
| Canonical | `https://mihub.digital/fhir/lung-cancer-pathway` |
| FHIR version | R4 (4.0.1) |
| Licence | CC-BY-SA-4.0, see [LICENSE](LICENSE) and [NOTICE.md](NOTICE.md) |
| Status | Draft. Not approved for use in patient care, see [DISCLAIMER.md](DISCLAIMER.md) |

This repository was created from [mihub-fhir-ig-template](https://github.com/forschungsgruppe-digital-health/mihub-fhir-ig-template) v0.1.0.

## Build

```bash
bash scripts/build-local.sh          # prepare, SUSHI, IG Publisher
bash scripts/build-local.sh --sushi  # SUSHI only
node scripts/convention-check.mjs    # after SUSHI
node --test scripts/*.test.mjs
```

You need Node 22, Java 17 or newer and Ruby with Jekyll 4.4.1. [docs/build.md](docs/build.md) has the details, including packages without snapshots.

## Where things are

| Path | Content |
| --- | --- |
| `sushi-config.yaml`, `ig.ini` | configuration of the IG |
| `input/fsh` | profiles, extensions, value sets, examples in FHIR Shorthand |
| `input/pagecontent` | German pages |
| `input/translations/en` | English pages, menu and titles |
| `terminology/snomed-gps-allowlist.txt` | SNOMED CT codes the repository may contain |
| `docs/conventions.md` | identifiers, versions, language, terminology rules |

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Commits follow Conventional Commits. Use of AI tools is disclosed in [AI_USAGE.md](AI_USAGE.md).
