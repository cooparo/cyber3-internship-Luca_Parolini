// Title page with project info table and abstract box.
// Equivalent to sections/front_pages/titlepages.tex.

#import "/setup/macros.typ": aau-titlepage

#aau-titlepage(
  logo: "/assets/aau_logo.png",
  title: "[REPORT TITLE]", // TODO: replace with your report's title
  theme: "Cybersecurity",
  period: "Fall Semester 2026",
  participant: "Luca Parolini", // TODO: confirm/adjust
  supervisors: ("Loukas Kopanias",),
  department: "Department of Electronic Systems",
  website: "https://www.es.aau.dk",
  date: none, // defaults to today
  abstract: [
    // TODO: write your abstract here
  ],
)
