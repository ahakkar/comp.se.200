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
The two changes from Test plan was to drop reporting of the ongoing testing status to `test_status.md` file on GitHub, due to time pressure.
We also added, based on Test Plan feedback, a finer-grained severity categorization for our Bug report template (critical, major, minor, trivial), and also priority labels (P1, P2, P3) for GitHub issues.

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

Compared to user designed & written tests, AI wrote a lot more test cases, which supposedly test the functions more thoroughly. 
AI was significantly more motivated in doing edge case testing, negative case testing, examining all kinds of input values including various types, null and undefined, objects etc.
AI generated tests also exercise various rather uncommon looking cases, like providing a deeply-nested (1000) array to toString.

Overall AI test cases represent a lot better knowledge of JavaScript and it's intimacies, than one or two web development courses from years ago really teach.
To reach the same level of apparent thoroughness, it would require probaby years of work to get to the same level.
Much of the testing need is caused by JavaScript's type system.
Many test cases could simply be discarded with a statically typed programming language like Rust.
On the other hand, currently world runs on JavaScript - not just regular consumer web apps, but also large automation system monitoring in factories all around the world, for example.
Thus JavaScript programming and testing skills are valuable for many people, even when it's not the ideal programming language.