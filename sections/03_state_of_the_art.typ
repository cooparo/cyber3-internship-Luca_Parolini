// State of the Art chapter.

#import "/setup/macros.typ": todo-sup

= State of the Art <chap:sota>

Many people have already tried to map frameworks onto each other: standards bodies, regulators, industry groups and researchers. This chapter looks at that work. It first describes the main ways of mapping frameworks, then the mappings that exist for the security, AI and privacy frameworks in scope, and then the academic work on the topic. It ends with the gap this project fills.

== Approaches to Mapping Between Frameworks <sec:sota-approaches>

The most common approach is the crosswalk, which links the elements of one framework to the elements of another. NIST collects crosswalks of this kind in an online catalog @nist_ir_8278r1. For NIST CSF 2.0, the catalog has mappings from SP 800-53, the CIS Controls and ISO/IEC 27001, among others. Some are made by NIST and some by other organizations. NIST does not check the ones it receives from others, and listing them is not an endorsement @nist_csf2_informative_refs. A crosswalk in the catalog is therefore only as good as whoever made it.

A crosswalk should also say what kind of link it records. NIST describes a way to do this @nist_ir_8477, and the Secure Controls Framework uses it for its own crosswalks @scf_strm. Each link says whether a requirement is a subset of a control, equal to it, a superset of it, overlaps with it, or is unrelated to it. The link also gets a strength score from 1 to 10 and a short written reason. According to the Secure Controls Framework, human experts make these links.

A third approach is to build one common set of controls and map every framework onto that set, instead of mapping frameworks to each other. The Unified Compliance Framework works this way. It splits laws and standards into individual demands and links each demand to a common control, so that demands from different documents that ask for the same thing end up on the same control @ucf_common_controls. The Secure Controls Framework and HITRUST CSF (see @chap:background) work in a similar way. The advantage is that a new framework only has to be mapped once, to the common set. The downside is that the common set, and the reasoning behind each link, usually belong to the organization that maintains it, and users pay a license to use them.

@tab:sota-approaches sums up these approaches. It also includes two that are described later in this chapter, threat-based mapping (@sec:sota-security) and automated mapping (@sec:sota-academic), and the approach taken in this project.

#figure({
  set text(size: 9pt)
  set par(justify: false)
  table(
    columns: (1.1fr, 1.3fr, 1fr, 1.4fr, 1fr),
    align: left,
    inset: 5pt,
    table.header([*Approach*], [*Example*], [*Level of detail*], [*What a link says*], [*Access*]),
    [Crosswalk], [NIST catalog for CSF 2.0], [Control or subcategory], [Depends on who made it], [Public],
    [Typed crosswalk], [Secure Controls Framework], [Control], [Subset, overlap, equal, superset or none, plus a strength score], [Public PDFs, paid data],
    [Common control set], [Unified Compliance Framework, Secure Controls Framework, HITRUST CSF], [Demand or control], [Many frameworks onto one set], [Paid license],
    [Threat-based mapping], [NIST SP 800-53 to MITRE ATT&CK], [Control to attack technique], [Linked or not linked], [Public],
    [Automated mapping], [Bar-Haim et al.; Alaidaros], [Requirement or control], [A model suggests, an expert confirms], [Research only],
    [Domain taxonomy (this project)], [SecuraTrack security, AI and privacy domains], [Domain], [Coverage rating, gap type and reason; confidence for security], [Internal],
  )
},
  caption: [Approaches to mapping between frameworks.],
) <tab:sota-approaches>

== Mappings for Security Frameworks <sec:sota-security>

For the security frameworks, most official crosswalks use NIST CSF 2.0 as the reference point. NIST's catalog has a mapping from the CIS Controls and one from ISO/IEC 27001 @nist_csf2_informative_refs, and CIS updated its own mappings to match CSF 2.0 in version 8.1 @cis_v81. These crosswalks link single controls to single CSF outcomes. They tell you which control belongs to which outcome, but not how well a framework as a whole covers an area of security.

MITRE ATT&CK needs a different kind of mapping, because it describes how attackers behave and contains no requirements. MITRE's Center for Threat-Informed Defense keeps an open set of more than 6,300 links between NIST SP 800-53 controls and ATT&CK techniques @ctid_nist_attack. A link means that the control may stop the technique. A control is either linked to a technique or not, and the mapping does not say how well the control works @ctid_mapping_methodology. This matches how this report treats ATT&CK: it connects to the other frameworks through the controls that defend against its techniques, and is not compared with them as if it were a governance framework.

Rahman et al. start from the same link between techniques and controls @rahman2024taxonomy. They used ChatGPT, Gemini and Copilot to collect information on how to put the controls listed in ATT&CK into practice, and grouped the problems they found into 73 challenges in eight categories. In a case study of real attack campaigns, 9 of the 24 most common techniques had no control in ATT&CK at all.

