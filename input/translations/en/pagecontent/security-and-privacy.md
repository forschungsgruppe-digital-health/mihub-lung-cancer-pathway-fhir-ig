This guide describes sequences and data formats. It replaces neither a data protection concept nor a security concept of the systems that implement it.

The artifacts describe health data in the sense of Article 9 of the GDPR. That includes the information about smoking. The [catalogue of data elements](logical-models.html) lists open questions on data protection for 40 of the 175 data elements, mostly on the legal basis, the consent and the access.

So far the guide defines three consents of the screening: to the [transmission of the findings to the practice](StructureDefinition-mihub-pr-screening-transmission-consent.html), to the [further use of the data](StructureDefinition-mihub-pr-screening-data-use-consent.html) and to the [low-dose CT](StructureDefinition-mihub-pr-screening-ct-consent.html). For the further use, legal basis, text and receiving body are open.

The family history contains data on third parties. That is why the profile [Cancer in the family](StructureDefinition-mihub-pr-entry-family-member-cancer.html) excludes name, date of birth and date of death of the relative. All examples are synthetic.

> [TODO: Name the requirements for authentication, authorisation, audit logging and consent as far as the guide defines them.]
{: .ig-highlight .ig-highlight-grey}
