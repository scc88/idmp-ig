# Technical Style Guide

This technical style guide defines the conventions used consistently across this Implementation Guide when building IDMP FHIR profiles.

## Profiling Conventions

1. **Strict Cardinality for Identity**: Core product definition attributes (such as `name` and identity constraints on `MedicinalProductDefinition`) use strict $1..1$ or $1..*$ cardinality.
2. **Slicing**:
   - Complex fields like product names are strictly sliced by part type (e.g. `InventedNamePart`, `ScientificNamePart`) using the `$medicinal-product-name-part-type` CodeSystem.
3. **Bindings**:
   - Terminology bindings in this core global profile are almost exclusively set to `preferred`. This strongly encourages the use of unified terminologies (like FDA UNII or UCUM) while permitting regional alternatives (like SPOR RMS codes) in derivative profiles.

## Identifiers
Always provide the identifier system. For globally recognized systems like UNII, use the URI defined in this IG's alias file (e.g., `http://fdasis.nlm.nih.gov`). For local identifiers (e.g. an internal company code), use a URI that resolves to a company namespace.
