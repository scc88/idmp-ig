Profile: BundleIdmpLevel1
Parent: Bundle
Id: Bundle-idmp-level1
Title: "Bundle — IDMP Level 1 (Product Identity)"
Description: """IDMP Level 1 Bundle: the minimal viable IDMP dataset.

Contains the core product identity resources: MedicinalProductDefinition,
RegulatedAuthorization, and Organization. This level enables basic product
identification and regulatory lookup."""

* ^status = #active
* ^extension[+].url = "http://hl7.org/fhir/StructureDefinition/structuredefinition-wg"
* ^extension[=].valueCode = #brr

* type = #collection
* type ^short = "Always 'collection' for IDMP Bundles."
* timestamp 1..1
* timestamp ^short = "The date/time the Bundle was assembled."
* identifier 1..1
* identifier.system 1..1
* identifier.value 1..1
* identifier ^short = "Unique identifier for this IDMP Bundle."

* entry 3..*
* entry ^short = "At minimum: Organization + MedicinalProductDefinition + RegulatedAuthorization."
* entry.resource 1..1
* entry.fullUrl 1..1
