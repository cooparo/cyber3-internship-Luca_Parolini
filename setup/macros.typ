// AAU report template (Typst port) — custom macros
// Equivalent to setup/macros.tex: the AAU cover page and the
// title-page info table + abstract box.

// Plain cover page: big title, AAU logo, department/university/date.
// Equivalent to \input{sections/front_pages/frontpage} (the simple
// \begin{titlepage} block in the LaTeX template).
#let aau-frontpage(
  title: "",
  logo: none,
  department: "",
  university: "Aalborg University",
  country: "Denmark",
  date: none,
) = page(
  header: none,
  footer: none,
  numbering: none,
)[
  #align(center + horizon)[
    #text(size: 22pt, weight: "bold", title)

    #v(3cm)

    #if logo != none [
      #image(logo, width: 22%)
      #v(2cm)
    ]

    #department \
    #university \
    #country \
    #if date != none [#date] else [#datetime.today().display("[day padding:none] [month repr:long] [year]")]
  ]
]

// AAU info-table title page: department/logo header, a two-column
// project-info + abstract layout. Equivalent to the \aautitlepage +
// \englishprojectinfo macros combined in sections/front_pages/titlepages.tex.
#let aau-titlepage(
  logo: none,
  title: "",
  theme: "",
  period: "",
  participant: "",
  supervisors: (),
  date: none,
  department: "",
  university: "Aalborg University",
  website: "",
  abstract: [],
) = page(
  header: none,
  footer: none,
  numbering: none,
)[
  #grid(
    columns: (35%, 1fr),
    column-gutter: 1em,
    align: (left, right),
    if logo != none [#image(logo, width: 100%)] else [],
    [
      *#department* \
      #university \
      #if website != "" [#link(website)[#website]]
    ],
  )

  #v(2em)

  #grid(
    columns: (35%, 1fr),
    column-gutter: 1.5em,
    [
      *Title:* \
      #title
      #v(0.8em)

      *Project Period:* \
      #period
      #v(0.8em)

      *Theme:* \
      #theme
      #v(0.8em)

      *Participant:* \
      #participant
      #v(0.8em)

      *Supervisor(s):* \
      #for s in supervisors [#s \ ]
      #v(0.8em)

      *Date of Completion:* \
      #if date != none [#date] else [#datetime.today().display("[day padding:none] [month repr:long] [year]")]
    ],
    [
      *Abstract:*

      #box(width: 100%, stroke: 0.5pt, inset: 10pt)[
        #abstract
      ]
    ],
  )
]

// Simple abbreviations/acronyms table.
// entries: array of (short, long) pairs, e.g.
//   ("RAM", "Random Access Memory")
#let abbreviations-table(entries: ()) = {
  if entries.len() == 0 {
    return []
  }
  table(
    columns: (auto, 1fr),
    stroke: none,
    ..entries.map(e => (strong(e.at(0)), e.at(1))).flatten()
  )
}

// Logbook table: one row per week, with bullet-point lists for the
// planned objectives and the progress made.
// entries: array of (week, objectives, progress) triples, where
// objectives/progress are arrays of strings, e.g.
//   (1, ("Read onboarding material",), ("Completed onboarding",))
#let logbook-table(entries: ()) = {
  if entries.len() == 0 {
    return []
  }
  table(
    columns: (auto, 1fr, 1fr),
    align: (center + horizon, left, left),
    table.header([*Week*], [*Objectives*], [*Progress*]),
    ..entries
      .map(e => (
        strong(str(e.at(0))),
        list(..e.at(1).map(o => [#o])),
        list(..e.at(2).map(p => [#p])),
      ))
      .flatten()
  )
}

// Markers for missing content, sources or confirmations.
//   #todo[...]     only for me: red, hidden in the release build
//   #todo-sup[...] for me and the supervisors: orange, always shown,
//                  also in the release build
// The release build hides the first kind with
//   typst compile --input hide-todos=true main.typ
// The markers stay in the source either way, so
// `grep -rn "#todo" sections` lists what remains.
#let show-todos = sys.inputs.at("hide-todos", default: "false") != "true"
#let todo(body) = if show-todos {
  text(fill: red, weight: "bold")[[TODO: #body]]
}
#let todo-sup(body) = text(fill: rgb("#d97706"), weight: "bold")[[TODO (s): #body]]
