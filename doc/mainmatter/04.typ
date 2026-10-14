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
- We shall test the library's error handling and invalid input handling, including unexpected types.
- We shall avoid using mocks, instead using real objects and state whenever feasible.
- For repetitive tests we shall use each() or similar instead of explicit loops.
- We shall use test coverage reports as a method to find untested code, not just a KPI.

== Unit tests for two functions <detailed-unit-test-examples>

As a note, these tests will be a lot more comprehensive, by examining boundary value handling more closely, using each() to test various different values and types in a loop etc. as described above in the general design principles.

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
    [T1], [Valid str], [Converts a valid string to a number], [`'1.5'`], [`1.5`],
    [T2], [Invalid str], [Should fail an invalid string], [`aabbcc`], [`NaN`],
    [T3], [Valid num], [Should return valid num without change], [5],[5],
    [T4], [Empty str], [Converts an empty string to 0], [''], [0],
    [T5], [Neg numbers], [Handles negative number], [-10], [-10],
    [T6], [Null], [Converts null to zero], [null], [0],
    
  ),
  caption: [Unit tests for function2.js],
) <tbl-get>

== Other testing <other-testing>

For E2E tests Playwright is a common choice, which can be used to automate browser testing with many languages like JavaScript, Python, C\# and Java.
Since the production environment of the project has not been defined, it is rather difficult to say with absolute certainty which tools should be chosen.
We can only make a recommendation about the testing tools and testing environment.

However as an addition to unit tests other testing activities should be considered and probably used when it comes to the e-commerce application. The other planned testing activities would be:

Terminology follows the ISTQB glossary @istqb-glossary.

#figure(
  table(
    columns: (auto, 1fr, auto),
    align: (left, left, center),
    fill: (x, y) => if y == 0 { green.lighten(60%) },
    table.header(
      [*Test type*], [*Focus in this project*], [*Priority*],
    ),
    [Integration], [Interfaces between cart, checkout, payment provider and user accounts], [High],
    [End-to-end], [Complete customer interactions from product search to order confirmation, e.g. with Playwright @playwright], [High],
    [Security], [Authentication, session handling, payment data, common web vulnerabilities @owasp-wstg], [High],
    [Performance and load], [Response times and stability of checkout under peak traffic], [Medium],
    [Usability], [Ease of navigation and checkout; accessibility @wcag22], [Medium],
    [Acceptance], [Business requirements verified with the product owner before release], [High],
  ),
  caption: [Planned test types beyond unit testing],
) <tbl-test-types>

In addition, it should be considered that the highest-risk areas of the application are likely to be the shopping cart functionality, checkout process, user authentication and all operations related to payment. Failures in the these areas are highly likely to negatively affect the customer experience. Therefore, testing in general should have high priority for these features. Both individual test cases and end-to-end customer journey testing should be applied to ensure the correct functionality.

== AI and testing <ai-testing>

In the application in question, using AI as a helper for testing and test creation could be very fruitful. However, it has to be acknowledged that using AI extensively without understanding the feedback it provides, can possibly backfire. AI should and could be used as a guiding element and a helper rather than as a master that decides the factors of testing. In general, AI is a powerful tool when used wisely, but a potential liability when relied upon blindly, much like fire.

After a person with knowledge of unit testing or similar software platforms has prepared the basic framework for the unit tests, AI could be used to enhance them and to see if it could offer something extra or if something has been forgotten. AI can also be very effective in detecting logical errors in code. The person using AI just has to understand what the code does and what is being offered by the AI.

So far, AI has been used in this document to improve grammar and proof read the text, rather than to text generate content itself.
The largest problem of using AI is that it athropies the user's skills and prevents the user from even learning any real skills at all.
For example, an AI agent could be used to trivially generate the whole test plan, or the unit tests, but what would the user of such tool learn in that case?
At least not how to do it by themselves, so they are less likely to be able to judge the outpuf of the AI.
When the user is not able to judge the output of AI due to their lack of knowledge, it more easily results in accepting the AI output, no matter what it's quality is, or what errors it may contain.

Especially at University level it is perhaps the most important task of a student to learn the subject matter by themselves.
Even if today's firms do not appear to value human knowledge, instead chasing the result of everlasting growth in revenue and dividends, a student will do themselves a disservice by relying on AI too much during their studies.

Nevertheless all this is problematic for a student, since it seems to be a very important to master the efficient use of AI tools, agents and other AI practices, and experiment with them especially by doing hobby projects.
That way the student can try to present themselves as 'AI Native' when applying for jobs, and thus raise their market value in the eyes of potential employers.
