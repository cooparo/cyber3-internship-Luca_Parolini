// Methodology chapter.

#import "/setup/macros.typ": todo

= Methodology <chap:methodology>

#todo[Describe the domain-first approach, the three taxonomies, how the mappings were produced and reviewed, and the use of AI assistance.]

== Coverage Scale, Gap Types and Confidence <sec:scale>

Each framework is rated against each domain of the relevant taxonomy. A rating records which parts of the framework match the domain, how much of the domain's goal they cover, what kind of gap remains, and how confident I am in the rating. @tab:coverage-scale gives the coverage scale used in all three analyses.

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

Every rating below FULL is given one of the following gap types: coverage gap, depth gap, specificity gap, scope difference or needs review. A domain rated FULL has no gap. A NONE rating or a missing match is not automatically a deficiency in the framework, and the framework's intended purpose is considered before a gap type is assigned (see @sec:problem). Each rating also has a confidence level of high, medium or low. Low-confidence ratings are marked for discussion with the supervisors.

#todo[Define each gap type in one sentence, with an example from the workbooks.]

#cite(<ai_claude_supervisor_feedback>, form: none)
