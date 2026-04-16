<!-- IDMP LEVEL 3 — Build Guide -->

<div style="background:#fffbeb; border:1px solid #fde68a; border-left:4px solid #d97706; border-radius:8px; padding:12px 18px; margin-bottom:24px; font-size:.85em; color:#78350f; display:flex; gap:10px; align-items:flex-start;">
  <span style="flex-shrink:0; font-size:1em;">📋</span>
  <span><strong>Pre-requisites:</strong> Complete <a href="build-idmp2.html" style="color:#92400e; font-weight:600;">Level 2 Product Composition</a> before adding clinical use data. Level 3 <em>extends</em> Level 2.</span>
</div>

<h2 style="font-size:1.35em; font-weight:700; color:#111827; margin-bottom:8px;">What is IDMP Level 3?</h2>
<p style="color:#374151; font-size:.94em; line-height:1.7; margin-bottom:28px;">Level 3 adds <strong>structured clinical use data</strong> — authorized indications, contraindications, drug interactions, and special warnings. This enables clinical decision support systems to automatically flag unsafe prescriptions and ensure pharmacovigilance integration.</p>

<h2 style="font-size:1.35em; font-weight:700; color:#111827; margin-bottom:20px;">Step-by-Step Workflow</h2>

<!-- STEP 1: Indication -->
<div style="display:flex; gap:16px; margin-bottom:20px; align-items:flex-start;">
  <div style="flex-shrink:0; width:36px; height:36px; border-radius:50%; background:#003087; color:#fff; display:flex; align-items:center; justify-content:center; font-size:.85em; font-weight:700; margin-top:2px;">1</div>
  <div style="flex:1; background:#fff; border:1px solid #e5e7eb; border-radius:8px; overflow:hidden;">
    <div style="padding:14px 20px 10px; border-bottom:1px solid #e5e7eb; background:#f9fafb;"><div style="font-weight:700; color:#111827; font-size:.97em;">Create ClinicalUseDefinition — Indication</div></div>
    <div style="padding:14px 20px;">
      <p style="font-size:.88em; color:#374151; line-height:1.7; margin-bottom:14px;">For each authorized therapeutic indication, create a ClinicalUseDefinition of type <code style="font-size:.8em; color:#0891b2;">indication</code>. Link it to the MedicinalProductDefinition via <code style="font-size:.8em; color:#0891b2;">subject</code>.</p>
      <table style="width:100%; border-collapse:collapse; font-size:.84em;">
        <thead><tr style="background:#003087; color:#fff;">
          <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left; width:35%;">Field</th>
          <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left;">What to enter</th>
        </tr></thead>
        <tbody>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">type</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">"indication"</td></tr>
          <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">indication.diseaseSymptomProcedure</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Coded disease (SNOMED CT or MedDRA)</td></tr>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">indication.intendedEffect</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Treatment / Prevention / Diagnosis</td></tr>
        </tbody>
      </table>
    </div>
  </div>
</div>

<!-- STEP 2: Contraindication -->
<div style="display:flex; gap:16px; margin-bottom:20px; align-items:flex-start;">
  <div style="flex-shrink:0; width:36px; height:36px; border-radius:50%; background:#003087; color:#fff; display:flex; align-items:center; justify-content:center; font-size:.85em; font-weight:700; margin-top:2px;">2</div>
  <div style="flex:1; background:#fff; border:1px solid #e5e7eb; border-radius:8px; overflow:hidden;">
    <div style="padding:14px 20px 10px; border-bottom:1px solid #e5e7eb; background:#f9fafb;"><div style="font-weight:700; color:#111827; font-size:.97em;">Create ClinicalUseDefinition — Contraindication</div></div>
    <div style="padding:14px 20px;">
      <p style="font-size:.88em; color:#374151; line-height:1.7;">For each contraindication, create a ClinicalUseDefinition of type <code style="font-size:.8em; color:#0891b2;">contraindication</code>. Include the condition that precludes use (e.g. known hypersensitivity, severe hepatic impairment).</p>
    </div>
  </div>
</div>

