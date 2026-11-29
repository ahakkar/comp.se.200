/** 02-ci.typ
 *
 * This is an example chapter in a multi-file Typst project.
 *
***/

#pdf.attach(
  "02-ci.typ",
  relationship: "source",
  mime-type: "text/vnd.typst",
  description: "The Typst source code for the writing instructions chapter 2 of this thesis.",
)

#import "../preamble.typ": *

= Implementation of CI-pipeline and tests

- Document your implementation and any alterations to your test plan. Having needed changes is ok, but you should describe them in the test report.
- Include description and explanation of your GihubActions Workflow / configurations. The reader should understand what the parts of your pipeline do and why they have been included.
- Include instructions on how to run your unit tests and generate coverage report locally.
- Evaluate the similarities and differences in the test suites you created with AI vs self-designed. (More instructions about this was given under the Unit testing expectations -section.)