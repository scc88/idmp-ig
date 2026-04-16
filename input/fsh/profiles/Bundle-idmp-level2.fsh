Profile: BundleIdmpLevel2
Parent: Bundle
Id: Bundle-idmp-level2
Title: "Bundle — IDMP Level 2 (Product Composition)"
Description: """IDMP Level 2 Bundle: full product composition data.

Extends Level 1 with ManufacturedItemDefinition, AdministrableProductDefinition,
PackagedProductDefinition, Ingredient, and SubstanceDefinition — providing a
complete description of the product's physical form, packaging, and composition."""

* ^status = #active
* ^extension[+].url = "http://hl7.org/fhir/StructureDefinition/structuredefinition-wg"
* ^extension[=].valueCode = #brr

* type = #collection
* type ^short = "Always 'collection' for IDMP Bundles."
* timestamp 1..1
* identifier 1..1
* identifier.system 1..1
* identifier.value 1..1

* entry 8..*
* entry ^short = "Level 1 resources + ManufacturedItemDefinition + AdministrableProductDefinition + PackagedProductDefinition + Ingredient + SubstanceDefinition."
* entry.resource 1..1
* entry.fullUrl 1..1
