// Logbook: weekly objectives and progress, as requested by the
// university supervisor. Placed at the end of the report and does
// not count towards the report's page limit.
//
// Heading numbering is left inherited from main.typ (the "A.1" style
// set before the appendix include), so this chapter continues the
// letter sequence right after Appendix A, becoming "B".

#import "/setup/macros.typ": logbook-table

= Logbook

#cite(<ai_claude_logbook>, form: none)

// Add one entry per week: (week number, (objective bullets), (progress bullets)).
#logbook-table(entries: (
  (
    1,
    ("Onboarding and platform familiarization",),
    (
      "Completed onboarding and became familiar with the SecuraTrack platform.",
    ),
  ),
  (
    2,
    ("Continue onboarding and platform familiarization",),
    (
      "Gained working familiarity with the SecuraTrack platform.",
      "Weekly meeting with SecuraTrack (Tuesday).",
    ),
  ),
  (
    3,
    ("Review the CIS Controls framework ahead of the gap analysis",),
    (
      "Read the CIS Controls framework and built familiarity with it.",
      "Weekly meeting with SecuraTrack (Tuesday).",
    ),
  ),
  (
    4,
    (
      "Populate the CIS Controls v8.1 mapping in the Cross-Framework Gap Analysis",
    ),
    (
      "Mapped the SecuraTrack domain taxonomy against CIS Controls v8.1 in the gap-analysis spreadsheet.",
      "Weekly meeting with SecuraTrack (Tuesday).",
    ),
  ),
  (
    5,
    ("Populate the EU AI Act mapping in the AI Framework Gap Analysis",),
    (
      "Mapped the SecuraTrack AI control taxonomy against the EU AI Act in the AI-framework gap-analysis spreadsheet.",
      "Weekly meeting with SecuraTrack (Tuesday).",
    ),
  ),
  (
    6,
    ("Populate the NIST AI RMF mapping in the AI Framework Gap Analysis",),
    (
      "Mapped the SecuraTrack AI control taxonomy against the NIST AI RMF in the AI-framework gap-analysis spreadsheet.",
      "Weekly meeting with SecuraTrack (Tuesday).",
    ),
  ),
  (
    7,
    ("Populate the NIST CSF 2.0 mapping in the Cross-Framework Gap Analysis",),
    (
      "Mapped the SecuraTrack domain taxonomy against NIST CSF 2.0 in the gap-analysis spreadsheet.",
      "Weekly meeting with SecuraTrack (Tuesday).",
    ),
  ),
  (
    8,
    (
      "Populate the SOC 2 mapping in the Cross-Framework Gap Analysis",
      "Populate the ISO/IEC 42001 mapping in the AI Framework Gap Analysis",
    ),
    (
      "Mapped the SecuraTrack domain taxonomy against SOC 2 in the gap-analysis spreadsheet.",
      "Mapped the SecuraTrack AI control taxonomy against ISO/IEC 42001 in the AI-framework gap-analysis spreadsheet, completing the EU AI Act / NIST AI RMF / ISO 42001 comparison.",
      "Weekly meeting with SecuraTrack (Tuesday).",
    ),
  ),
  (
    9,
    (
      "Populate the COBIT 2019 and ISO 22301 mappings in the Cross-Framework Gap Analysis",
      "Review the securatrack.ai web application for functional and data-consistency issues",
    ),
    (
      "Mapped the SecuraTrack domain taxonomy against COBIT 2019 and ISO 22301 in the gap-analysis spreadsheet.",
      "Reviewed the securatrack.ai web application and reported functional and data-consistency findings to SecuraTrack, including incomplete NIST CSF 2.0 subcategories and incorrect EU AI Act article references in the framework content.",
      "Weekly meeting with SecuraTrack (Tuesday).",
    ),
  ),
  (
    10,
    (
      "Populate the ISO 27005 and HITRUST CSF mappings in the Cross-Framework Gap Analysis",
    ),
    (
      "Mapped the SecuraTrack domain taxonomy against ISO 27005 and HITRUST CSF in the gap-analysis spreadsheet.",
      "Weekly meeting with SecuraTrack (Wednesday).",
    ),
  ),
  (
    11,
    (
      "Populate the MITRE ATT&CK mapping in the Cross-Framework Gap Analysis",
      "Draft the report chapters and prepare the first version for the supervisors",
    ),
    (
      "Mapped the SecuraTrack domain taxonomy against MITRE ATT&CK v20 (Enterprise) in the gap-analysis spreadsheet and completed the comparison matrix covering all eight security frameworks.",
      "Drafted the introduction and background chapters of the report, with sources and access dates for the framework profiles, including the privacy and data protection frameworks (GDPR, CCPA/CPRA, ISO/IEC 27701).",
    ),
  ),
  (
    12,
    (
      "Set up a Privacy Framework Gap Analysis for CCPA/CPRA, GDPR and ISO/IEC 27701, analogous to the security gap analysis",
    ),
    (
      "Created the privacy gap-analysis workbook with a taxonomy of 20 common SecuraTrack privacy domains, a framework inventory with the platform control counts (CCPA/CPRA 57, GDPR 49, ISO/IEC 27701 58) and official sources, and the coverage and gap-type scales reused from the security gap analysis.",
      "Recorded open issues for SecuraTrack, including which ISO/IEC 27701 edition (2019 or 2025) the platform implements and the need to export the actual platform control IDs.",
    ),
  ),
  (
    13,
    (
      "Populate the CCPA/CPRA, GDPR and ISO/IEC 27701 mappings in the Privacy Framework Gap Analysis",
    ),
    (
      "Mapped the SecuraTrack privacy domains against CCPA/CPRA (Cal. Civ. Code and CPPA regulations), GDPR articles and ISO/IEC 27701 controls (2025 and 2019 numbering), with coverage, gap type and reasoning per domain.",
      "Filled in the privacy comparison matrix across the three frameworks.",
    ),
  ),
))
