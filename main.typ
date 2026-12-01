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
#include "sections/front_pages/01_frontpage.typ"
#include "sections/front_pages/02_titlepage.typ"

#show: styled-page.with(
  numbering: "i",
  left-header: "Internship Report — Luca Parolini",
  right-header: "Cyber Security — Aalborg University",
)
#counter(page).update(1)

#outline(title: "Contents", indent: auto)

#include "sections/front_pages/03_preface.typ"
#include "sections/front_pages/04_abbreviations.typ"

// ----- Mainmatter (arabic numbering) -----
#show: styled-page.with(
  numbering: "1",
  left-header: "Internship Report — Luca Parolini",
  right-header: "Cyber Security — Aalborg University",
)
#counter(page).update(1)
#set heading(numbering: "1.1")

#include "sections/01_introduction.typ"
#include "sections/02_background.typ"
#include "sections/03_state_of_the_art.typ"
#include "sections/04_methodology.typ"
#include "sections/05_results.typ"
#include "sections/06_discussion.typ"
#include "sections/07_reflection.typ"
#include "sections/08_conclusion.typ"

// ----- Bibliography -----
#bibliography("sections/09_bibliography.bib", title: "References", style: "ieee")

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

#include "sections/10_appendix.typ"

// ----- Logbook (end of report; excluded from the page limit) -----
#include "sections/11_logbook.typ"
