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

Shortly, the utility library should not be used with the E-Commerce application.
It could be used, but it does not make much sense to use it.
Performed testing passes our unit testing quality gates outlined in the Test Plan section 3.4.

Overall the quality of the library is decent, but it is a legacy library, meaning no proper docs or test exist for it.
Considering the alternatives like LODASH, documenting, testing and fixing a custom library does not make financial sense.
The path of least resistance and least amount of money used would be to use an existing popular JavaScript utility library, which someone else maintains.
It would then be off the company's balance sheet - no ongoing maintenance costs, development costs, testing costs or other costs related to a custom library no one else uses.
Trying to commercialize the library does not make sense either - no one would want to real money for a basic JS utility library.

Line coverage tells about the situation only partly, since many functions call the base functions in `/internal` folder.
In addition, the .internal function's line coverage should be examined and evaluated.
The coverage requirement should be part of CI, where a too low unit test coverage fails the CI.
Next step would be fixing bugs, and then implementing UI testing with playwright, and integration testing to the E-Commerce application.
Overall the testing done so far for the utility library gives a basic overview of a slice of the library.
It could be used as the starting point for proper testing of the library and E-Commerce application.