Regulators publish crosswalks too. In 2025, the EU cybersecurity agency ENISA published guidance on the security requirements of NIS2, along with a table that maps each requirement to ISO/IEC 27001, NIST CSF 2.0, a few other European standards and several national frameworks @enisa_nis2_tig. ENISA warns that the table does not show that these standards are equivalent. It points to the parts of each standard that are relevant, but does not say whether they fully meet the requirement. So the table shows where a standard is relevant, not how much of a requirement it covers.

I found no public crosswalk that compares all eight security frameworks in scope against one common structure. COBIT 2019, ISO 22301, ISO/IEC 27005 and SOC 2 mostly show up in crosswalks between two frameworks, if at all, and these crosswalks ignore the fact that the frameworks are of different types.

== Mappings for AI Frameworks <sec:sota-ai>

Mappings between AI frameworks are newer and there are fewer of them. NIST lists crosswalks between its AI RMF and other documents @nist_airc_crosswalks. The one that covers the EU AI Act is from January 2023, so it was made before the final text of the Act existed. The crosswalk to ISO/IEC 42001 on the same list was made by Microsoft, not by NIST.

The Cloud Security Alliance's AI Controls Matrix uses the common control set approach @csa_aicm. The first version, from July 2025, has 243 controls in 18 domains and is mapped to ISO/IEC 42001, the NIST AI RMF, the EU AI Act and a German AI standard. Of all the work reviewed here, it is the closest to this project, because it relates several AI frameworks to one structure and shows where gaps remain. However, that structure is the Cloud Security Alliance's own set of controls, not the domains of a compliance platform.

The EU is also writing official standards for the AI Act. The first one, EN 18286, describes a quality management system for providers of high-risk AI systems and was published in July 2026 @cencenelec_en18286. The draft version had an annex that mapped it to ISO/IEC 42001, so that companies could reuse controls they already had @csa_pren18286. In October 2026, the European Commission listed EN 18286 in the Official Journal. A provider that follows it is now presumed to meet the quality management requirements of the AI Act @ec_en18286_oj. ISO/IEC 42001 on its own does not give that presumption, and the Commission says EN 18286 is meant to be added on top of ISO/IEC 42001, not to replace it. For mapping, this means that covering a topic in ISO/IEC 42001 is not the same as meeting the matching obligation in the AI Act.

Dhiman makes the same point when comparing ISO/IEC 42001, the NIST AI RMF and the EU AI Act @dhiman2026bridging. He argues that control-by-control crosswalks between the three are incomplete and sometimes misleading, because the three documents differ in legal status, in what they cover and in how they define risk. Instead, he sorts their content into eight governance domains and shows where each domain appears in each document. He stresses that this is a comparison of structure, not of legal effect: being certified against ISO/IEC 42001 or following the NIST AI RMF does not prove that you comply with the AI Act. His taxonomy has not been tested in practice, and the paper has not been peer reviewed yet.

Finch and Butt review the EU AI Act next to ISO/IEC 42001, the NIST AI RMF and other frameworks @finch2025aigov. They argue that these frameworks give high-level advice but often fail to say what to actually do, especially for organizations with few resources for compliance. This paper has not been peer reviewed either.

== Mappings for Privacy Frameworks <sec:sota-privacy>

For privacy, the most direct mapping is built into a standard. ISO/IEC 27701 has an annex that links its requirements and controls to articles of the GDPR @iso_27701. The annex shows where the standard can help with the GDPR, but following the standard does not prove that an organization complies with the GDPR.

NIST also hosts a crosswalk between the GDPR and the NIST Privacy Framework, made by a consulting company @nist_pf_gdpr_crosswalk. It was built by joining two existing mappings, GDPR to ISO/IEC 27701 and ISO/IEC 27701 to the Privacy Framework, and then checking every resulting link by hand. The author reports two problems. Some links were lost, because ISO/IEC 27701 does not cover every part of the GDPR or the Privacy Framework. Other links had to be removed, because both halves were correct but the combined link made no sense. The lesson is that you cannot simply chain two mappings through a third framework without checking the result.

I found no official crosswalk between the CCPA, as amended by the CPRA, and the other privacy frameworks in scope.

== Academic Work on Framework Mapping <sec:sota-academic>

Fernandes et al. reviewed research on mapping security, risk and business continuity standards @fernandes2024mapping. They see mapping as a way to avoid doing the same work twice and to make compliance easier. They also found that current mapping methods are slow and not very useful, because they produce a result without explaining how it was reached.

