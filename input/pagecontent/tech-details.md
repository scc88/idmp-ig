<!-- TECHNICAL STYLES and PORTAL PAGES -->

<h2 style="font-size:1.35em; font-weight:700; color:#111827; margin-bottom:16px;">Technical Content</h2>

<p>This implementation guide defines data models that can be hosted on FHIR REST servers.</p>

<h3 style="margin-bottom:10px;">FHIR Server Search Parameters</h3>
<p>To effectively query IDMP data, standard FHIR search parameters should be supported by the server:</p>
<ul>
  <li><code>_id</code></li>
  <li><code>identifier</code></li>
  <li><code>name</code> (on MedicinalProductDefinition, SubstanceDefinition)</li>
  <li><code>subject</code> (on RegulatedAuthorization, ClinicalUseDefinition)</li>
</ul>

<p>For more details on query structures, consult the Level 4 guidance.</p>
