// Module pathway. Points from an input or output of a step to the data element
// of a logical model of this guide. A DataRequirement of FHIR R4 states the type
// of a resource and has no place for the meaning of the data.
Extension: MiHUB_EXT_Pathway_DataElement
Id: mihub-ext-pathway-data-element
Title: "Datenelement"
Description: "Datenelement eines logischen Modells dieses Leitfadens, das ein Schritt des Pfads braucht oder erzeugt. Fordert der Schritt eine Untersuchung oder Leistung nur an, ist der Typ der Angabe `ServiceRequest`."
* insert Publisher
* insert Translation(^title, en, "Data element")
* insert Translation(^description, en, [["Data element of a logical model of this guide that a step of the pathway needs or produces. If the step only asks for an examination or a service, the type of the entry is `ServiceRequest`."]])
* ^status = #draft
* ^experimental = true
* ^context.type = #element
* ^context.expression = "DataRequirement"
* insert Translation(. ^short, en, "Data element")
* insert Translation(. ^definition, en, [["Data element of a logical model of this guide that a step of the pathway needs or produces. If the step only asks for an examination or a service, the type of the entry is `ServiceRequest`."]])
* extension contains
    element 1..1 MS and
    label 1..1 MS
* extension[element] ^short = "Adresse des Datenelements im logischen Modell"
* insert Translation(extension[element] ^short, en, "Address of the data element in the logical model")
* extension[element].value[x] only uri
* extension[element].value[x] 1..1
* extension[label] ^short = "Bezeichnung des Datenelements im logischen Modell"
* insert Translation(extension[label] ^short, en, "Label of the data element in the logical model")
* extension[label].value[x] only string
* extension[label].value[x] 1..1
