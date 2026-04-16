Profile: BundleIdmpLevel3
Parent: Bundle
Id: Bundle-idmp-level3
Title: "Bundle — IDMP Level 3 (Clinical Use)"
Description: """IDMP Level 3 Bundle: full IDMP data including clinical use definitions.

Extends Level 2 with ClinicalUseDefinition resources for structured indications,
contraindications, interactions, and warnings — enabling clinical decision
support and pharmacovigilance integration."""

* ^status = #active
* ^extension[+].url = "http://hl7.org/fhir/StructureDefinition/structuredefinition-wg"
* ^extension[=].valueCode = #brr

* type = #collection
* type ^short = "Always 'collection' for IDMP Bundles."
* timestamp 1..1
* identifier 1..1
* identifier.system 1..1
* identifier.value 1..1

* entry 9..*
* entry ^short = "Level 2 resources + at least one ClinicalUseDefinition."
* entry.resource 1..1
* entry.fullUrl 1..1
