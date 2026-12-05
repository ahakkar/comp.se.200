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

Coveralls is a SaaS that tracks and displays test coverage over time.
The simple Coveralls GitHub action, as described in the Test plan's Appendix B, and the GitHub Issue template, as described in Test plan's Appendix C, were used as is.
The only change from Test plan was to drop reporting of the ongoing testing status to `test_status.md` file on GitHub, due to time pressure.

#figure(
  raw(read("../code/ci.yml"), lang: "yaml", block: true),
  caption: [GitHub Actions workflow for the CI pipeline],
) <lst:ci>

At @lst:ci we can see that the action is run on every push to the `main` branch, and on ever pull request. 
The tests run very fast, so we deemed it's not an issue to have them run on every push.

On lines 12-13, the action checks out the repository and setups Bun.
On line 14, the job of the CI is to run the tests with Bun JavaScript Runtime, and use it to produce the coverage report in lcov format.
On line 15, we define the CI additionally uses the stock GitHub Action provided by Coveralls itself, and it ingests our GitHub token (line 17) and the coverage file produced by Bun (line 18).
The Token is auto-generated and automatically handled, so the only Token-related task was to write the line 17.

The coverage results can be seen at the `README.md` file on project root, as Coverall badges. The results can be also examined at the Coveralls project URL: https://coveralls.io/github/ahakkar/comp.se.200

#pagebreak()

Bun can be installed by various methods depending on the user's operating system.
The instructions can be found form our Test plan or from Bun's website at https://bun.com.
After Bun has been installed, tests can be run on project root with the following command:
#pad(left: 2em)[
  - `bun test --coverage`
]

A test coverage file in lcov format can be generated with the command: 
#pad(left: 2em)[
  - `bun test --coverage --coverage-reporter=lcov`
]

The file is by default saved to coverage/lcov.info, and overwritten each time.

#highlight(fill: red.lighten(70%))[
  - Evaluate the similarities and differences in the test suites you created with AI vs self-designed. (More instructions about this was given under the Unit testing expectations -section.)
]