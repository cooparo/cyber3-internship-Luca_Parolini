// AAU report template (Typst port)
// Ported from the AAU LaTeX report template
// (Jesper Kjær Nielsen, 2015; modified by Andreas Højrup, 2023)
//
// Structure mirrors the original report.tex:
//   preamble/macros -> frontmatter (roman numerals) -> mainmatter
//   (arabic) -> bibliography -> appendix (alph)

#import "/setup/preamble.typ": doc-setup, styled-page

#show: doc-setup.with(
  title: "[REPORT TITLE]", // TODO: replace with your report's title
  author: "Luca Parolini",
)

// ----- Frontmatter (no header/footer, then TOC/preface/abbreviations
// with header/footer, all roman-numbered) -----
#include "sections/front_pages/frontpage.typ"
#include "sections/front_pages/titlepage.typ"

#show: styled-page.with(
  numbering: "i",
  left-header: "Internship Report — Luca Parolini",
  right-header: "Cyber Security — Aalborg University",
)
#counter(page).update(1)

#outline(title: "Contents", indent: auto)

#include "sections/front_pages/preface.typ"
#include "sections/front_pages/abbreviations.typ"

// ----- Mainmatter (arabic numbering) -----
#show: styled-page.with(
  numbering: "1",
  left-header: "Internship Report — Luca Parolini",
  right-header: "Cyber Security — Aalborg University",
)
#counter(page).update(1)
#set heading(numbering: "1.1")

#include "sections/introduction.typ"
#include "sections/project_description.typ"
#include "sections/background.typ"
#include "sections/methodology.typ"
#include "sections/design_implementation.typ"
#include "sections/results.typ"
#include "sections/discussion.typ"
#include "sections/conclusion.typ"

// ----- Bibliography -----
#bibliography("sections/bibliography.bib", title: "References", style: "ieee")

// ----- Appendix (alph-numbered pages; switch to "i" if it grows past
// ~27 pages, matching the original template's note) -----
#show: styled-page.with(
  numbering: "A",
  left-header: "Internship Report — Luca Parolini",
  right-header: "Cyber Security — Aalborg University",
)
#counter(page).update(1)
#counter(heading).update(0)
#set heading(numbering: "A.1")

#include "sections/appendix.typ"

// ----- Logbook (end of report; excluded from the page limit) -----
#include "sections/logbook.typ"
