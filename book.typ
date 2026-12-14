#import "@preview/shiroa:0.4.0": *

#show: book

#book-meta(
  title: "Metaprogramming in Lean 4",
  authors: ("Arthur Paulino", "Damiano Testa", "Edward Ayers", "Evgenia Karunus", "Henrik Böving", "Jannis Limperg", "Siddhartha Gadgil", "Siddharth Bhat"),
  repository: "https://github.com/leanprover-community/lean4-metaprogramming-book",
  summary: [
    = Main
    - #chapter("chapters/main/01-intro.typ")[1\. Introduction]
    - #chapter("chapters/main/02-overview.typ")[2\. Overview]
    - #chapter("chapters/main/03-expressions.typ")[3\. Expressions]
    - #chapter("chapters/main/04-metam.typ")[4\. MetaM]
    - #chapter("chapters/main/05-syntax.typ")[5\. Syntax]
    - #chapter("chapters/main/06-macros.typ")[6\. Macros]
    - #chapter("chapters/main/07-elaboration.typ")[7\. Elaboration]
    - #chapter("chapters/main/08-dsls.typ")[8\. Embedding DSLs By Elaboration]
    - #chapter("chapters/main/09-tactics.typ")[9\. Tactics]
    - #chapter("chapters/main/10-cheat-sheet.typ")[10\. Lean4 Cheat-sheet]
    = Extra
    - #chapter("chapters/extra/01-options.typ")[11\. Options]
    - #chapter("chapters/extra/03-pretty-printing.typ")[12\. Pretty Printing]
    = Solutions
    - #chapter("chapters/solutions/03-expressions.typ")[13\. Expressions]
    - #chapter("chapters/solutions/04-metam.typ")[14\. MetaM]
    - #chapter("chapters/solutions/05-syntax.typ")[15\. Syntax]
    - #chapter("chapters/solutions/07-elaboration.typ")[16\. Elaboration]
    - #chapter("chapters/solutions/09-tactics.typ")[17\. Tactics]
  ],
)

// re-export page template and helpers
#import "/templates/page.typ": project
#import "/templates/helpers.typ": lean-output, example-file, callout
#let book-page = project
#let cross-link = cross-link
