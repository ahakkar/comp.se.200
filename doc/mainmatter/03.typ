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

#table(
  columns: (auto, auto, auto, auto, auto),
  inset: 10pt,
  align: horizon,
  table.header(
    [*JSRE*], [*Engine*], [*Language*], [*Node.js compat*], [*Complexity*],
  ),
  [Bun],     [WebKit],[Rust], [Yes], [Simplest],
  [Deno],    [V8],    [Rust], [No],  [Average],
  [Node.js], [V8],    [C++],  [Yes], [Most complex],
)

Based on an investigation of the three alternatives, Bun looks most suitable for the project's needs.
It is the simplest to get started with, just run a single pre-compiled binary.
It comes with a runtime, package manager, bundler, test runner and native TypeScript and JSX support.
Bun can also create test coverage files in many formats, including lcov, which can be directly plugged into a GitHub Coveralls CI Action.

Considering the recent rapid rise of AI generated code and exploits, reducing the attack surface by minimizing the amount of dependencies to zero seems to be a prudent choice.
Bun has no dependencies itself and we don't need to install any packages to be able to test our software.

For E2E tests Playwright is a common choice, which can be used to automate browser testing with many languages like JavaScript, Python, C\# and Java.
Since the production environment of the project has not been defined, it is rather difficult to say with absolute certainty which tools should be chosen.
We can only make a recommendation about the testing tools and testing environment.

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

Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.
Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.
Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.
Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum

