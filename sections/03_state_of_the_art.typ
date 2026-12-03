// State of the Art chapter.

#import "/setup/macros.typ": todo

= State of the Art <chap:sota>

Standards bodies, regulators, industry groups and researchers have all published mappings between frameworks. This chapter reviews that work. It first describes the main approaches to mapping between frameworks, then looks at the mappings that already exist for the security, AI and privacy frameworks in scope, and then at academic work on framework mapping. It ends by stating the gap that this project addresses.

== Approaches to Mapping Between Frameworks <sec:sota-approaches>

The most common approach is the pairwise crosswalk, in which the elements of one framework are mapped to the elements of another. NIST collects such crosswalks as Informative References through its Online Informative References (OLIR) program @nist_ir_8278r1. For NIST CSF 2.0, the catalog contains mappings from SP 800-53 Rev. 5, the CIS Controls 8.1 and ISO/IEC 27001:2022, among others @nist_csf2_informative_refs. These mappings are produced by NIST and by outside organizations. NIST states that it does not test the correctness of mappings submitted by others, and that listing them does not imply endorsement @nist_csf2_informative_refs, so a crosswalk in the catalog is only as reliable as the organization that submitted it.

A crosswalk also has to say what kind of relationship it records. NIST IR 8477 describes an approach for mapping the elements of standards, regulations, frameworks and guidelines to NIST publications, with room to capture relationships at different conceptual levels and in different degrees of detail @nist_ir_8477. The Secure Controls Framework (SCF) applies the set theory relationship mapping style from this report to its own crosswalks @scf_strm. Each mapping states whether a requirement is a subset of, equal to, a superset of or intersects with a control, or has no relationship to it. It also gets a strength score from 1 to 10 and a written rationale. The SCF states that these mappings are made by human subject-matter experts.

A third approach is to build a common set of controls and map every framework onto it, instead of mapping frameworks to each other. The Unified Compliance Framework breaks authority documents such as laws and standards into citations and mandates, and maps each mandate to a common control, so that mandates from different documents that require the same action resolve to one control @ucf_common_controls. The SCF and HITRUST CSF (see @chap:background) work in a similar way. With this approach, adding one framework means mapping it once to the common set, not to every other framework. The common set becomes the hub, and its structure and the reasoning behind each mapping usually belong to the organization that maintains it and are licensed to users.

@tab:sota-approaches summarizes these approaches together with the threat-informed mapping described in @sec:sota-security and the approach taken in this project.

#figure({
  set text(size: 9pt)
  set par(justify: false)
  table(
    columns: (1.1fr, 1.3fr, 1fr, 1.4fr, 1fr),
    align: left,
    inset: 5pt,
    table.header([*Approach*], [*Example*], [*Granularity*], [*Relationship model*], [*Openness*]),
    [Pairwise crosswalk], [NIST OLIR / CSF 2.0 Informative References], [Control / subcategory], [Varies by submitter], [Public],
    [Set-theory mapping], [SCF STRM (NIST IR 8477)], [Control], [Subset, intersect, equal, superset, none + strength], [Public PDFs, licensed data],
    [Common-control hub], [UCF, SCF, HITRUST CSF], [Mandate / control], [Many-to-one onto hub], [Proprietary / licensed],
    [Threat-informed mapping], [CTID NIST 800-53 ↔ ATT&CK], [Control ↔ technique], [Mapped / not mapped], [Public],
    [Domain-level taxonomy (this project)], [SecuraTrack ST / AI domains], [Domain], [Coverage scale + gap type + confidence], [Internal],
  )
},
  caption: [Approaches to mapping between frameworks.],
) <tab:sota-approaches>
#todo[Check the table cells against the final text and the Methodology chapter.]
#todo[Suggestion: add a row for Bar-Haim et al. (automated mapping against a domain taxonomy)?]

== Mappings for Security Frameworks <sec:sota-security>

For the security frameworks in scope, most official crosswalks use NIST CSF 2.0 as the point of reference. The CSF 2.0 catalog includes a mapping from the CIS Controls 8.1 and one from ISO/IEC 27001:2022 @nist_csf2_informative_refs, and CIS realigned its own mappings to CSF 2.0 in version 8.1 @cis_v81. These crosswalks work at the level of individual controls and CSF subcategories. They answer which control relates to which outcome, not how well a framework as a whole covers an area of security.

MITRE ATT&CK needs a different kind of mapping, because it describes adversary behavior and not requirements. The Center for Threat-Informed Defense (CTID) maintains an open set of more than 6,300 mappings between NIST SP 800-53 controls and ATT&CK techniques @ctid_nist_attack. In its methodology, a mapping means that a control may prevent a technique from being carried out, and a control is either mapped to a technique or not @ctid_mapping_methodology. The mapping does not grade how effective the control is. This supports how this report treats ATT&CK: it connects to defensive frameworks through the controls that mitigate its techniques, and is not compared with them as if it were a governance framework.

Rahman et al. start from the same link between techniques and controls. They used ChatGPT, Gemini and Copilot to collect information on implementing the security controls catalogued in MITRE ATT&CK, and built a taxonomy of 73 implementation challenges in eight categories through inductive coding and reflexive thematic analysis @rahman2024taxonomy. In a case study on attack campaigns, they found that 9 of 24 prevalent attack techniques have no security control in the ATT&CK knowledge base.

Regulators also publish crosswalks. The European Union Agency for Cybersecurity (ENISA) published technical implementation guidance for the security requirements of Commission Implementing Regulation (EU) 2024/2690 under NIS2 in June 2025, together with a mapping table that relates these requirements to other standards @enisa_nis2_tig. #todo[Check which standards the ENISA mapping table (v1.2) covers and name them here.]

I found no public crosswalk that compares all eight security frameworks in scope against one common structure. COBIT 2019, ISO 22301, ISO/IEC 27005 and SOC 2 appear mostly in pairwise mappings, if at all, and the existing mappings do not account for the fact that these frameworks are of different types.

== Mappings for AI Frameworks <sec:sota-ai>

Mappings between AI frameworks are newer and fewer. The NIST AI Resource Center lists crosswalks between the AI RMF and other documents, made by NIST and by other organizations @nist_airc_crosswalks. The crosswalk that covers the EU AI Act is a NIST document from January 2023. It relates the AI RMF to the OECD Recommendation on AI, Executive Order 13960 and the proposed EU AI Act, so it predates the final text of the Regulation. The crosswalk to ISO/IEC 42001 listed there was contributed by Microsoft, not by NIST @nist_airc_crosswalks.

The Cloud Security Alliance (CSA) AI Controls Matrix takes the common-control approach. Version 1, released in July 2025, contains 243 control objectives in 18 security domains and comes with mappings to ISO/IEC 42001, the NIST AI RMF and AI 600-1, the EU AI Act and BSI AIC4. Version 1.1 followed in July 2026 @csa_aicm. Of the work reviewed here, it is the closest to this project, because it relates several AI frameworks to one structure and reports where gaps remain. The structure is, however, CSA's own control set, and the AI Controls Matrix is not organized around the domains of a compliance platform.

Harmonized standards for the AI Act are under development in CEN-CENELEC. The draft prEN 18286 specifies a quality management system for providers of high-risk AI systems, and it includes an annex that maps it to ISO/IEC 42001 so that organizations can reuse existing controls @csa_pren18286. Once cited in the Official Journal, the standard is expected to give a presumption of conformity with the AI Act's quality management requirement, which ISO/IEC 42001 on its own does not @csa_pren18286. For mapping, this means that coverage of a topic in ISO/IEC 42001 does not mean the corresponding obligation in the AI Act is met. #todo[Confirm EN 18286 publication status with CEN-CENELEC. An LRQA article states it was published in July 2026 but not yet cited in the Official Journal.]

Dhiman makes the same point in a comparison of ISO/IEC 42001, the NIST AI RMF and the EU AI Act @dhiman2026bridging. He argues that control-level crosswalks between the three are incomplete and in places misleading, because the instruments differ in legal status, in what they govern and in how they define risk. Through document analysis and inductive coding of the three texts, he reconciles them into a taxonomy of five analytical layers and eight governance domains, and maps each domain to its main expression in each instrument. He states that this unification is structural and not legal: ISO/IEC 42001 certification or alignment with the NIST AI RMF does not establish conformity with the AI Act, and only harmonized standards adopted under Article 40 can give a presumption of conformity. The taxonomy has not been validated empirically, and the article is a preprint that has not been peer reviewed.

In the academic literature, Finch and Butt review the EU AI Act alongside ISO/IEC 42001, the NIST AI RMF and other frameworks, and argue that these frameworks give high-level guidance but often lack operational specificity, proportionality and enforceability, especially for organizations with limited compliance capacity @finch2025aigov. The review is a preprint and has not been peer reviewed.

== Mappings for Privacy Frameworks <sec:sota-privacy>

For privacy, the most direct mapping is part of a standard. ISO/IEC 27701:2025 contains an informative annex that relates its requirements and controls to articles of the GDPR @iso_27701. The mapping shows where the standard can support GDPR obligations. Implementing the standard does not by itself show that an organization complies with the Regulation. #todo[Confirm the annex letter and the range of GDPR articles in the ISO/IEC 27701:2025 mapping in the standard itself.]

The NIST Privacy Framework repository hosts a crosswalk between the GDPR and the Privacy Framework made by Enterprivacy Consulting Group @nist_pf_gdpr_crosswalk. It was built by chaining two existing mappings, from the GDPR to ISO/IEC 27701 and from ISO/IEC 27701 to the Privacy Framework, and then reviewing every resulting link by hand. The author reports that some links were missed, because not every GDPR item or Privacy Framework subcategory is covered by ISO/IEC 27701, and that some links were removed because each intermediate mapping was valid but the end-to-end relationship made no sense. The crosswalk comes with no guarantee of accuracy or completeness. Mappings therefore cannot simply be chained through a third framework without checking the result.

I found no crosswalk from an official source between the CCPA as amended by the CPRA and the other privacy frameworks in scope.

== Academic Work on Framework Mapping <sec:sota-academic>

Fernandes et al. reviewed the literature on mapping and integrating security, risk and business continuity standards @fernandes2024mapping. They describe mapping as a way to avoid duplicated work, streamline compliance and identify best practices. They found that current methods for producing mapping artifacts are cumbersome and ineffective, because they produce a single artifact without explaining the reasoning behind it.

The work closest to the method of this project is that of Grigaliūnas et al. on the Security Baseline, a set of requirements and a maturity model that a consortium of European National Research and Education Networks developed for research and education institutions @grigaliunas2023taxonomical. They organized the baseline requirements as a taxonomy and mapped them to ISO/IEC 27001 (2013 and 2022), the GDPR, NIS2, the CER Directive and the CIS Controls, rating how far each requirement is covered on a scale from 0 (no coverage) through 1 (partial) and 2 (combined) to 3 (full). They found an overlap in the high-level requirements of most of these documents and present the mapping as a way to compare requirements and identify gaps. As in this project, the mapping goes outward from an organization's own structure to the frameworks, not from one framework to another. The method was developed with experts from the GÉANT project group, and the authors note that the baseline itself rests on expert judgment.

Another line of research uses ontologies to give security concepts a shared vocabulary that frameworks can be related to. Adach et al. reviewed security ontologies to extract their core concepts and relationships, and examined how these concepts relate to security standards @adach2022ontologies. Gacitua and Diéguez-Rebolledo reviewed 93 cybersecurity ontologies and assessed their alignment with NIST CSF 2.0 @gacitua2026ontologies. They found that the ontologies consistently model core entities such as assets, threats, vulnerabilities and countermeasures, but that their coverage is uneven. Most focus on the Identify and Detect functions, while Respond and Recover are underrepresented, and there is still no consolidated model. Fenz and Neubauer applied an ontology to compliance directly: they formalized the ISO 27002 controls and mapped them to a security ontology, so that the compliance status, the organization-wide risk level and the missing countermeasures could be derived automatically from a model of the organization @fenz2018ontology. They evaluated the resulting decision support system with experts and end users, and note that writing the formal control descriptions requires expert knowledge.

