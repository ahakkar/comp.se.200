/** 03-findings.typ
 *
 * This is an example chapter in a multi-file Typst project.
 *
***/

#pdf.attach(
  "03-findings.typ",
  relationship: "source",
  mime-type: "text/vnd.typst",
  description: "The Typst source code for the citation instructions chapter 3 of this thesis.",
)

#import "../preamble.typ": *

= Findings and conclusions

#highlight(fill: red.lighten(70%))[N (fixme)] issues were found and they are reported on GitHub at the project repository's Issue board: https://github.com/ahakkar/comp.se.200.
Tests failing due to existing bugs are marked as `test.failing()` in unit tests.
As a summary, the following functions were tested:

#figure(
  table(
    columns: (auto, auto, auto),
    inset: 10pt,
    align: left,
    fill: (x, y) => if y == 0 { green.lighten(60%) },
    table.header(
      [*Function*], [*Line coverage*], [*Bugs found*],
    ),
    [`difference.js`], [100 %], [0],
    [`filter.js`], [100 %], [1 #highlight(fill: red.lighten(70%))[(not reported as issue]],
    [`get.js`], [100 %], [0],
    [`isEmpty.js`], [96.7 %], [0],
    [`memoize.js`], [100 %], [0],
    [`reduce.js`], [100 %], [0],
    [`slice.js`], [100 %], [1],
    [`toInteger.js`], [100 %], [0],
    [`toNumber.js`], [100 %], [0],
    [`toString.js`], [100 %], [2],
  ),
  caption: [Test coverage report for the tested functions. Note, line coverage represents only the tested function's coverage, and the .internal functions they call are not part of the coverage, since they are assumed to be perfectly bug-free.],
) <tbl-get>

#highlight(fill: red.lighten(70%))[
  - Estimate the overall quality of the tested library. Is it ready for production? Should it be used with the E-Commerce application? Is the E-Commerce application ready for production/did it pass your 'quality gates'?
]

#highlight(fill: red.lighten(70%))[
  - Estimate the test coverage. Was the library "fully tested"? How about the E-Commerce application? Is there a need for further tests?
]