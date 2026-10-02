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
At minimum the tools used should be additionally able to run tests for JavaScript files, and generate test coverage reports.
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

Based on an investigation, of the three alternatives, Bun looks most promising.
It is the simplest to get started with, just run a single pre-compiled binary.
It comes with a runtime, package manager, bundler, test runner and native TypeScript and JSX support.
Bun can also create test coverage files in many formats, including lcov, which can be directly plugged into GitHub Coveralls CI Action.

== Testing environment <testing-environment>

Describe the testing environment, the tools used and their purpose 

== Reporting <reporting>

Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.
Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.
Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.
Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum

== Defect tracking <defect-tracking>

Details about defect tracking, E.g. tool to be used, what information of defect life cycle we want to track, explanation of criticality and priority levels of bugs, bug templates. 

== Metrics and quality gates <metrics-quality>

Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.
Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.
Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.
Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum

