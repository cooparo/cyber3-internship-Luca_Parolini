// Results chapter.

= Results <chap:results>

// Comparison matrices are built from the transcribed ratings, so they stay
// in line with scripts/rerating/ratings.csv.
#let ratings = csv("/scripts/rerating/ratings.csv", row-type: dictionary)
#let domain-names = {
  let d = (:)
  for r in csv("/scripts/rerating/domains.csv", row-type: dictionary) {
    d.insert(r.domain, r.name)
  }
  d
}
#let rating-style = (
  "FULL": (rgb("#08519c"), white, "F"),
  "PARTIAL": (rgb("#4292c6"), white, "P"),
  "RELATED": (rgb("#9ecae1"), black, "R"),
  "NONE": (rgb("#deebf7"), black, "N"),
  "N/A": (rgb("#f0f0f0"), rgb("#737373"), "–"),
)

// frameworks: array of (name in ratings.csv, column label)
#let coverage-matrix(analysis, frameworks, title: none, size: 7pt) = {
  let lookup = (:)
  for r in ratings.filter(r => r.analysis == analysis) {
    lookup.insert(r.framework + "|" + r.domain, r.coverage)
  }
  let domains = ratings
    .filter(r => r.analysis == analysis)
    .map(r => r.domain)
    .dedup()
  set text(size: size, hyphenate: false)
  set par(justify: false)
  table(
    columns: (auto, 1fr) + frameworks.map(_ => auto),
    align: (col, row) => if col < 2 { left + horizon } else { center + horizon },
    inset: (x: 3pt, y: 2.2pt),
    stroke: 0.4pt + white,
    table.header(
      ..if title != none { (table.cell(colspan: 2, align: left)[*#title*],) } else { ([], []) },
      ..frameworks.map(f => strong(f.at(1))),
    ),
    ..domains
      .map(d => (
        text(fill: rgb("#525252"), d),
        domain-names.at(d),
        ..frameworks.map(f => {
          let (bg, fg, letter) = rating-style.at(lookup.at(f.at(0) + "|" + d))
          table.cell(fill: bg, text(fill: fg, weight: "bold", letter))
        }),
      ))
      .flatten(),
  )
}

This chapter presents the coverage ratings of the three analyses and answers the second sub-question in @sec:problem: which coverage patterns and gaps appear across framework types. Each analysis is shown as a comparison matrix, followed by the patterns it shows. As stated in @sec:problem, a gap describes the fit between a framework and the SecuraTrack taxonomy. A scope difference or an N/A rating follows from what a framework is for and is not read as a weakness. @chap:discussion interprets what the findings mean for SecuraTrack.

== Security Analysis <sec:results-security>

#figure(
  coverage-matrix("security", (
    ("CIS Controls v8.1", "CIS"),
    ("NIST CSF 2.0", "CSF"),
    ("SOC 2", "SOC 2"),
    ("COBIT 2019", "COBIT"),
    ("ISO 22301", "22301"),
    ("ISO/IEC 27005", "27005"),
    ("HITRUST CSF", "HITRUST"),
    ("MITRE ATT&CK", "ATT&CK"),
  )),
  caption: [Coverage of the 24 security domains. F = FULL, P = PARTIAL, R = RELATED, N = NONE, – = N/A.],
) <tab:security-matrix>

@tab:security-matrix shows the 192 ratings of the security analysis: 76 are FULL (40%), 52 PARTIAL, 40 RELATED, one NONE and 23 N/A. The frameworks fall into two groups.

The first group covers most of the taxonomy. HITRUST CSF covers 19 of the 24 domains fully and has no rating below PARTIAL, which fits an integrated control set built from many sources. SOC 2 and COBIT 2019 cover 14 domains fully, and NIST CSF 2.0 and the CIS Controls cover 13. Of the 47 ratings below FULL in these five frameworks, 36 are specificity, depth or coverage gaps: the framework addresses the domain, but not in the detail the domain asks for. How this shows depends on the type of framework. NIST CSF 2.0 states outcomes and leaves the controls to the organization, so encryption appears only as one way to protect data. In SOC 2, several technical requirements appear only as points of focus, which guide the auditor and are not criteria, so cryptography and key management are rated PARTIAL. COBIT 2019 directs and manages IT and has no objective for cryptography or threat intelligence. The CIS Controls differ in the other direction: as a control catalog they cover the technical domains well, but risk management, physical and environmental security, and compliance and audit management lie outside their scope and are rated N/A.

The second group covers a narrow part of the taxonomy, and this follows from what the frameworks are for. ISO/IEC 27005 has its only FULL rating in risk management, and ten domains are N/A. All ten are control domains, such as identity and access management, cryptography and network security, for which the standard leaves the choice of controls to risk treatment. ISO 22301 covers business continuity fully, and six domains are N/A: identity and access management, cryptography, key and secrets management, vulnerability and patch management, endpoint and malware protection, and secure development. MITRE ATT&CK has its only FULL rating in threat management and 13 RELATED ratings, because its mitigations contribute to a domain without being controls for it. Of the 69 ratings below FULL in these three frameworks, 66 are scope differences.

Read by domain, the matrix shows where the taxonomy asks for more than most frameworks give. No framework covers key and secrets management (ST-07) fully. The best ratings are PARTIAL, for SOC 2, which names the protection of encryption keys as a point of focus, and for HITRUST CSF, which covers cryptographic keys but not non-human secrets such as API tokens. Cryptography (ST-06), threat management (ST-13), secure development (ST-18) and service and operations management (ST-23) are each covered fully by only one framework. For threat management, that framework is MITRE ATT&CK, which has no other FULL rating. At the other end, six domains are covered fully by all five frameworks in the first group: governance and security management, identity and access management, network and infrastructure security, endpoint and malware protection, backup, recovery and resilience, and third-party and supply chain risk (ST-01, ST-04, ST-10, ST-11, ST-15, ST-17).

== AI Analysis <sec:results-ai>

#figure(
  block(width: 80%, coverage-matrix("ai", (
    ("EU AI Act", "AI Act"),
    ("NIST AI RMF 1.0", "AI RMF"),
    ("ISO/IEC 42001", "42001"),
  ))),
  caption: [Coverage of the 22 AI domains. F = FULL, P = PARTIAL, R = RELATED.],
) <tab:ai-matrix>

