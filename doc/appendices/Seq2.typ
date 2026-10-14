#import "@preview/scholarly-tauthesis:0.23.1" as tauthesis

#pdf.attach(
  "Seq2.typ",
  relationship: "source",
  mime-type: "text/vnd.typst",
  description: "The Typst source code for the cross-referencing test attachment B of this thesis.",
)

#import "../preamble.typ": *

= Sequence diagram: cart edits and totals <cart-edits-and-totals>

#figure(
  image("../images/scenario_2_sequence.png", width: 63%),
  caption: [Sequence diagram: Cart edits and totals]
)