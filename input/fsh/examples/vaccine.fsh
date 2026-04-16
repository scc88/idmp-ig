// ────────────────────────────────────────────────────────────
// VACCINE — Level 2: Product Composition (Example)
// ────────────────────────────────────────────────────────────

Instance: MedicinalProduct-Vaccine
InstanceOf: MedicinalProductDefinitionUvIdmp
Usage: #example
Title: "Medicinal Product: Influenza Vaccine"
Description: "Influenza vaccine."
* identifier.system = "http://ema.europa.eu/fhir/mpId"
* identifier.value = "EU-10000-VACCINE"
* type = $medicinal-product-type#MedicinalProduct "Medicinal Product"
* domain = $medicinal-product-domain#Human "Human use"
* status = $publication-status#active "Active"
* combinedPharmaceuticalDoseForm = $edqm#11201000 "Solution for injection"
* legalStatusOfSupply = $legal-status-of-supply#100000072084 "Medicinal product subject to medical prescription"
* classification.coding = $atc#J07BB02 "influenza, inactivated, split virus or surface antigen"
* name.productName = "Fluarix Tetra suspension for injection in pre-filled syringe"
* name.part[0].part = "Influenza vaccine (split virion, inactivated)"
* name.part[=].type = $medicinal-product-name-part-type#ScientificNamePart "Scientific Name Part"
* name.part[1].part = "Fluarix Tetra"
* name.part[=].type = $medicinal-product-name-part-type#InventedNamePart "Invented Name Part"
* name.part[2].part = "Suspension for injection in pre-filled syringe"
* name.part[=].type = $medicinal-product-name-part-type#DoseFormPart "Dose Form Part"
* name.usage.country = $m49#150 "Europe"
* name.usage.language = urn:ietf:bcp:47#en "English"

Instance: Substance-FluAntigen
InstanceOf: SubstanceDefinitionUvIdmp
Usage: #example
Title: "Substance: Influenza Antigen"
Description: "Influenza antigen substance definition."
* identifier.system = $unii
* identifier.value = "XX-FLU-ANTIGEN" // Pseudo-UNII for example
* status = $publication-status#active "Active"
* name[0].name = "Influenza virus surface antigens (haemagglutinin and neuraminidase)"
* name[0].type.coding.system = "http://hl7.org/fhir/substance-name-type"
* name[0].type.coding.code = #INN
* name[0].type.coding.display = "INN"

Instance: Bundle-IDMP-Level2-Vaccine
InstanceOf: BundleIdmpLevel2
Usage: #example
Title: "Bundle: Level 2 Composition (Vaccine)"
Description: "A Level 2 IDMP Bundle containing influenza vaccine."
* type = #collection
* timestamp = "2026-04-16T10:00:00Z"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:68cf7b31-92ce-4eaf-bacc-3d0d82937e12"
* entry[0].fullUrl = "http://example.org/Organization/Org-AcmePharma"
* entry[0].resource = Org-AcmePharma
* entry[1].fullUrl = "http://example.org/MedicinalProductDefinition/MedicinalProduct-Vaccine"
* entry[1].resource = MedicinalProduct-Vaccine
* entry[2].fullUrl = "http://example.org/RegulatedAuthorization/Authorization-Paracetamol"
* entry[2].resource = Authorization-Paracetamol
* entry[3].fullUrl = "http://example.org/ManufacturedItemDefinition/ManufacturedItem-Paracetamol-Tablet"
* entry[3].resource = ManufacturedItem-Paracetamol-Tablet
* entry[4].fullUrl = "http://example.org/AdministrableProductDefinition/AdministrableProduct-Paracetamol-Oral"
* entry[4].resource = AdministrableProduct-Paracetamol-Oral
* entry[5].fullUrl = "http://example.org/PackagedProductDefinition/PackagedProduct-Paracetamol-Blister"
* entry[5].resource = PackagedProduct-Paracetamol-Blister
* entry[6].fullUrl = "http://example.org/Ingredient/Ingredient-Paracetamol-500"
* entry[6].resource = Ingredient-Paracetamol-500
* entry[7].fullUrl = "http://example.org/SubstanceDefinition/Substance-FluAntigen"
* entry[7].resource = Substance-FluAntigen