<!-- STEP 3: Interaction -->
<div style="display:flex; gap:16px; margin-bottom:20px; align-items:flex-start;">
  <div style="flex-shrink:0; width:36px; height:36px; border-radius:50%; background:#003087; color:#fff; display:flex; align-items:center; justify-content:center; font-size:.85em; font-weight:700; margin-top:2px;">3</div>
  <div style="flex:1; background:#fff; border:1px solid #e5e7eb; border-radius:8px; overflow:hidden;">
    <div style="padding:14px 20px 10px; border-bottom:1px solid #e5e7eb; background:#f9fafb;"><div style="font-weight:700; color:#111827; font-size:.97em;">Create ClinicalUseDefinition — Interaction</div></div>
    <div style="padding:14px 20px;">
      <p style="font-size:.88em; color:#374151; line-height:1.7;">For each known drug-drug or drug-food interaction, create a ClinicalUseDefinition of type <code style="font-size:.8em; color:#0891b2;">interaction</code>. Specify the interacting substance, effect, and management recommendation.</p>
    </div>
  </div>
</div>

<!-- STEP 4: Warning -->
<div style="display:flex; gap:16px; margin-bottom:20px; align-items:flex-start;">
  <div style="flex-shrink:0; width:36px; height:36px; border-radius:50%; background:#003087; color:#fff; display:flex; align-items:center; justify-content:center; font-size:.85em; font-weight:700; margin-top:2px;">4</div>
  <div style="flex:1; background:#fff; border:1px solid #e5e7eb; border-radius:8px; overflow:hidden;">
    <div style="padding:14px 20px 10px; border-bottom:1px solid #e5e7eb; background:#f9fafb;"><div style="font-weight:700; color:#111827; font-size:.97em;">Create ClinicalUseDefinition — Warning</div></div>
    <div style="padding:14px 20px;">
      <p style="font-size:.88em; color:#374151; line-height:1.7;">For special warnings and precautions for use, create a ClinicalUseDefinition of type <code style="font-size:.8em; color:#0891b2;">warning</code>. Include black box warnings, risk management measures, and precautionary advice.</p>
    </div>
  </div>
</div>

<!-- STEP 5: Validate -->
<div style="display:flex; gap:16px; margin-bottom:28px; align-items:flex-start;">
  <div style="flex-shrink:0; width:36px; height:36px; border-radius:50%; background:#003087; color:#fff; display:flex; align-items:center; justify-content:center; font-size:.85em; font-weight:700; margin-top:2px;">5</div>
  <div style="flex:1; background:#fff; border:1px solid #e5e7eb; border-radius:8px; overflow:hidden;">
    <div style="padding:14px 20px 10px; border-bottom:1px solid #e5e7eb; background:#f9fafb;"><div style="font-weight:700; color:#111827; font-size:.97em;">Add to Bundle and validate</div></div>
    <div style="padding:14px 20px;">
      <p style="font-size:.88em; color:#374151; line-height:1.7; margin-bottom:14px;">Add all ClinicalUseDefinition resources to the Level 3 Bundle. Validate against the <a href="StructureDefinition-Bundle-idmp-level3.html" style="color:#2563eb; font-weight:600;">Level 3 FHIR Profile</a>.</p>
    </div>
  </div>
</div>

<hr style="border:none; border-top:1px solid #e5e7eb; margin:28px 0;"/>

<h2 style="font-size:1.1em; font-weight:700; color:#111827; margin-bottom:12px;">What's next?</h2>
<div style="display:grid; grid-template-columns:1fr 1fr; gap:14px;">
  <a href="build-idmp4.html" style="text-decoration:none; background:#fff; border:1px solid #bfdbfe; border-left:4px solid #2563eb; border-radius:8px; padding:16px 20px; display:block;">
    <div style="font-size:.72em; font-weight:700; text-transform:uppercase; letter-spacing:.1em; color:#2563eb; margin-bottom:4px;">Next →</div>
    <div style="font-weight:700; color:#111827; margin-bottom:4px;">Level 4 Connected Ecosystem</div>
    <div style="font-size:.82em; color:#6b7280;">Explore API patterns for querying IDMP data and integrating with ePI, pharmacovigilance, and supply chain systems.</div>
  </a>
  <a href="build-idmp2.html" style="text-decoration:none; background:#f9fafb; border:1px solid #e5e7eb; border-radius:8px; padding:16px 20px; display:block;">
    <div style="font-size:.72em; font-weight:700; text-transform:uppercase; letter-spacing:.1em; color:#6b7280; margin-bottom:4px;">← Previous</div>
    <div style="font-weight:700; color:#111827; margin-bottom:4px;">Level 2 Product Composition</div>
    <div style="font-size:.82em; color:#6b7280;">Return to the composition level.</div>
  </a>
</div>
