// ────────────────────────────────────────────────────────────
// IDMP Value Sets — Preferred Binding Strength
// ────────────────────────────────────────────────────────────

ValueSet: IdmpProductTypeVS
Id: idmp-product-type-vs
Title: "IDMP Product Type"
Description: "Types of medicinal products as classified under IDMP (e.g. Investigational, Authorized)."
* ^status = #active
* include codes from system $medicinal-product-type

ValueSet: IdmpDoseFormVS
Id: idmp-dose-form-vs
Title: "IDMP Dose Form (EDQM)"
Description: "Pharmaceutical dose forms for manufactured items, aligned with ISO 11239 and EDQM standard terms."
* ^status = #active
* include codes from system $edqm

ValueSet: IdmpRouteOfAdministrationVS
Id: idmp-route-of-administration-vs
Title: "IDMP Route of Administration (EDQM)"
Description: "Routes of administration aligned with ISO 11239 and EDQM standard terms."
* ^status = #active
* include codes from system $edqm

ValueSet: IdmpIngredientRoleVS
Id: idmp-ingredient-role-vs
Title: "IDMP Ingredient Role"
Description: "The role of an ingredient within a medicinal product (active, excipient, adjuvant, etc.)."
* ^status = #active
* include codes from system $ingredient-role

ValueSet: IdmpSubstanceCodeVS
Id: idmp-substance-code-vs
Title: "IDMP Substance Identifier (UNII)"
Description: "Substance identification codes — preferring FDA UNII. Alternative regional codes (e.g. CAS, GSID) are acceptable."
* ^status = #active
* include codes from system $unii

ValueSet: IdmpUnitOfPresentationVS
Id: idmp-unit-of-presentation-vs
Title: "IDMP Unit of Presentation"
Description: "Units of presentation for manufactured items (e.g. tablet, capsule, vial) per ISO 11239."
* ^status = #active
* include codes from system $unit-of-presentation

ValueSet: IdmpPackageTypeVS
Id: idmp-package-type-vs
Title: "IDMP Package Type"
Description: "Types of packaging for medicinal products (e.g. carton, blister, vial)."
* ^status = #active
* include codes from system $package-type

ValueSet: IdmpClassificationVS
Id: idmp-classification-vs
Title: "IDMP Product Classification (ATC)"
Description: "ATC classification codes for medicinal product categorization."
* ^status = #active
* include codes from system $atc

ValueSet: IdmpLegalStatusOfSupplyVS
Id: idmp-legal-status-of-supply-vs
Title: "IDMP Legal Status of Supply"
Description: "The legal status of supply of the medicinal product (e.g. prescription only, over the counter)."
* ^status = #active
* include codes from system $legal-status-of-supply
