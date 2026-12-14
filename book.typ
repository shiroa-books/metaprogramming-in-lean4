#import "@preview/shiroa:0.4.0": *

#show: book

#book-meta(
  title: "Metaprogramming in Lean 4",
  authors: ("Arthur Paulino", "Damiano Testa", "Edward Ayers", "Evgenia Karunus", "Henrik Böving", "Jannis Limperg", "Siddhartha Gadgil", "Siddharth Bhat"),
  repository: "https://github.com/leanprover-community/lean4-metaprogramming-book",
  summary: [
    = Main
    - #chapter("chapters/main/01-intro.typ")[Introduction]
    - #chapter("chapters/main/02-overview.typ")[Overview]
    - #chapter("chapters/main/03-expressions.typ")[Expressions]
    - #chapter("chapters/main/04-metam.typ")[MetaM]
    - #chapter("chapters/main/05-syntax.typ")[Syntax]
    - #chapter("chapters/main/06-macros.typ")[Macros]
    - #chapter("chapters/main/07-elaboration.typ")[Elaboration]
    - #chapter("chapters/main/08-dsls.typ")[Embedding DSLs By Elaboration]
    - #chapter("chapters/main/09-tactics.typ")[Tactics]
    - #chapter("chapters/main/10-cheat-sheet.typ")[Lean4 Cheat-sheet]
    = Extra
    - #chapter("chapters/extra/01-options.typ")[Options]
    - #chapter("chapters/extra/03-pretty-printing.typ")[Pretty Printing]
    = Solutions
    - #chapter("chapters/solutions/03-expressions.typ")[Expressions]
    - #chapter("chapters/solutions/04-metam.typ")[MetaM]
    - #chapter("chapters/solutions/05-syntax.typ")[Syntax]
    - #chapter("chapters/solutions/07-elaboration.typ")[Elaboration]
    - #chapter("chapters/solutions/09-tactics.typ")[Tactics]
  ],
)

// re-export page template and helpers
#import "/templates/page.typ": project
#import "/templates/helpers.typ": lean-output, example-file, callout
#let book-page = project
#let cross-link = cross-link
