// Equivalent to sections/appendix.tex.
// Heading numbering is switched to "A.1" style before this file is
// included (see main.typ), so top-level headings here become
// Appendix A, B, C, ...

= Framework Profiles <app:profiles>

This appendix gives further detail on the frameworks in scope, such as version histories and structure, that is not needed to read the mappings in the main text (see @chap:background).

== CIS Controls v8.1

Version 8.1 is described by CIS as an iterative update to version 8 @cis_v81. Its changes include the addition of the Govern function taken from NIST CSF 2.0, a realignment of its mappings to CSF 2.0, new and expanded glossary definitions, and revised asset classes.

== NIST Cybersecurity Framework 2.0

Version 2.0 was published on 26 February 2024 as NIST CSWP 29 and added the Govern function, which covers risk management strategy, roles and policy @nist_cswp29.

== SOC 2

SOC 2 is part of the System and Organization Controls services that certified public accountants provide for service organizations @aicpa_soc. The version in use is the 2017 Trust Services Criteria with the points of focus revised in 2022 @aicpa_tsc. The 2022 revision changed the guidance, not the criteria.

== ISO 22301

The requirements of ISO 22301:2019 apply to the business continuity management system, which is the part of an organization's management that prepares for, responds to and recovers from disruptive incidents, and not to the security program as a whole @iso_22301.

== ISO/IEC 27005

The guidance in ISO/IEC 27005:2022 covers the whole risk management cycle: assessment, treatment, communication, monitoring and review @iso_27005.

== HITRUST CSF

HITRUST CSF harmonizes sources including ISO/IEC 27001 and 27002, NIST SP 800-53 Rev. 5, HIPAA, PCI and GDPR, and is the control set behind HITRUST assessments and certifications @hitrust_csf. The workbook uses version 11.8.0, released in May 2026 @hitrust_v1180, which is organized in 14 control categories numbered 00 to 13, including one for privacy practices @hitrust_intro1180. Which requirement statements apply depends on the assessment type (e1, i1 or r2) @hitrust_assessments.

== MITRE ATT&CK

ATT&CK includes matrices for Enterprise, Mobile and ICS environments, with techniques and sub-techniques grouped under tactics, and associated mitigations and detections @mitre_attack. It is used as a foundation for threat models and methodologies. The mapping uses the Enterprise matrix of ATT&CK v20, released on 13 October 2026 @mitre_attack_updates.

== EU AI Act

High-risk AI systems are subject to strict obligations such as risk management, data quality, documentation and human oversight, transparency risk carries disclosure duties, and minimal risk has no specific rules @eu_ai_act_overview. The Regulation entered into force on 1 August 2024, and its obligations apply in stages @eu_ai_act_overview.

== NIST AI RMF 1.0

The NIST AI RMF was released on 26 January 2023 for voluntary use @nist_airmf. NIST states that the framework is being revised, so I record the version used in the workbook.

== GDPR

The GDPR has applied since 25 May 2018 @eu_gdpr.

== CCPA and CPRA

The CCPA took effect on 1 January 2020 @ca_civ_code_ccpa. The CPRA, approved by voters as Proposition 24 in 2020, amended the CCPA and added further consumer rights and business obligations, with most amendments in effect from 1 January 2023. The two are therefore one body of law.

== ISO/IEC 27701

The 2025 edition of ISO/IEC 27701 is the second edition, published in October 2025 @iso_27701. It replaces the 2019 edition, which has been withdrawn, and it is an independent management system standard. The analysis uses the 2025 edition.

= Mapping Tables

The full mapping tables are kept in the three workbooks in the folder `data/gap-analysis/` of the project repository: `SecuraTrack_Gap_Analys.xlsx` for the security analysis, `SecuraTrack_AI_Framework_Gap_Analysis.xlsx` for the AI analysis and `SecuraTrack_Privacy_Framework_Gap_Analysis.xlsx` for the privacy analysis. Each workbook has one sheet per framework, with the matching elements, coverage rating, gap type, reason and notes for every domain, and a comparison matrix of all frameworks in the analysis (see @sec:material). @tab:security-matrix, @tab:ai-matrix and @tab:privacy-matrix in @chap:results show the coverage ratings from these workbooks.

#cite(<ai_claude_background>, form: none)
#cite(<ai_claude_supervisor_feedback>, form: none)
