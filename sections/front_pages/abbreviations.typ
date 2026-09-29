// Equivalent to sections/front_pages/abbreviations.tex.
// Unnumbered, part of the roman-numbered frontmatter.

#import "/setup/macros.typ": abbreviations-table

#set heading(numbering: none)

= Abbreviations

// Add entries as (short, long) pairs, e.g.:
// ("RAM", "Random Access Memory"),
// ("OS", "Operating System"),
#abbreviations-table(entries: (
))
