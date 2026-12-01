// Introduction chapter.

#import "/setup/macros.typ": todo, todo-sup

= Introduction <chap:introduction>

This report documents the work I carried out during my internship at SecuraTrack, from September 2026 to January 2027, as the third semester of the MSc in Cybersecurity at Aalborg University Copenhagen. The internship is worth 30 ECTS. The report has two parts: an academic part that presents the project and its results (@chap:background to @chap:conclusion), and a reflective part on how the internship went (@chap:reflection).

== Company Context <sec:company>

SecuraTrack is a platform for unified security compliance. It collects data from security tools and maps that data to compliance frameworks, so that an organization can see in one place how its security controls relate to the requirements it is subject to. The platform is developed by CYSEG UG, a company based in Düsseldorf, Germany, which is at an early stage. My company supervisor was Nikolcho Panov, the founder and CEO. My university supervisors were Fengchun Zang and Loukas Kopanias.

== Motivation <sec:motivation>

Many organizations work against more than one framework at once. In a survey of 255 security, compliance and IT professionals conducted in October 2025, 52% maintained compliance with more than one framework, and larger organizations averaged 3.2 @secureframe_benchmark_2026. A second survey of 253 InfoSec leaders at organizations with more than 1,000 employees found that 72% managed six or more frameworks @regscale_ccm_2026. Both were published by providers of compliance tooling, the first draws its respondents from one vendor's customer community, and the second covers only large organizations, so I read them as an indication that multi-framework work is common and not as a precise measure. A company that sells to enterprise customers may be asked for a SOC 2 report, may use the CIS Controls to prioritize technical work, may use NIST CSF 2.0 to structure risk management, may be subject to privacy law such as the GDPR, and may increasingly have to consider AI-specific requirements such as the EU AI Act. These frameworks differ in purpose, granularity and vocabulary. Some are catalogs of controls, some describe outcomes, some are criteria for an external attestation, and some describe adversary behavior rather than defensive measures. Comparing them directly is therefore not straightforward.

A compliance platform that maps data from a security tool to several frameworks therefore needs an internal structure that sits between the tools and the frameworks. SecuraTrack uses a taxonomy of security domains for this purpose. Whether that taxonomy covers what each framework asks for, and where it does not, determines how far the platform can claim to support a framework.

== Problem Statement <sec:problem>

SecuraTrack collects facts from security tools and sorts them into its own taxonomy of domains, but its customers ask about frameworks. When a customer works with several frameworks, the platform has no consistent and documented way to show which of its domains each framework addresses, how completely, and which parts of a framework fall outside the taxonomy. Without that, the company cannot say with confidence which frameworks the platform supports, or where its taxonomy needs to grow.

This report investigates that difficulty through a cross-framework gap analysis. Each framework is compared against a SecuraTrack taxonomy, domain by domain, to show how well it covers each domain and where the gaps are. Three analyses use the same method with a separate taxonomy each: eight security, risk and governance frameworks against 24 security domains, three AI frameworks against 22 AI control domains, and three privacy and data protection frameworks against 20 privacy domains. All three analyses have been completed. The work is done at the level of domains, not individual controls.

The main research question is:

#block(inset: (left: 1em))[
  _How well do major security, risk, governance, AI and privacy frameworks cover the SecuraTrack domain taxonomies, and where are the gaps?_
]

In this report, _coverage_ describes how much of the goal of a SecuraTrack domain is met by an organization that follows a framework. A framework covers a domain _fully_ when it addresses the domain's goal well, _partially_ when it addresses it in a meaningful but incomplete way, and is _related_ when it contributes to the goal without being equivalent to it. It has _no coverage_ when the domain is within what the framework is meant to address but the framework does not cover it, and the domain is _not applicable_ when it lies outside the framework's intended scope. @chap:methodology gives the detailed rating rules.

