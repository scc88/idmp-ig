<!-- TERMINOLOGY -->

<h2 style="font-size:1.35em; font-weight:700; color:#111827; margin-bottom:8px;">Terminology Systems</h2>
<p style="color:#374151; font-size:.94em; line-height:1.7; margin-bottom:28px;">This implementation guide enforces the use of specific, internationally recognized terminologies where possible, with allowances for regional alternatives via <code>preferred</code> bindings. Data creators are highly encouraged to map their local vocabularies to these standardized systems to enable global interoperability.</p>

<div style="display:grid; grid-template-columns:1fr; gap:20px; margin-bottom:36px;">
  <!-- UNII -->
  <div style="background:#fff; border:1px solid #e5e7eb; border-radius:8px; padding:20px;">
    <h3 style="font-size:1.1em; font-weight:700; color:#003087; margin-bottom:8px;">Substances: FDA UNII</h3>
    <p style="font-size:.85em; color:#374151; margin-bottom:10px;">The <strong>Unique Ingredient Identifier (UNII)</strong> is a non-proprietary, free, unique, unambiguous identifier assigned to substances based on their molecular structure. We prefer UNII for all substance codes.</p>
    <div style="background:#f9fafb; border:1px solid #e5e7eb; padding:10px 14px; font-family:monospace; font-size:.8em; color:#111827;">System: <code>http://fdasis.nlm.nih.gov</code></div>
  </div>

  <!-- USAN -->
  <div style="background:#fff; border:1px solid #e5e7eb; border-radius:8px; padding:20px;">
    <h3 style="font-size:1.1em; font-weight:700; color:#003087; margin-bottom:8px;">Substance Names: INN and USAN</h3>
    <p style="font-size:.85em; color:#374151; margin-bottom:10px;">We expect substance names to be specified using both the WHO <strong>International Nonproprietary Name (INN)</strong> and the <strong>United States Adopted Name (USAN)</strong>, as appropriate for the jurisdiction.</p>
  </div>

  <!-- EDQM -->
  <div style="background:#fff; border:1px solid #e5e7eb; border-radius:8px; padding:20px;">
    <h3 style="font-size:1.1em; font-weight:700; color:#003087; margin-bottom:8px;">Dose Forms and Routes: EDQM Standard Terms</h3>
    <p style="font-size:.85em; color:#374151; margin-bottom:10px;">The <strong>European Directorate for the Quality of Medicines & HealthCare (EDQM)</strong> provides Standard Terms for pharmaceutical dose forms, routes of administration, and containers. This aligns with ISO 11239.</p>
    <div style="background:#f9fafb; border:1px solid #e5e7eb; padding:10px 14px; font-family:monospace; font-size:.8em; color:#111827;">System: <code>http://standardterms.edqm.eu</code></div>
  </div>

  <!-- UCUM -->
  <div style="background:#fff; border:1px solid #e5e7eb; border-radius:8px; padding:20px;">
    <h3 style="font-size:1.1em; font-weight:700; color:#003087; margin-bottom:8px;">Units of Measurement: UCUM</h3>
    <p style="font-size:.85em; color:#374151; margin-bottom:10px;">The <strong>Unified Code for Units of Measure (UCUM)</strong> is exclusively used for expressing formulation strength, shelf life durations, and component characteristics, aligning with ISO 11240.</p>
    <div style="background:#f9fafb; border:1px solid #e5e7eb; padding:10px 14px; font-family:monospace; font-size:.8em; color:#111827;">System: <code>http://unitsofmeasure.org</code></div>
  </div>

  <!-- ATC -->
  <div style="background:#fff; border:1px solid #e5e7eb; border-radius:8px; padding:20px;">
    <h3 style="font-size:1.1em; font-weight:700; color:#003087; margin-bottom:8px;">Classification: ATC</h3>
    <p style="font-size:.85em; color:#374151; margin-bottom:10px;">The <strong>Anatomical Therapeutic Chemical (ATC)</strong> classification system, controlled by the WHO, is the preferred system for classifying the medicinal product.</p>
    <div style="background:#f9fafb; border:1px solid #e5e7eb; padding:10px 14px; font-family:monospace; font-size:.8em; color:#111827;">System: <code>http://www.whocc.no/atc</code></div>
  </div>
</div>
