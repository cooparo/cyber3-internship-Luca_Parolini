// Background chapter.

#import "/setup/macros.typ": todo

= Background <chap:background>

This chapter introduces the concepts needed to read the rest of the report. It first explains what governance, risk and compliance (GRC) means for a platform such as SecuraTrack, then describes the main types of framework that appear in the analysis, and finally gives a short profile of each framework in scope, grouped into security, AI and privacy. The profiles state what each framework is for, not how well it performs. This matters later, because a framework's purpose largely explains its coverage of the SecuraTrack domains.

== Governance, Risk and Compliance <sec:grc>

GRC describes the combined activities an organization uses to direct its security and technology work (governance), to identify and treat threats to its objectives (risk management), and to show that it meets internal policies and external obligations (compliance). In practice these activities rely on frameworks: published documents that name the topics an organization should address, and sometimes the evidence it should be able to show.

Compliance work usually starts from an external reason. A customer may ask for an attestation report, a regulator may impose legal obligations, or the organization may choose a framework to structure its own program. Each reason leads to a different framework, and a single organization often ends up with several. The same technical fact, such as multi-factor authentication being enforced for administrators, can satisfy a requirement in one framework and only support a requirement in another. A compliance platform that collects such facts from security tools has to decide which requirements each fact belongs to. This is the problem the SecuraTrack taxonomy is meant to solve, and it is the reason a mapping between the taxonomy and each framework is useful.

== Types of Framework <sec:framework-types>

The frameworks in this report do not all serve the same purpose, and comparing them without accounting for that would be misleading. I group them into the types below. The grouping is my own working classification, based on how each source describes itself, and several frameworks fit more than one type.

- *Control catalogs* list specific safeguards to implement. The CIS Controls are the clearest example.
- *Outcome and risk management frameworks* describe desired outcomes and a way to organize risk management, without prescribing exact technical controls. NIST CSF 2.0 and the NIST AI RMF belong here.
- *Attestation criteria* define what an independent auditor evaluates. SOC 2 is based on the AICPA Trust Services Criteria and results in an examination report, not a certificate of implementation.
- *Governance frameworks* describe how an organization directs and manages information and technology. COBIT 2019 is the example.
- *Management system standards and guidance* describe how to establish and run a managed process, for example business continuity (ISO 22301), information security risk management (ISO/IEC 27005), an AI management system (ISO/IEC 42001) or a privacy information management system (ISO/IEC 27701).
- *Integrated control sets* combine requirements from many sources into one assessable set. HITRUST CSF is the example.
- *Threat knowledge bases* describe adversary behavior and are used to inform defense, not to define governance requirements. MITRE ATT&CK is the example.
- *Regulation* sets legal obligations. The EU AI Act and the GDPR are EU regulations, and the CCPA is a California state law.

@tab:framework-types lists the frameworks in scope with their version and the type I assign to each. For the security and AI frameworks the version is the one recorded in the workbooks. The privacy frameworks have not been mapped yet.