A _gap_ is a domain that a framework does not fully cover. A gap describes the fit between a framework and the SecuraTrack taxonomy. It does not mean that the framework is deficient. Most gaps follow from what a framework is for: a business continuity standard such as ISO 22301 is not meant to cover cryptography, and MITRE ATT&CK is not meant to cover governance. Each gap is therefore given a type. A coverage, depth or specificity gap means that the framework addresses the domain, but not all of it, not in enough depth, or not specifically enough. A scope difference means that the domain lies outside what the framework is for. Neither type is read as a weakness of the framework. The same distinction is used in @chap:results and @chap:discussion.

The research question is supported by three sub-questions, each answered in one chapter:

+ How can heterogeneous security, AI and privacy frameworks be mapped against a domain taxonomy in a consistent and transparent way? This is answered in @chap:methodology.
+ What coverage patterns and gaps appear across framework types in each of the three analyses? This is answered in @chap:results.
+ What do the findings imply for SecuraTrack's platform, and what are their limitations? This is answered in @chap:discussion.

@chap:conclusion returns to the main question and to each sub-question.

== Scope and Delimitations <sec:scope>

The security analysis uses a taxonomy of 24 security domains (ST-01 to ST-24) and covers CIS Controls v8.1, NIST CSF 2.0, SOC 2, COBIT 2019, ISO 22301, ISO/IEC 27005, HITRUST CSF and MITRE ATT&CK. The AI analysis uses a taxonomy of 22 AI domains and covers the EU AI Act, the NIST AI RMF 1.0 and ISO/IEC 42001:2023. The privacy and data protection analysis uses a taxonomy of 20 privacy domains and covers the GDPR, the CCPA as amended by the CPRA, and ISO/IEC 27701. All fourteen frameworks have been mapped, and each analysis ends in a comparison matrix that shows the coverage rating of every framework for every domain side by side. During the internship I also reviewed the securatrack.ai web application and reported my findings to the company. These are included as a short section in @chap:results.

The project agreement described a broader scope: around 30 frameworks, normalized sub-controls below each domain, and a tiered risk scoring model that would rate each gap by control maturity, likelihood and business impact. Three things changed during the internship. First, mapping a framework with a written reason for every rating took longer than planned, and I chose to map fewer frameworks in depth. The fourteen frameworks were selected with SecuraTrack according to the company's priorities. Second, the normalized sub-controls were planned as a second stage, to start once the domain-level approach had been validated with the supervisors. The domain-level mappings took the time available, so this stage was deferred. Third, the risk scoring model was dropped, because SecuraTrack had already built its own and no longer needed one from me. The sub-controls and the remaining frameworks are discussed as future work in @chap:discussion.

Several things are outside the scope of the report. The analysis is a mapping exercise and does not assess whether any organization complies with a framework. A low coverage rating often reflects what a framework is for and is not a sign that it is weak (see @sec:problem). The mappings were made by one analyst, with AI assistance for some first drafts, and the coverage ratings involve judgment. I discuss this further in @chap:discussion.

== Report Structure <sec:structure>

The academic part of the report follows the argument of the project. This chapter has stated the problem and the research questions. @chap:background gives the context needed to read the mappings: the governance, risk and compliance concepts used in the report, the types of framework, and what each framework in scope is for. @chap:sota reviews existing crosswalks and harmonization efforts and shows that they do not address the problem stated here. @chap:methodology describes how the problem was investigated: the domain-first approach, the coverage scale, the gap types and the confidence levels, and how the mappings were produced and reviewed. @chap:results presents what was found for the security, AI and privacy frameworks, for each framework and across them. @chap:discussion interprets what the findings mean for SecuraTrack, discusses the threats to their validity, and outlines future work. @chap:conclusion answers the research questions. @chap:reflection is the reflective part of the report. Longer framework profiles and the full mapping tables are in the appendices, followed by the weekly logbook.

#cite(<ai_claude_supervisor_feedback>, form: none)
