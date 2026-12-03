// Methodology chapter.

#import "/setup/macros.typ": todo

= Methodology <chap:methodology>

This chapter describes how the frameworks were compared with the SecuraTrack taxonomies and answers the first sub-question in @sec:problem: how heterogeneous frameworks can be mapped against a domain taxonomy in a consistent and transparent way. It first places the work within qualitative research methods, then describes the material and the rating procedure, the coverage scale, the gap types and the confidence levels, and finally the steps taken to make the ratings consistent and traceable.

== Research Approach <sec:approach>

The comparison is a qualitative analysis of documents. The frameworks are texts, and each analysis reads them against a structure that exists before the analysis starts: the SecuraTrack taxonomy of the relevant area. Qualitative content analysis distinguishes between a conventional (inductive) approach, in which categories emerge from the data, and a directed (deductive) approach, in which the main categories come from an existing theory or model @assarroudi2018directed. This project follows the directed approach. Deductive content analysis is used to test an existing structure in a new context, and any written material can serve as data @kyngas2020deductive. Here the existing structure is the SecuraTrack taxonomy and the new context is each framework.

In directed content analysis, the existing structure is turned into a categorization matrix, and each main category gets a definition and a coding rule that separates it from the others @assarroudi2018directed. The matrix can be structured, so that only data fitting the categories are coded, or unconstrained, so that data outside the categories can still give rise to new ones @kyngas2020deductive. In this project, the taxonomy is the categorization matrix, the domain descriptions are the category definitions, and the coverage scale in @sec:scale acts as the coding rule. The matrix is structured, because the aim is to assess the taxonomy as SecuraTrack uses it. Framework content that fits no domain is still relevant, because it shows where the taxonomy may need to grow. #todo[Check in the workbooks whether framework content without a matching domain was recorded, and describe how.]

Kyngäs and Kaakinen note that the results of a deductive analysis need not cover every category in the matrix, and that a category with no supporting data shows that the structure does not fit the data @kyngas2020deductive. This is how a NONE or N/A rating should be read: as information about the fit between a framework and the taxonomy, not as a weakness of the framework (see @sec:problem). Deductive analysis also carries a known risk. A researcher who starts from a fixed structure may see support for it too easily, which is why deductive qualitative analysis gives weight to negative cases, meaning data that contradict or do not align with the guiding structure @fife2024deductive. In the mappings, the corresponding check is to record the parts of a domain that a framework does not address, and not only the parts it does.

The approach is the same as that of Grigaliūnas et al., who map the taxonomy of their own security baseline outward to standards and regulations and rate how far each requirement is covered (see @sec:sota-academic). It differs from pairwise crosswalks, which relate one framework to another control by control (see @sec:sota-approaches).

== Material <sec:material>

The analysis uses three taxonomies provided by SecuraTrack: 24 security domains (ST-01 to ST-24), 22 AI domains and 20 privacy domains. The frameworks in each analysis, and the versions used, are listed in @tab:framework-types. Each framework was read from its official text or, where the full standard was not available, from official summaries and guidance published by its owner. #todo[Confirm for which frameworks the full official text was used and for which only official summaries (for example the ISO standards and HITRUST CSF).]

Each analysis is kept in a workbook. A README sheet states the method, the coverage scale and the gap types, and a Lists sheet holds the allowed values for each field. Together they serve as the codebook. Documenting how a codebook is built and applied in this way supports the rigour and replicability of a qualitative analysis @roberts2019attempting. Each framework has its own sheet with one row per domain, and a comparison matrix shows the ratings of all frameworks in an analysis side by side.

== Rating Procedure <sec:procedure>

Each framework was rated against every domain of the relevant taxonomy. For each domain, I identified the parts of the framework that address its goal, such as controls, subcategories, criteria, clauses or articles, and recorded them as matching elements. I then assigned a coverage rating, a gap type and a confidence level, wrote the reason for the rating and the remaining gap, and recorded the evidence: the framework text that the rating rests on. A rating therefore has three parts, the matching elements, the judgment and its written justification, so that a reader can follow the link from the framework text to the rating. Assarroudi et al. name this link between raw data and categorization matrix as the main requirement when reporting a directed content analysis @assarroudi2018directed.

For some frameworks, the first draft of a sheet was produced with the help of a generative AI tool, as in the case of SOC 2. @chap:discussion discusses what this means for the validity of the results. #todo[List which sheets had an AI-assisted first draft, describe how each draft was checked against the framework text and what was changed, and cite the AI references for them as required by the ES policy.]

== Coverage Scale, Gap Types and Confidence <sec:scale>

A rating records which parts of the framework match the domain, how much of the domain's goal they cover, what kind of gap remains, and how confident I am in the rating. @tab:coverage-scale gives the coverage scale used in all three analyses.

#figure(
  table(
    columns: (auto, 1fr),
    align: left,
    table.header([*Rating*], [*Meaning*]),
    [FULL], [The framework covers the goal of the domain well.],
    [PARTIAL], [The framework covers the domain in a meaningful but incomplete way.],
    [RELATED], [The framework contributes to the goal of the domain but is not equivalent to it.],
    [NONE], [The domain is within what the framework is meant to address, but the framework does not cover it.],
    [N/A], [The domain lies outside the framework's intended scope.],
  ),
  caption: [Coverage scale.],
) <tab:coverage-scale>