#figure(
  table(
    columns: (auto, auto, 1fr),
    align: (left, left, left),
    table.header([*Framework*], [*Version used*], [*Type*]),
    [CIS Controls], [v8.1], [Control catalog],
    [NIST CSF], [2.0], [Outcome and risk management framework],
    [SOC 2], [Trust Services Criteria], [Attestation criteria],
    [COBIT], [2019], [Governance framework],
    [ISO 22301], [#todo[edition]], [Management system standard],
    [ISO/IEC 27005], [2022], [Risk management guidance],
    [HITRUST CSF], [v11.8.0], [Integrated control set],
    [MITRE ATT&CK], [#todo[version]], [Threat knowledge base],
    [EU AI Act], [Regulation (EU) 2024/1689], [Regulation],
    [NIST AI RMF], [1.0], [Outcome and risk management framework],
    [ISO/IEC 42001], [2023], [Management system standard],
    [GDPR], [Regulation (EU) 2016/679], [Regulation],
    [CCPA], [As amended by the CPRA], [Regulation (state law)],
    [ISO/IEC 27701], [#todo[edition]], [Management system standard],
  ),
  caption: [Frameworks in scope, their versions and the type assigned in this report.],
) <tab:framework-types>

== Frameworks for Security, Risk and Governance <sec:profiles-security>

=== CIS Controls v8.1

The CIS Controls are a prioritized set of safeguards published by the Center for Internet Security. Version 8.1 is described by CIS as an iterative update to version 8 @cis_v81. Its changes include the addition of the Govern function taken from NIST CSF 2.0, a realignment of its mappings to CSF 2.0, new and expanded glossary definitions, and revised asset classes. Because the Controls are written as concrete safeguards, they tend to map closely to technical domains such as access control, asset management and vulnerability management.

=== NIST Cybersecurity Framework 2.0

NIST CSF 2.0 is a framework for managing cybersecurity risk @nist_csf2. It is organized around six functions: Govern, Identify, Protect, Detect, Respond and Recover. It describes outcomes and leaves the choice of controls to the organization. Version 2.0 was published in February 2024 and added the Govern function, which covers risk management strategy, roles and policy. #todo[Confirm the publication date and cite the CSF 2.0 document itself (NIST CSWP 29), not only the web page.]

=== SOC 2

SOC 2 is part of the System and Organization Controls services that certified public accountants provide for service organizations @aicpa_soc. A SOC 2 examination evaluates a service organization against the AICPA Trust Services Criteria, which cover five areas: security, availability, processing integrity, confidentiality and privacy. The result is a report issued by an independent auditor. For a software company, a SOC 2 report is typically something customers request, which makes it a compliance target that is driven by the market and not by regulation. #todo[Cite the Trust Services Criteria document and check the statement about customer requests. Add the difference between report types only if it is needed later.]

=== COBIT 2019

COBIT 2019 is ISACA's framework for the governance and management of enterprise information and technology @isaca_cobit. Its core model contains 40 governance and management objectives. COBIT is concerned with how an organization directs and controls technology, including alignment with business goals, risk, resources and performance measurement, and less with specific technical safeguards. I therefore expect its strongest coverage in the governance, risk and performance domains of the taxonomy.

=== ISO 22301 <sec:iso22301>

ISO 22301 specifies requirements for a business continuity management system, which is the part of an organization's management that prepares for, responds to and recovers from disruptive incidents. #todo[Add the official ISO citation and confirm the edition. The ISO page could not be retrieved while writing this chapter.] Its scope is resilience and continuity. Many security domains in the taxonomy, such as secure configuration or application security, are outside what the standard is meant to address. In the workbook this shows as a larger number of domains marked not applicable.

=== ISO/IEC 27005

ISO/IEC 27005 gives guidance on information security risk management. The workbook uses the 2022 edition. It is guidance for carrying out the risk assessment and risk treatment requirements of ISO/IEC 27001, and it is not a standard an organization is certified against. It describes a risk process and defines no security controls, which are selected from ISO/IEC 27001 Annex A or other sources during risk treatment. In the workbook this shows as 10 of the 24 domains marked not applicable, all of them control domains such as access management, cryptography and network security. #todo[Add the official ISO citation and check this description against it. The clause references come from my own reading recorded in the workbook.]

=== HITRUST CSF

HITRUST describes the HITRUST CSF as a unified control library that harmonizes many standards and regulations into one set of controls, including ISO/IEC 27001 and 27002, NIST SP 800-53 Rev. 5, HIPAA, PCI and GDPR @hitrust_csf. It is the control set behind HITRUST assessments and certifications. Because it is built from other frameworks, it is itself an example of the harmonization that this project addresses from the platform side. The workbook uses version 11.8.0, which is organized in 14 control categories numbered 00 to 13, including one for privacy practices. Which requirement statements apply depends on the assessment type (e1, i1 or r2), so the depth of coverage varies with the assessment an organization chooses. #todo[Cite a HITRUST source for the v11.8.0 structure and the assessment types.]

=== MITRE ATT&CK

MITRE ATT&CK is a knowledge base of adversary tactics and techniques based on real-world observations @mitre_attack. It includes matrices for Enterprise, Mobile and ICS environments, with techniques and sub-techniques grouped under tactics, and associated mitigations and detections. It is used as a foundation for threat models and methodologies. It is not a governance framework and does not define requirements for an organization to meet. A low coverage rating against the governance-oriented domains of the taxonomy is therefore expected, and I do not read it as a weakness of ATT&CK. The mapping uses the Enterprise matrix. #todo[Record the ATT&CK version used. The Framework Inventory sheet leaves it blank.]

== Frameworks for Artificial Intelligence <sec:profiles-ai>

The second analysis in this project covers three AI frameworks of different types: a regulation, a voluntary risk framework and a management system standard. Using a separate taxonomy for them is justified by their focus on AI governance, risk, transparency, human oversight and lifecycle management, which the security taxonomy does not capture.

=== EU AI Act

The EU AI Act is Regulation (EU) 2024/1689 @eu_ai_act. It takes a risk-based approach and distinguishes four levels: unacceptable risk, which is prohibited, high risk, which is subject to strict obligations such as risk management, data quality, documentation and human oversight, transparency risk, which carries disclosure duties, and minimal risk, which has no specific rules @eu_ai_act_overview. The Regulation entered into force on 1 August 2024, and its obligations apply in stages @eu_ai_act_overview. Which obligations apply to an organization depends on its role, the type of AI system or model, and the risk classification. For the mapping, this means that a requirement not applying to a given actor is recorded as not applicable and is not treated as a gap.

=== NIST AI RMF 1.0

The NIST AI Risk Management Framework was released on 26 January 2023 for voluntary use @nist_airmf. It is organized around four functions: Govern, Map, Measure and Manage. NIST states that the framework is being revised, so I record the version used in the workbook @nist_airmf.

=== ISO/IEC 42001:2023

ISO/IEC 42001:2023 is a management system standard for AI @iso_42001. It applies at the level of the organization and asks it to establish, implement, maintain and continually improve an AI management system. #todo[Verify this description against the official ISO page, which could not be retrieved while writing this chapter. The standard text is licensed, so cite only what is publicly stated.]

== Frameworks for Privacy and Data Protection <sec:profiles-privacy>

The third analysis covers three privacy and data protection frameworks: an EU regulation, a US state law and a management system standard. It is planned for the remaining weeks of the internship, so the profiles below only state what each framework is for. Privacy already appears at the edges of the security analysis. The security taxonomy has one domain for data protection and privacy (ST-05), the SOC 2 criteria include a privacy category, and HITRUST CSF has a control category for privacy practices. A dedicated analysis is needed because these frameworks ask for things a security taxonomy does not capture, such as a legal basis for processing and the rights of the individuals the data is about.

=== GDPR

The General Data Protection Regulation is Regulation (EU) 2016/679 @eu_gdpr. It has applied since 25 May 2018 and protects natural persons with regard to the processing of their personal data. It places obligations on controllers and processors, including principles for processing, the rights of data subjects, security of processing, notification of personal data breaches and data protection impact assessments. Only some of these are security requirements in the sense of the other frameworks in this report.

=== CCPA and CPRA

The California Consumer Privacy Act is a California state law that gives consumers rights over the personal information that businesses collect about them @ca_oag_ccpa. It took effect on 1 January 2020. The California Privacy Rights Act, approved by voters as Proposition 24 in 2020, amended the CCPA and added further consumer rights and business obligations, with most amendments in effect from 1 January 2023. The two are therefore one body of law, and I refer to it as the CCPA as amended by the CPRA. #todo[Check the dates and the description against the cited page and the statute text before the analysis starts.]

=== ISO/IEC 27701

ISO/IEC 27701 specifies requirements and guidance for a privacy information management system. The 2019 edition was written as an extension to ISO/IEC 27001 and ISO/IEC 27002. A revised edition was published in October 2025 as a standalone management system standard. #todo[Decide which edition the analysis uses, add the official ISO citation and verify the statement about the 2025 edition against it. It is based on secondary sources.]

#cite(<ai_claude_background>, form: none)
#cite(<ai_claude_privacy_update>, form: none)
