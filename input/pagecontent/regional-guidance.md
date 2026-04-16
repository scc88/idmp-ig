<!-- REGIONAL GUIDANCE -->

<h2 style="font-size:1.35em; font-weight:700; color:#111827; margin-bottom:8px;">Regional Guidance and Extensibility</h2>
<p style="color:#374151; font-size:.94em; line-height:1.7; margin-bottom:28px;">The Global Core IDMP FHIR Implementation Guide is designed to be the foundational layer upon which regulatory authorities build their jurisdiction-specific implementation guides. It defines the universal 80% — the elements common to every health system worldwide.</p>

<h3 style="font-size:1.15em; font-weight:700; color:#111827; margin-bottom:12px;">How to Extend this Guide</h3>
<p style="color:#374151; font-size:.94em; line-height:1.7; margin-bottom:16px;">National Regulatory Authorities (NRAs) or Regional Agencies (like the EMA) should create their own specific IGs that declare a dependency on this Global Core IDMP IG. In those regional guides, you can:</p>
<ul style="font-size:.9em; color:#374151; line-height:1.6; margin-bottom:32px;">
  <li><strong>Tighten bindings</strong>: Change <code>preferred</code> terminology bindings to <code>required</code>, enforcing the use of your regional dictionary (e.g., forcing EMA SPOR RMS lists in Europe).</li>
  <li><strong>Add mandatory extensions</strong>: Require jurisdiction-specific data, such as a localized legal status of supply extension or specific packaging identifiers (like a National Drug Code).</li>
  <li><strong>Strengthen cardinality</strong>: Take elements that are <code>0..1</code> in this global core and make them <code>1..1</code> for your national submissions.</li>
</ul>

<div style="background:#eff6ff; border:1px solid #bfdbfe; border-left:4px solid #2563eb; border-radius:8px; padding:12px 18px; margin-bottom:24px; font-size:.85em; color:#1e40af;">
  <strong>Relationship to the EMA EU IDMP Guide:</strong> The EMA has undertaken significant work defining EU IDMP implementation via SPOR. This global guide does <strong>not</strong> replace the EMA IG. Rather, the architecture envisions that future versions of the EMA IG will conceptually act as a derived profile of this global standard, substituting global systems (like UNII) with regional systems (like EU SMS) where necessary.
</div>
