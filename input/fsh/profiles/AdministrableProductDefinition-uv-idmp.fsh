Profile: AdministrableProductDefinitionUvIdmp
Parent: AdministrableProductDefinition
Id: AdministrableProductDefinition-uv-idmp
Title: "AdministrableProductDefinition (IDMP)"
Description: """Constrained profile for AdministrableProductDefinition aligned with
ISO 11616 (Pharmaceutical Products) and ISO 11239.

Represents the pharmaceutical product in its final administrable form — the
form that is ready to be given to the patient (which may differ from the
manufactured dose form, e.g. powder → solution after reconstitution)."""

* ^status = #active
* ^extension[+].url = "http://hl7.org/fhir/StructureDefinition/structuredefinition-wg"
* ^extension[=].valueCode = #brr

// ── Identifier (PhPID — Pharmaceutical Product Identifier) ──
* identifier 1..*
* identifier.system 1..1
* identifier.value 1..1
* identifier ^short = "Pharmaceutical Product Identifier (PhPID) per ISO 11616."

// ── Status ──
* status 1..1
* status ^short = "The lifecycle status."

// ── Subject (link to MedicinalProductDefinition) ──
* formOf 1..*
* formOf ^short = "The medicinal product(s) this administrable form relates to."

// ── Administrable Dose Form ──
* administrableDoseForm 1..1
* administrableDoseForm.coding 1..1
* administrableDoseForm.coding.system 1..1
* administrableDoseForm.coding.code 1..1
* administrableDoseForm.coding.display 1..1
* administrableDoseForm ^short = "The administrable dose form (e.g. solution for injection — ISO 11239)."

// ── Unit of Presentation ──
* unitOfPresentation ^short = "The unit of presentation for the administrable product."

// ── Produced From ──
* producedFrom ^short = "The manufactured item(s) from which this administrable form is derived."

// ── Route of Administration (ISO 11239) ──
* routeOfAdministration 1..*
* routeOfAdministration.code 1..1
* routeOfAdministration.code.coding 1..1
* routeOfAdministration.code.coding.system 1..1
* routeOfAdministration.code.coding.code 1..1
* routeOfAdministration.code.coding.display 1..1
* routeOfAdministration.code ^short = "The route of administration (e.g. oral, subcutaneous — ISO 11239 / EDQM)."
* routeOfAdministration.firstDose ^short = "The first dose to administer."
* routeOfAdministration.maxSingleDose ^short = "The maximum single dose."
* routeOfAdministration.maxDosePerDay ^short = "The maximum dose per day."
