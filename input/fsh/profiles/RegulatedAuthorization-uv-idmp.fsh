Profile: RegulatedAuthorizationUvIdmp
Parent: RegulatedAuthorization
Id: RegulatedAuthorization-uv-idmp
Title: "RegulatedAuthorization (IDMP)"
Description: """Constrained profile for RegulatedAuthorization aligned with ISO 11615.

Captures the marketing authorization (product license) — including the
authorization number, holder, regulatory authority, validity period, and
the legal basis of the authorization."""

* ^status = #active
* ^extension[+].url = "http://hl7.org/fhir/StructureDefinition/structuredefinition-wg"
* ^extension[=].valueCode = #brr

// ── Identifier (Authorization Number) ──
* identifier 1..*
* identifier.system 1..1
* identifier.value 1..1
* identifier ^short = "The marketing authorization number."

// ── Subject ──
* subject 1..1
* subject ^short = "The MedicinalProductDefinition this authorization applies to."

// ── Type ──
* type 1..1
* type.coding 1..1
* type.coding.system 1..1
* type.coding.code 1..1
* type.coding.display 1..1
* type ^short = "The type of regulated authorization (e.g. Marketing Authorization)."

// ── Region / Country ──
* region 1..*
* region.coding 1..1
* region.coding.system 1..1
* region.coding.code 1..1
* region.coding.display 1..1
* region ^short = "The country or region of authorization."

// ── Status ──
* status 1..1
* status.coding 1..1
* status.coding.system 1..1
* status.coding.code 1..1
* status ^short = "The status of the authorization (e.g. active, withdrawn)."

// ── Status Date ──
* statusDate ^short = "Date of status change."

// ── Validity Period ──
* validityPeriod ^short = "The period of authorization validity."

// ── Holder ──
* holder 1..1
* holder ^short = "The organization holding the marketing authorization (MAH)."

// ── Regulator ──
* regulator ^short = "The regulatory authority that granted the authorization."

// ── Basis ──
* basis ^short = "The legal or regulatory basis for the authorization (e.g. full application, generic)."
