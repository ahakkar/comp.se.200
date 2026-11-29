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

#highlight(fill: red.lighten(70%))[
  - Make reports of any bugs or issues you happen to find (if any). You must also make proper bug reports of the issues you find even if you create reports, such as .html files, automatically or even if you fixed the bug. While it is typical that unit testing level bugs get fixed rather than reported, in this assignment fixing the bugs is not expected, but reporting is. The reports themselves should be in appendixes or another suitable place for collection of bug reports (for example Github Issues) but you should summarize the findings in the main report as well as refer to where the bugs are stored.
]

#highlight(fill: red.lighten(70%))[
  - Estimate the overall quality of the tested library. Is it ready for production? Should it be used with the E-Commerce application? Is the E-Commerce application ready for production/did it pass your 'quality gates'?
]

#highlight(fill: red.lighten(70%))[
  - Estimate the test coverage. Was the library "fully tested"? How about the E-Commerce application? Is there a need for further tests?
]