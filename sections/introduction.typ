// Introduction chapter.

#import "/setup/macros.typ": todo, todo-sup

= Introduction <chap:introduction>

This report documents the work I carried out during my internship at SecuraTrack, from September 2026 to January 2027, as the third semester of the MSc in Cybersecurity at Aalborg University Copenhagen. The internship is worth 30 ECTS. The report has two parts: an academic part that presents the project and its results (@chap:background to @chap:discussion), and a reflective part on how the internship went (@chap:reflection).

== Company Context <sec:company>

SecuraTrack is a platform for unified security compliance. It collects data from security tools and maps that data to compliance frameworks, so that an organization can see in one place how its security controls relate to the requirements it is subject to. The platform is developed by CYSEG UG, a company based in Düsseldorf, Germany, which is at an early stage. My company supervisor was Nikolcho Panov, the founder and CEO. My university supervisors were Fengchun Zang and Loukas Kopanias.

== Motivation <sec:motivation>

Many organizations work against more than one framework at once. In a survey of 255 security, compliance and IT professionals conducted in October 2025, 52% maintained compliance with more than one framework, and larger organizations averaged 3.2 @secureframe_benchmark_2026. A second survey of 253 InfoSec leaders at organizations with more than 1,000 employees found that 72% managed six or more frameworks @regscale_ccm_2026. Both were published by providers of compliance tooling, the first draws its respondents from one vendor's customer community, and the second covers only large organizations, so I read them as an indication that multi-framework work is common and not as a precise measure. A company that sells to enterprise customers may be asked for a SOC 2 report, may use the CIS Controls to prioritize technical work, may use NIST CSF 2.0 to structure risk management, may be subject to privacy law such as the GDPR, and may increasingly have to consider AI-specific requirements such as the EU AI Act. These frameworks differ in purpose, granularity and vocabulary. Some are catalogs of controls, some describe outcomes, some are criteria for an external attestation, and some describe adversary behavior rather than defensive measures. Comparing them directly is therefore not straightforward.

For a compliance platform, this has a practical consequence. If data from a security tool is to be mapped to several frameworks, the platform needs an internal structure that sits between the tools and the frameworks. SecuraTrack uses a taxonomy of security domains for this purpose. Whether that taxonomy covers what each framework asks for, and where it does not, determines how far the platform can claim to support a framework.

== Problem Statement <sec:problem>

The agreed project was a cross-framework gap analysis. Security and compliance frameworks are compared against a single SecuraTrack taxonomy, domain by domain, to show how well each framework covers each domain and where the gaps are. A second analysis applies the same idea to AI frameworks, using a separate taxonomy of AI control domains. A third analysis applies it to privacy and data protection frameworks. #todo-sup[State which taxonomy the privacy analysis uses once its workbook is set up.] The work is done at the level of domains, not individual controls. Normalized sub-controls were planned as a later stage, once the approach had been validated with the supervisors.

The main research question is:

#block(inset: (left: 1em))[
  _How well do major security, risk, governance, AI and privacy frameworks cover the SecuraTrack domain taxonomies, and where are the gaps?_
]

It is supported by three sub-questions:

+ How can heterogeneous security, AI and privacy frameworks be compared against a domain taxonomy in a consistent and transparent way?
+ Which domains are consistently well covered or poorly covered across framework types in each of the three analyses?
+ What follows from the results for SecuraTrack's platform?

#todo-sup[Confirm the wording of the research questions with the supervisors.]

== Scope and Delimitations <sec:scope>

The cross-framework analysis uses a taxonomy of 24 security domains (ST-01 to ST-24). The frameworks in scope are CIS Controls v8.1, NIST CSF 2.0, SOC 2, COBIT 2019, ISO 22301, ISO 27005, HITRUST CSF and MITRE ATT&CK. All eight have been mapped. The AI analysis uses a taxonomy of 22 AI domains and covers the EU AI Act, the NIST AI RMF 1.0 and ISO/IEC 42001:2023. The privacy and data protection analysis covers the GDPR, the CCPA as amended by the CPRA, and ISO/IEC 27701. During the internship I also reviewed the securatrack.ai web application and reported my findings to the company. These are included as a short section in @chap:results.

#todo-sup[The privacy analysis is planned, not done. Update this paragraph with its taxonomy and domain count when the mappings are complete.]

Several things are outside the scope of the report. The analysis is a mapping exercise and does not assess whether any organization complies with a framework. A low coverage rating does not mean a framework is weak. It often reflects what the framework is for, and MITRE ATT&CK, which describes adversary behavior, is not a governance framework. The mappings were made by one analyst, with AI assistance for some first drafts, and the coverage ratings involve judgment. I discuss this further in @chap:discussion. The agreed scope also included a tiered risk scoring model, which would rate each gap by control maturity, likelihood and business impact. This part was dropped during the internship, because SecuraTrack had already built its own risk scoring model and no longer needed one from me. In its place, the security and AI analyses each end in a comparison matrix that shows the coverage rating of every framework for every domain side by side. The report does not cover risk scoring.

== Report Structure <sec:structure>

@chap:background introduces the governance, risk and compliance concepts used in the report, the different types of framework, and a short profile of each framework in scope. @chap:sota reviews existing crosswalks and harmonization efforts and identifies the gap this project addresses. @chap:methodology describes the domain-first approach, the coverage scale, the gap types and the confidence levels, and how the mappings were produced and reviewed. @chap:results presents the findings for each framework and the comparison across them, for the security, AI and privacy frameworks. @chap:discussion interprets the results, discusses their implications for the platform and the threats to their validity, and outlines future work. @chap:reflection is the reflective part of the report. @chap:conclusion answers the research questions. The full mapping tables are in the appendices, followed by the weekly logbook.