The work closest to this project's method is by Grigaliūnas et al. @grigaliunas2023taxonomical. They worked on the Security Baseline, a set of security requirements that a group of European research networks wrote for universities and research institutions. They organized the requirements as a taxonomy and mapped them to ISO/IEC 27001, the GDPR, NIS2, the CER Directive and the CIS Controls. For each requirement, they rated coverage on a scale from 0 (none) through 1 (partial) and 2 (combined) to 3 (full). They found that most of these documents overlap at a high level, and use the mapping to compare requirements and find gaps. As in this project, the mapping starts from an organization's own structure and goes out to the frameworks, instead of going from one framework to another. The authors note that the baseline itself is based on expert judgment.

Other researchers use ontologies, formal models of security concepts and how they relate, to give frameworks a shared vocabulary. Adach et al. reviewed existing security ontologies and looked at how their core concepts relate to security standards @adach2022ontologies. Gacitua and Diéguez-Rebolledo reviewed 93 cybersecurity ontologies against NIST CSF 2.0 @gacitua2026ontologies. Most of them model assets, threats, vulnerabilities and countermeasures, but they focus on identifying and detecting threats, and say little about responding and recovering. There is still no single model everyone uses. Fenz and Neubauer used an ontology for compliance directly @fenz2018ontology. They described the ISO 27002 controls in a formal way and linked them to a security ontology, so that a system could work out an organization's compliance status, risk level and missing controls automatically. They note that writing the formal control descriptions takes expert knowledge.

Recent studies also ask whether large language models can do the mapping. Mariyanayagam tested GPT-5.1 and Claude Opus 4.6 on mapping 93 compliance risks to ISO/IEC 27002 and to ENISA's NIS2 guidance @mariyanayagam2026rag. When GPT-5.1 was given the source documents to look things up in, its accuracy on ISO clauses went from 43% to 80%. Claude Opus 4.6 reached 86% without them. Neither model could find the right ENISA clauses from memory. The study names made-up answers and results that cannot be checked as the main problems, since compliance findings have to be defensible.

Alaidaros argues that manual mapping is slow, only works for two standards at a time and is inconsistent, but that leaving the whole job to a language model is also inconsistent and hard to explain @alaidaros2026crossframework. He proposes a mixed approach: a pipeline suggests the best candidate links, labels each one as subset, superset or equal, and explains why. Because no official mapping exists to compare against, three cybersecurity consultants judged the results, and a link counted as correct when at least two of them agreed. Mapping the Saudi national cybersecurity controls to ISO/IEC 27001 and back, the top suggestion was correct about 98% of the time. In a second test, where a language model did the judging, the pipeline scored around 91%, against about 78% for simpler methods. The author names the small expert panel as a limitation. This is relevant here, because a generative AI tool helped make the mappings in this project (see @chap:discussion).

== Gap Addressed by This Project <sec:sota-gap>

Most of the mappings in this chapter are either crosswalks between two frameworks or common control sets. Crosswalks link one framework to another, control by control. Common control sets link many frameworks to one set, but the set and the reasoning behind each link usually belong to the organization that maintains it. Most mappings also stay inside one area: security, AI or privacy. And, as Fernandes et al. point out, they rarely explain how they were made @fernandes2024mapping.

A few works come close to what this project does. Bar-Haim et al. describe a system that maps an organization's security requirements to a control framework based on NIST SP 800-53, and to a taxonomy that experts built for financial regulations @barhaim2023posture. A trained model suggests up to ten links per requirement, a consultant picks the right ones, and the system then shows which parts of the framework the organization does not cover. The authors expect a human to stay involved, because control text can be read in different ways. In their system, a requirement is either covered or not, and there is no rating of how well it is covered. Dhiman relates three AI frameworks to eight governance domains @dhiman2026bridging, but shows only where each domain appears, not how well each document covers it. Grigaliūnas et al. do rate how well standards cover their taxonomy @grigaliunas2023taxonomical, but the taxonomy belongs to a security baseline, not to a compliance platform, and the ratings have no gap type or confidence level. The same authors later proposed a framework that covers the GDPR, NIS2 and the AI Act at once @grigaliunas2024holistic. It is one of the few works that spans security, privacy and AI, but it proposes a framework and does not map existing ones.

This project combines several things that I did not find together anywhere else. It compares many types of framework at once: control catalogs, outcome frameworks, audit criteria, governance frameworks, threat knowledge bases and laws. It uses the domains of a compliance platform as the common structure. Every rating comes with a coverage level, a gap type and a written reason, and in the security analysis also a confidence level. And it does this for security, AI and privacy frameworks, which covers the first two research questions in @sec:problem. @chap:methodology explains how.

#cite(<ai_claude_sota>, form: none)
#cite(<ai_claude_sota_draft>, form: none)
#cite(<ai_claude_sota_plain>, form: none)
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
#todo-sup[Replace the title of ai_claude_literature_handoff with the exact Claude in Chrome prompt.]