Recent work also examines whether large language models can automate mapping. Mariyanayagam evaluated GPT-5.1 and Claude Opus 4.6 on regulatory gap analysis, mapping 93 compliance risks against ISO/IEC 27002 and the ENISA NIS2 guidance @mariyanayagam2026rag. Grounding the models in the source documents through retrieval-augmented generation raised the ISO clause prediction accuracy of GPT-5.1 from 43.0% to 79.6%, while Claude Opus 4.6 already reached 86.0% without it. Neither model could identify the ENISA clauses from its training data alone. The study points to hallucination and unverifiable output as the main limits for compliance work, where findings must be defensible. Alaidaros argues that manual mapping is static, limited to pairs of standards and inconsistent, and that mapping done entirely by a generative model is also inconsistent and hard to explain @alaidaros2026crossframework. He proposes a hybrid natural language processing pipeline that ranks candidate mappings, labels each one as a subset, superset or equal relationship, and gives a justification for it. Since no authoritative mapping exists to compare against, correctness was decided by three independent cybersecurity consultants, and a mapping counted as correct when at least two of them confirmed both its relevance and its relationship label. On this basis, the pipeline reached a top-1 precision of 98.0% from the Saudi Essential Cybersecurity Controls to ISO/IEC 27001:2022 and 98.5% in the reverse direction. In a second comparison, scored by a language model acting as judge, it reached 90.5% and 91.9%, against 77.0% and 78.9% for dense-sparse embedding baselines. The author names the small expert panel as a limitation. This is relevant to this project, where AI assistance was used for some first drafts of the mappings (see @chap:discussion).

== Gap Addressed by This Project <sec:sota-gap>

Most of the mappings reviewed in this chapter are either pairwise crosswalks or common-control hubs. Pairwise crosswalks relate one framework to another at the level of individual controls. Common-control hubs relate many frameworks to one control set, but the organization that maintains the set usually owns both the set and the reasoning behind each mapping. Most mappings also stay within one area: security, AI or privacy. Fernandes et al. add that mapping artifacts rarely record the reasoning behind them @fernandes2024mapping.

A few published works come close to the problem addressed here. Bar-Haim et al. describe a system that assesses an organization's security posture by mapping its security requirements to a control framework based on NIST SP 800-53, and to a three-level risk and control taxonomy with nine domains that experts built for regulatory obligations in financial services @barhaim2023posture. A trained model proposes up to ten mappings per requirement, a consultant selects the correct ones, and the system then shows which parts of the framework the organization's requirements do not cover. The authors expect such a system to stay human-assisted, because control text is open to interpretation. Coverage there means whether a requirement maps to an entry or not, and the system does not grade how well an entry is covered. Dhiman relates three AI frameworks of different types to eight governance domains @dhiman2026bridging, but he shows where each domain appears in each instrument and does not rate how well the instrument covers it. Grigaliūnas et al. rate how standards and regulations cover their own taxonomy @grigaliunas2023taxonomical, but the taxonomy belongs to a security baseline, not to a compliance platform, and the ratings carry no gap type or confidence level. The same authors later proposed a management and compliance framework that aligns with the GDPR, NIS2 and the AI Act at the same time @grigaliunas2024holistic, which is one of the few works that spans security, privacy and AI, but it is a framework proposal and not a mapping study.

This project combines several features that I did not find together in the work reviewed. It compares frameworks of a wider range of types at once: control catalogs, outcome frameworks, attestation criteria, governance frameworks, threat knowledge bases and regulations. It uses the domain taxonomy of a compliance platform as the common structure, and each rating has a stated coverage scale, a gap type, a confidence level and a written rationale. The project applies this to security, AI and privacy frameworks, which corresponds to the first two research questions in @sec:problem. @chap:methodology describes how.

#cite(<ai_claude_sota>, form: none)
#cite(<ai_claude_sota_draft>, form: none)
#cite(<ai_primo_mapping_taxonomy>, form: none)
#cite(<ai_primo_security_comparison>, form: none)
#cite(<ai_primo_harmonization>, form: none)
#cite(<ai_primo_ai_governance>, form: none)
#cite(<ai_primo_automated_compliance>, form: none)
#cite(<ai_primo_reliability>, form: none)
#cite(<ai_primo_llm_mapping>, form: none)
#cite(<ai_primo_attack_mapping>, form: none)
#cite(<ai_claude_literature_handoff>, form: none)
#cite(<ai_claude_sota_literature>, form: none)
#todo[Replace the title of ai_claude_literature_handoff with the exact Claude in Chrome prompt.]
