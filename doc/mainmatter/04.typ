/** 04.typ
 *
 * This is an example chapter in a multi-file typst project.
 *
***/

#pdf.attach(
  "04.typ",
  relationship: "source",
  mime-type: "text/vnd.typst",
  description: "The Typst source code for the example conclusions chapter 4 of this thesis.",
)

#import "../preamble.typ": *

= Tests <tests>

== General design principles of unit tests <unit-test-principles>

- We shall test the behaviour of the library's public API only.
- We shall keep the tests Fast, Independent, Repeatable, Self-validating and Timely @martin2009clean[ch. 9].
- We shall test only one concept per test, and give tests descriptive names @martin2009clean[ch. 9].
- In addition to happy paths and documented functionality, we shall also test boundaries and edge cases.
- We shall test the library's error handling and invalid input handling, including unexcpected types.
- We shall avoid using mocks, instead using real objects and state whenever feasible.
- For repetitive tests we shall use each() or similar instead of explicit loops.
- We shall use test coverage reports as a method to find untested code, not just a KPI.

== Detailed unit tests for two functions <detailed-unit-test-examples>

#figure(
  table(
    columns: (auto, auto, auto, auto, auto),
    inset: 10pt,
    align: left,
    fill: (x, y) => if y == 0 { green.lighten(60%) },
    table.header(
      [*ID*], [*Test case*], [*Purpose*], [*Input*], [*Expected*],
    ),
    [T1], [Strings], [Happy path], [`'this is a string'`], [`'this is a string'`],
    [T2], [Numbers], [Converts numbers to string], [`-0`], [`'-0'`],
    [T3], [Null], [`null` handling], [`null`], [`''`],
    [T4], [Arrays], [Array flattening], [`[1, 2, 3]`], [`'1,2,3'`],
    [T5], [Symbols], [Symbol handling], [`Symbol('foo')`], [`'Symbol('foo')'`],
  ),
  caption: [Unit tests for toString.js],
) <tbl-get>

#figure(
  table(
    columns: (auto, auto, auto, auto, auto),
    inset: 10pt,
    align: left,
    fill: (x, y) => if y == 0 { green.lighten(60%) },
    table.header(
      [*ID*], [*Test case*], [*Purpose*], [*Input*], [*Expected*],
    ),
    [T1], [Strings], [Happy path], [`'this is a string'`], [`'this is a string'`],
  ),
  caption: [Unit tests for function2.js],
) <tbl-get>

Note also if you need to stub anything for their unit testing. 

== Other testing <other-testing>

For E2E tests Playwright is a common choice, which can be used to automate browser testing with many languages like JavaScript, Python, C\# and Java.
Since the production environment of the project has not been defined, it is rather difficult to say with absolute certainty which tools should be chosen.
We can only make a recommendation about the testing tools and testing environment.

However as an addition to unit tests other testing activities should be considered and probably used when it comes to the e-commerce application. The other planned testing activities would be:
- Integration testing
- Security testing
- Performance and load testing
- Usability testing
- Acceptance testing
"Addition information about these testing approaches can be found in Appendix XX"
(laitetaanko näistä appendixiin linkki johonkin wikiin, esim https://en.wikipedia.org/wiki/Integration_testing ? Ei ole välttämätön mutta silloin tässä ei tarvitsis niitä avata)

In addition, it should be considered that the highest-risk areas of the application are likely to be the shopping cart functionality, checkout process, user authentication and all operations related to payment. Failures in the these areas are highly likely to negatively the affect customer experience. Therefore, testing in general should have high priority for these features. Both individual test cases and end-to-end customer journey testing should be applied to ensure the correct functionality.

*Placeholder text below:*

What kind of other testing should be performed in the context of the e-commerce store, given what you know from the description and the e2e scenarios you created. 
The depth of the testing? 
What is important?
What are potential risky areas? 
Provide guidance for the testers.

Even if the actual test implementation in the 2nd phase will be more limited, this section is expected to discuss testing beyond unit tests.

== AI and testing <ai-testing>