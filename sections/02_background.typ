// Background chapter.

#import "/setup/macros.typ": todo, todo-sup

= Background <chap:background>

This chapter introduces the concepts needed to read the rest of the report. It first explains what governance, risk and compliance (GRC) means for a platform such as SecuraTrack, then describes the main types of framework that appear in the analysis, and finally gives a short profile of each framework in scope, grouped into security, AI and privacy. The profiles describe what each framework is for without judging how well it performs, because a framework's purpose largely explains how well it covers the SecuraTrack domains.

== Governance, Risk and Compliance <sec:grc>

GRC describes the combined activities an organization uses to direct its security and technology work (governance), to identify and treat threats to its objectives (risk management), and to show that it meets internal policies and external obligations (compliance). In practice these activities rely on frameworks: published documents that name the topics an organization should address, and sometimes the evidence it should be able to show.

Compliance work usually starts from an external reason. A customer may ask for an attestation report, a regulator may impose legal obligations, or the organization may choose a framework to structure its own program. Each reason leads to a different framework, and a single organization often ends up with several. The same technical fact, such as multi-factor authentication being enforced for administrators, can satisfy a requirement in one framework and only support a requirement in another. A compliance platform that collects such facts from security tools has to decide which requirements each fact belongs to. The SecuraTrack taxonomy is meant to solve this problem, which is why a mapping between the taxonomy and each framework is useful.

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

@tab:framework-types lists the frameworks in scope with the version recorded in the workbooks, the type I assign to each, and what each is for. The purpose largely explains how much of the SecuraTrack taxonomy a framework can be expected to cover. The sections after the table give only what matters for interpreting the mappings. Version histories and further detail are in @app:profiles[Appendix].

#figure(
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (auto, auto, 1fr, 1fr),
      align: left,
      inset: 5pt,
      table.header([*Framework*], [*Version used*], [*Type*], [*Purpose*]),
      table.cell(colspan: 4)[_Security, risk and governance (24 security domains)_],
      [CIS Controls], [v8.1], [Control catalog], [Prioritized technical safeguards],
      [NIST CSF], [2.0], [Outcome and risk management framework], [Outcomes for managing cybersecurity risk],
      [SOC 2], [Trust Services Criteria], [Attestation criteria], [Criteria for an independent auditor's report],
      [COBIT], [2019], [Governance framework], [Governance and management of enterprise IT],
      [ISO 22301], [2019], [Management system standard], [Business continuity management],
      [ISO/IEC 27005], [2022], [Risk management guidance], [Information security risk management],
      [HITRUST CSF], [v11.8.0], [Integrated control set], [One assessable control set built from many sources],
      [MITRE ATT&CK], [v20 (Enterprise)], [Threat knowledge base], [Adversary tactics and techniques],
      table.cell(colspan: 4)[_Artificial intelligence (22 AI domains)_],
      [EU AI Act], [Regulation (EU) 2024/1689], [Regulation], [Legal obligations for AI by risk level],
      [NIST AI RMF], [1.0], [Outcome and risk management framework], [Voluntary AI risk management],
      [ISO/IEC 42001], [2023], [Management system standard], [AI management system],
      table.cell(colspan: 4)[_Privacy and data protection (20 privacy domains)_],
      [GDPR], [Regulation (EU) 2016/679], [Regulation], [Protection of personal data in the EU],
      [CCPA], [As amended by the CPRA], [Regulation (state law)], [Consumer privacy rights in California],
      [ISO/IEC 27701], [2025], [Management system standard], [Privacy information management system],
    )
  },
  caption: [Frameworks in scope, their versions, the type assigned in this report and their purpose.],
) <tab:framework-types>

== Frameworks for Security, Risk and Governance <sec:profiles-security>

=== CIS Controls v8.1

The CIS Controls are a prioritized set of safeguards published by the Center for Internet Security @cis_v81. Because they are written as concrete safeguards, they tend to map closely to technical domains such as access control, asset management and vulnerability management.

=== NIST Cybersecurity Framework 2.0

NIST CSF 2.0 is a framework for managing cybersecurity risk, organized around six functions: Govern, Identify, Protect, Detect, Respond and Recover @nist_csf2 @nist_cswp29. It describes outcomes and leaves the choice of controls to the organization, so it tends to cover domains broadly but with little technical detail.

=== SOC 2

A SOC 2 examination evaluates a service organization against the AICPA Trust Services Criteria, which cover security, availability, processing integrity, confidentiality and privacy @aicpa_soc @aicpa_tsc. The result is a report issued by an independent auditor, not a list of controls to implement.

