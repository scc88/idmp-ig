Profile: OrganizationUvIdmp
Parent: Organization
Id: Organization-uv-idmp
Title: "Organization (IDMP)"
Description: """Constrained profile for Organization aligned with IDMP conventions.

Used to represent the Marketing Authorization Holder (MAH), manufacturer,
distributor, or regulatory authority involved in the medicinal product
lifecycle. Supports SPOR OMS identifiers and DUNS numbers."""

* ^status = #active
* ^extension[+].url = "http://hl7.org/fhir/StructureDefinition/structuredefinition-wg"
* ^extension[=].valueCode = #brr

// ── Identifier (SPOR OrgID, DUNS, national ID) ──
* identifier 1..*
* identifier.system 1..1
* identifier.value 1..1
* identifier ^short = "Organization identifier — SPOR OMS ID, DUNS number, or national equivalent."

// ── Active ──
* active 1..1

// ── Type ──
* type 1..*
* type.coding 1..1
* type.coding.system 1..1
* type.coding.code 1..1
* type.coding.display 1..1
* type ^short = "The role of the organization (e.g. MAH, Manufacturer, Regulator)."

// ── Name ──
* name 1..1
* name ^short = "The full legal name of the organization."

// ── Contact ──
* contact ^short = "Contact details — address, phone, email."
* contact.address ^short = "Physical or postal address."
* contact.telecom ^short = "Telephone, email, or website."