@tab:ai-matrix shows the 66 ratings of the AI analysis: 35 are FULL (53%), 29 PARTIAL and two RELATED, and no domain is N/A. The three frameworks are close in overall coverage: the EU AI Act covers 11 domains fully, and the NIST AI RMF and ISO/IEC 42001 cover 12 each. Unlike the security frameworks, all three have AI as their subject, so no domain lies outside a framework's purpose.

The differences lie in which domains each framework covers. The EU AI Act and ISO/IEC 42001 complement each other. The Act fully covers what it requires of a high-risk AI system, such as human oversight, accuracy, robustness, and monitoring and corrective action (AI-12, AI-15, AI-16, AI-21), which ISO/IEC 42001 covers only partially. ISO/IEC 42001 fully covers organizational domains such as governance, roles and competence, third-party management, lifecycle management and continual improvement (AI-01, AI-06, AI-19, AI-20, AI-22), where the Act is partial. Fairness and explainability (AI-09, AI-11) are covered fully only by the NIST AI RMF, which names both as characteristics of trustworthy AI and has a measurement outcome for each (MEASURE 2.9 and 2.11). The AI Act and ISO/IEC 42001 address them without requiring fairness metrics or methods to explain individual outputs. Six of the RMF's ten ratings below FULL are depth gaps, and its lowest rating is RELATED for logging and record keeping (AI-14): monitoring and incident tracking imply that records exist, but event logging is not required.

Four domains have no FULL rating. Legal and regulatory compliance management (AI-02) and AI system inventory and classification (AI-04) are PARTIAL in all three frameworks. The AI Act defines its own obligations and risk classes in detail, but requires neither a wider compliance register nor an internal inventory, and the two voluntary frameworks do not refer to any jurisdiction. Cybersecurity and AI security (AI-17) is also PARTIAL in all three, because each names AI-specific threats or treats security as an objective, but leaves the controls to other standards. Privacy and personal data protection (AI-08) is left to data protection law. The AI Act is rated RELATED with a scope difference there, since it states that the GDPR is unaffected.

== Privacy Analysis <sec:results-privacy>

#figure(
  block(width: 80%, coverage-matrix("privacy", (
    ("GDPR", "GDPR"),
    ("CCPA/CPRA", "CCPA"),
    ("ISO/IEC 27701", "27701"),
  ))),
  caption: [Coverage of the 20 privacy domains. F = FULL, P = PARTIAL, R = RELATED, – = N/A.],
) <tab:privacy-matrix>

@tab:privacy-matrix shows the 60 ratings of the privacy analysis: 41 are FULL (68%), the highest share of the three analyses, 14 PARTIAL, four RELATED and one N/A. The GDPR covers 18 of the 20 domains fully, and its two PARTIAL ratings are for children and vulnerable individuals (PR-18) and for monitoring, audit and improvement (PR-20). ISO/IEC 27701 covers 14 domains fully. Its six ratings below FULL are for access and portability rights, sensitive data, breach notification, international transfers, children, and automated decisions. In each, the standard has controls for the topic but leaves the specific obligations to the applicable law. For breach notification, for example, it has controls for incident management, but no dedicated notification control and no deadline.

The CCPA, as amended by the CPRA, has the lowest coverage, with nine domains rated FULL. Its gaps follow from its design as a law on consumer rights. It requires neither a record of processing activities nor privacy by design, and contains only fragments of both, so data inventory (PR-04) and privacy by design (PR-13) are RELATED. Breach notification is regulated in a separate California statute, so breach response (PR-15) is RELATED with a scope difference. The CCPA places no restrictions on transfers outside California, so international transfers (PR-17) is the only N/A in the analysis. Children and vulnerable individuals (PR-18) is the weakest domain overall, with no FULL rating in any of the three frameworks.

== Patterns Across the Analyses <sec:results-across>

Three patterns appear across the analyses. First, coverage is higher in the analyses whose frameworks are more alike. In the security analysis, which compares frameworks of seven types, 40% of the ratings are FULL and 23 are N/A. In the AI and privacy analyses, where the frameworks share a subject, the shares are 53% and 68%, and there is one N/A in total. Each analysis uses its own taxonomy, and there are only three of them, so this is an indication and not a measured effect. Second, regulations cover what they legislate in detail and leave neighboring topics to other law: the AI Act leaves privacy to the GDPR, and the CCPA leaves breach notification to another statute. Third, in the AI and privacy analyses, the management system standards cover the organizational domains well and leave specific requirements to other sources: ISO/IEC 42001 leaves AI security controls to other standards, and ISO/IEC 27701 leaves legal obligations to the applicable law. Together, these patterns suggest that the type of a framework explains more of its coverage pattern than its topic does. @chap:discussion considers what this means for SecuraTrack.

