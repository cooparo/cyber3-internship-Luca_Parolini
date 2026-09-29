// AAU report template (Typst port)
// Ported from the AAU LaTeX report template
// (Jesper Kjær Nielsen, 2015; modified by Andreas Højrup, 2023)
//
// This file sets up fonts, spacing, headings, code blocks and the
// header/footer styles used throughout the document. It mirrors the
// role of setup/preamble.tex + the \pagestyle switches in the
// original LaTeX main.tex.

// Base document styling. Wrap the whole document with:
//   #show: doc-setup.with(title: "...", author: "...")
#let doc-setup(title: "", author: "", body) = {
  set document(title: title, author: author)

  set page(
    paper: "a4",
    margin: (top: 25mm, bottom: 25mm, x: 20mm),
  )

  set text(
    font: "New Computer Modern",
    size: 11pt,
    lang: "en",
  )

  set par(
    justify: true,
    leading: 0.65em,
    first-line-indent: 0pt,
  )

  set heading(numbering: "1.1")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    v(0.5em)
    text(size: 20pt, weight: "bold", it)
    v(1em)
  }
  show heading.where(level: 2): it => {
    v(0.8em)
    text(size: 14pt, weight: "bold", it)
    v(0.4em)
  }
  show heading.where(level: 3): it => {
    v(0.6em)
    text(size: 12pt, weight: "bold", it)
    v(0.3em)
  }

  set list(indent: 1em)
  set enum(indent: 1em)

  show link: set text(fill: rgb("#0000cc"))

  // code block styling (roughly mirrors the listings/minted setup)
  show raw.where(block: true): it => block(
    fill: rgb("#f2f2ea"),
    stroke: 0.5pt + rgb("#cccccc"),
    inset: 8pt,
    radius: 3pt,
    width: 100%,
    it,
  )
  show raw.where(block: false): box.with(
    fill: rgb("#f2f2ea"),
    inset: (x: 3pt, y: 0pt),
    outset: (y: 3pt),
    radius: 2pt,
  )

  set table(stroke: 0.5pt)

  body
}

// Shared header/footer + page-numbering style used from the table of
// contents onward (equivalent to \pagestyle{fancy} plus whichever
// \pagenumbering{...} is active at that point).
//
// A bare `set page(...)` inside a function called as `#f()` does NOT
// leak its style to the surrounding content (the set rule is scoped
// to the function's own body, which returns nothing). The correct
// mid-document idiom is `#show: styled-page.with(...)`, which wraps
// everything from that point onward as `body` — usable repeatedly,
// each call restyling the remainder until the next one.
#let styled-page(numbering: "1", left-header: "", right-header: "", body) = {
  set page(
    numbering: numbering,
    header: [
      #set text(size: 9pt)
      #grid(
        columns: (1fr, 1fr),
        align(left, left-header),
        align(right, right-header),
      )
      #v(-0.4em)
      #line(length: 100%, stroke: 0.4pt)
    ],
    footer: [
      #set text(size: 9pt)
      #align(right, context counter(page).display())
    ],
  )
  body
}