=== COBIT 2019

COBIT 2019 is ISACA's framework for the governance and management of enterprise information and technology, with 40 governance and management objectives @isaca_cobit. It is concerned with how an organization directs and controls technology more than with specific technical safeguards, so I expect its strongest coverage in the governance, risk and performance domains of the taxonomy.

=== ISO 22301 <sec:iso22301>

ISO 22301:2019 specifies requirements for a business continuity management system @iso_22301. Its scope is resilience and continuity, so it asks for little on technical safeguards such as access control or cryptography.

=== ISO/IEC 27005

ISO/IEC 27005:2022 gives guidance on managing information security risks within an information security management system based on ISO/IEC 27001 @iso_27005. It describes a risk management process and does not prescribe technical control measures.

=== HITRUST CSF

HITRUST CSF is a unified control library that harmonizes many standards and regulations into one set of controls @hitrust_csf. Because it is built from other frameworks, it is itself an example of the harmonization that this project addresses from the platform side. Which requirements apply depends on the assessment type @hitrust_assessments, so the depth of coverage varies with the assessment an organization chooses.

=== MITRE ATT&CK

MITRE ATT&CK is a knowledge base of adversary tactics and techniques based on real-world observations @mitre_attack. It does not define requirements for an organization to meet. A low coverage rating against the governance-oriented domains of the taxonomy is therefore expected, and I do not read it as a weakness of ATT&CK.

== Frameworks for Artificial Intelligence <sec:profiles-ai>

The second analysis covers three AI frameworks of different types: a regulation, a voluntary risk framework and a management system standard. They get their own taxonomy because they focus on AI governance, risk, transparency, human oversight and lifecycle management, which the security taxonomy does not capture.

=== EU AI Act

The EU AI Act, Regulation (EU) 2024/1689, takes a risk-based approach with four levels: unacceptable, high, transparency and minimal risk @eu_ai_act @eu_ai_act_overview. Which obligations apply depends on the organization's role, the type of AI system and its risk level. In the mapping, a requirement that does not apply to a given actor is recorded as not applicable and is not treated as a gap.

=== NIST AI RMF 1.0

The NIST AI Risk Management Framework is a voluntary framework organized around four functions: Govern, Map, Measure and Manage @nist_airmf.

=== ISO/IEC 42001:2023

ISO/IEC 42001:2023 is a management system standard for AI @iso_42001. It applies at the level of the organization and asks it to establish, implement, maintain and continually improve an AI management system.

== Frameworks for Privacy and Data Protection <sec:profiles-privacy>

The third analysis covers three privacy and data protection frameworks: an EU regulation, a US state law and a management system standard. Privacy already appears at the edges of the security analysis. The security taxonomy has one domain for data protection and privacy (ST-05), the SOC 2 criteria include a privacy category, and HITRUST CSF has a control category for privacy practices. A dedicated analysis is needed because these frameworks ask for things a security taxonomy does not capture, such as a legal basis for processing and the rights of the individuals the data is about. It therefore uses its own taxonomy of 20 privacy domains.

=== GDPR

The General Data Protection Regulation, Regulation (EU) 2016/679, protects natural persons with regard to the processing of their personal data @eu_gdpr. It places obligations on controllers and processors, including principles for processing, the rights of data subjects, security of processing, breach notification and data protection impact assessments. Only some of these are security requirements in the sense of the other frameworks in this report.

=== CCPA and CPRA

The California Consumer Privacy Act gives consumers rights over the personal information that businesses collect about them @ca_oag_ccpa. The California Privacy Rights Act amended it, and I refer to the two as the CCPA as amended by the CPRA.

=== ISO/IEC 27701

ISO/IEC 27701:2025 sets out requirements and guidance for a privacy information management system, for organizations that act as controllers or processors of personally identifiable information @iso_27701.

== Summary <sec:background-summary>

The frameworks in scope differ in type and purpose, and each has been mapped by others in some form. Existing approaches, reviewed in @chap:sota, either relate one framework to another control by control, or map many frameworks onto a common control set owned by the organization that maintains it, and most stay within one area: security, AI or privacy. None of them shows how frameworks of different types relate to the domain taxonomy of a compliance platform, which is the question SecuraTrack needs answered. That is the gap this analysis addresses.

#cite(<ai_claude_background>, form: none)
#cite(<ai_claude_privacy_update>, form: none)
#cite(<ai_claude_supervisor_feedback>, form: none)
