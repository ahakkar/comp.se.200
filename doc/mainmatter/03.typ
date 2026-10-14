/** 03.typ
 *
 * This is an example chapter in a multi-file Typst project.
 *
***/

#pdf.attach(
  "03.typ",
  relationship: "source",
  mime-type: "text/vnd.typst",
  description: "The Typst source code for the citation instructions chapter 3 of this thesis.",
)

#import "../preamble.typ": *

= Tools and reporting <tools>

Since JavaScript is often a just-in-time compiled language, it requires a JavaScript runtime environment.
Based on provided project requirements, at minimum the tools used should be additionally able to run tests for JavaScript files, and generate test coverage reports.
Some of the most popular choices to run JavaScript locally are Node.Js, Bun and Deno.
They all achieve roughly the same goals with different technical solutions.
Both Deno and Bun are written with Rust, while Node.js is written with C++. 

#figure(
  table(
    columns: (auto, auto, auto, auto, auto),
    inset: 10pt,
    align: horizon,
    fill: (x, y) => if y == 0 { green.lighten(60%) },
    table.header(
      [*JSRE*], [*Engine*], [*Language*], [*Node.js compat*], [*Complexity*],
    ),
    [Bun],     [WebKit],[Rust], [Yes], [Simplest],
    [Deno],    [V8],    [Rust], [No],  [Average],
    [Node.js], [V8],    [C++],  [Yes], [Most complex],
  ),
  caption: [JSRE comparison],
) <tbl-get>


Based on an investigation of the three alternatives, Bun looks most suitable for the project's needs.
It is the simplest to get started with, just run a single pre-compiled binary.
It comes with a runtime, package manager, bundler, test runner and native TypeScript and JSX support.
Bun can also create test coverage files in many formats, including lcov, which can be directly plugged into a GitHub Coveralls CI Action.

As a downside, Bun's built-in tester does not do branch coverage, but we hope in the project's scope it is an acceptable compromise.
Considering the recent rapid rise of AI generated code and exploits, reducing the attack surface by minimizing the amount of dependencies to zero seems to be a prudent choice.
Bun has no dependencies itself and we don't need to install any packages to be able to test our software.

== Testing environment <testing-environment>

For unit testing environment, we recommend *Bun*.
If it does not work out based on limited amount of unit in phase one, we can switch to Node.js and Jest for phase two. 
Bun's Jest-style tests should be easily portable in that case.

Bun can be installed for example with these three methods @bun-install:
- macOS & Linux: `curl -fsSL https://bun.com/install | bash`
- Windows: `powershell -c "irm bun.sh/install.ps1|iex"`
- Npm: `npm install -g bun`

After installation, the Bun binary can be used to run tests with `bun test`, with `expect`, `describe`, hooks and built-in mocking.
Test coverage is built-in with `bun test --coverage`, and it can produce an lcov-file with `-coverage-reporter=lcov`.
Coveralls accepts lcov, and the Coveralls GitHub Action can upload it from a GitHub Actions job.
For GitHub Actions a `.yaml` file must be created which defines how the test Action works.
An example of what the file could look like can be found from @example-coveralls-github.



== Reporting <reporting>

This document is a snapshot, so it will be not be updated later as testing is ongoing.
To consolidate information to a single source, so stakeholders don't need to browse between many tools and sites, we recommend using only GitHub for everything.
Instead GitHub automation on each push to `main` will generate a JUnit XML, console output and coveralls test coverage.

A dedicated `test_status.md` file on the GitHub could be manually kept upt to date to indicate how much testing has been done to each file.
It could be possible to add a small Coveralls badge to the `README.md`, which is a common strategy in many software projects.
Interested stakeholders can check on the progress directly from the GitHub repository.

== Defect tracking <defect-tracking>

When issues are found during testing (and many will be found!), they will be manually raised as GitHub issues to the project repository.
Each issue shall use a bug report template, which documents the bug, how to reproduce it, and the severity. 
An example template can be found from @github-issue-template, but we will implement the final template to GitHub directly.
Since the library we are testing is not in use, and it's use is only considered, every bug shall be recorded only in its severity, not priority.
For this use severity labels such as `blocks-adoption` and `minor` should be sufficient.

== Metrics and quality gates <metrics-quality>

*Entry criteria*

- The library builds and installs from the latest provided version
- Bun test environment and test runner works
- List of ten functions to be tested is known, scope is agreed
- Bug reporting process is in place (GitHub issue template, labels)

*Exit criteria*

- All in-scope ten functions have been tested by the planned test cases
- All planned tests have been executed, with no blocked or unexplainably skipped tests
- All found bugs are documented as GitHub issues
- Test coverage targets have been met (100 % of functions, 80 % of statements, 70 % of branches)
- Results are summarized in test_status.md (pass/fail counts, open bugs by severity, known limitations)
- Recommendation to adopt / wrap / don't adopt the utility library

