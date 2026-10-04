
#import "@preview/scholarly-tauthesis:0.23.1" as tauthesis

#pdf.attach(
  "C.typ",
  relationship: "source",
  mime-type: "text/vnd.typst",
  description: "The Typst source code for the cross-referencing test attachment B of this thesis.",
)

#import "../preamble.typ": *

= Library function prioritization matrix <lib-prio-matrix>

#let data = json("../data/prioMatrix.json")
#let w = data.weights
#let keys = data.factors
#let n = keys.len()

// missing key or null -> 0
#let num(v) = if v == none { 0 } else { v }

// Read data from json
#let rows = (
  data
    .functions
    .map(f => {
      let scores = keys.map(k => num(f.at(k, default: none)))
      let total = scores.zip(keys.map(k => w.at(k, default: 1))).map(((s, wt)) => s * wt).sum(default: 0)
      (name: f.name, cat: f.category, scores: scores, total: total, notes: f.notes)
    })
    .sorted(key: r => -r.total)
)

// Construct table from data based on json
#table(
  columns: (auto, 1fr, auto, ..(auto,) * n, auto),
  align: (center, left, left, ..(center,) * (n + 1)),
  inset: (x: 5pt, y: 4pt),
  table.header(
    [*\#*], [*Function*], [*Category*],
    ..keys.map(k => table.cell(align: bottom + center)[
      #rotate(-90deg, reflow: true)[*#k* (×#w.at(k, default: 1))]
    ]),
    [*Score*],
  ),
  ..rows
    .enumerate()
    .map(((i, r)) => (
      str(i + 1),
      raw(r.name),
      r.cat,
      ..r.scores.map(s => table.cell(fill: luma(calc.max(0, 255 - 30 * s)))[#s]),
      strong(str(r.total)),
    ))
    .flatten(),
)