The first four ratings form an ordered scale from full coverage to none. N/A stands apart from it, because it records that a domain lies outside a framework's purpose and not that coverage is low. The scale works at a coarser level than the relationship types used for control-level crosswalks, where a mapping states whether one element is a subset of, equal to, a superset of or intersects with another (see @sec:sota-approaches). A domain is broader than a single control, and a framework usually addresses it through several elements, so a graded judgment of how much of the domain is covered suits it better than a set relation between two elements. Grigaliūnas et al. use a comparable ordinal scale from no coverage to full coverage for requirements in their own taxonomy @grigaliunas2023taxonomical.

Every rating below FULL is given one of the following gap types. A _coverage gap_ means that the framework addresses the domain but leaves part of it out. A _depth gap_ means that it addresses the domain without enough detail to meet its goal. A _specificity gap_ means that it addresses the domain only in general terms, without the specific requirements the domain asks for. A _scope difference_ means that the domain lies outside what the framework is for. _Needs review_ marks a rating that I could not settle from the text alone. A domain rated FULL has no gap. A NONE rating or a missing match is not automatically a deficiency in the framework, and the framework's intended purpose is considered before a gap type is assigned (see @sec:problem). #todo[Check the gap-type definitions against the workbook README and add one example from the workbooks for each.]

Each rating also has a confidence level of high, medium or low. In the uncertainty guidance used in the reports of the Intergovernmental Panel on Climate Change, a confidence level combines the strength of the evidence with the degree of agreement among experts, and a survey of report authors found that their confidence rose more with evidence than with agreement @kause2022confidence. With one analyst, agreement cannot be assessed in the same way, so in this project the confidence level mainly expresses how clearly the framework text supports the rating. Low-confidence ratings are marked for discussion with the supervisors. #todo[Confirm that this matches how confidence levels were assigned in the workbooks.]

== Consistency and Traceability <sec:trustworthiness>

Because the ratings involve judgment, the method has to show that they are traceable and that they were applied consistently. Qualitative research addresses this through strategies such as triangulation, peer debriefing, negative case analysis, an audit trail and reflexivity @lietz2006establishing. Four of them are used here.

The first is the audit trail. An audit trail records the key stages and the theoretical, methodological and analytical decisions of a study, so that others can follow the researcher's reasoning and judge the findings @carcary2020research. In this project, the reason and evidence recorded with each rating form an audit trail at the level of individual decisions. The second is peer debriefing: low-confidence ratings are marked for discussion with the supervisors. #todo[Describe how the supervisor discussions were held and what they changed, based on the meeting notes.] The third is the attention to negative cases described in @sec:approach.

The fourth is a check of how consistently the coverage scale was applied. Reliability between different coders is the usual check in qualitative research, but a check of whether the same person codes the same material consistently at another time is also possible, and it can support the researcher's reflexivity, although it is less common @oconnor2020intercoder. As the mappings were made by one analyst, the check used here is a re-rating: a random sample of domain–framework pairs from each analysis is rated again without looking at the original rating, and the two sets of ratings are compared. O'Connor and Joffe suggest that 10 to 25% of the data units is typical for such a sample, and that the sample should be drawn randomly @oconnor2020intercoder. They also recommend stating the threshold of acceptable agreement before the check @oconnor2020intercoder. For Krippendorff's alpha, a common rule of thumb is that a value of at least 0.667 is needed to draw conclusions and that a value of 0.80 or more indicates reliable ratings @gonzalezprieto2023reliability. Since the first four ratings are ordered, a disagreement between adjacent ratings, such as PARTIAL and RELATED, is less serious than one between FULL and NONE, and the agreement coefficient should take this into account @deraadt2021comparison. #todo[Run the re-rating check, then rewrite this paragraph in the past tense with the sample size, the interval between the two ratings, the coefficient used, the threshold and the result. Report the result here or in the Results chapter.]

Where an official crosswalk relates two frameworks in scope, such as the CIS Controls and ISO/IEC 27001 to NIST CSF 2.0, or ISO/IEC 27701 to the GDPR (see @chap:sota), it offers a further source to compare the ratings with. #todo[Decide whether to carry out this comparison. If so, describe it here as triangulation with an external source and report the result.]

#cite(<ai_claude_supervisor_feedback>, form: none)
#cite(<ai_primo_directed_qca>, form: none)
#cite(<ai_primo_codebooks>, form: none)
#cite(<ai_primo_intracoder>, form: none)
#cite(<ai_primo_ordinal_agreement>, form: none)
#cite(<ai_primo_trustworthiness>, form: none)
#cite(<ai_primo_icr_debate>, form: none)
#cite(<ai_primo_confidence>, form: none)
#cite(<ai_primo_hsieh_shannon>, form: none)
#cite(<ai_claude_methods_handoff>, form: none)
#cite(<ai_claude_methodology>, form: none)
#todo[Add Hsieh and Shannon (2005) for the directed approach and Bowen (2009) for document analysis once their PDFs have been read.]
#todo[Replace the title of ai_claude_methods_handoff with the exact Claude in Chrome prompt.]
