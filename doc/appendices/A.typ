/** A.typ
 *
 * This is an example appendix chapter in a multi-file Typst project.
 *
***/

#pdf.attach(
  "A.typ",
  relationship: "source",
  mime-type: "text/vnd.typst",
  description: "The Typst source code for the example attachment A of this thesis.",
)

#import "../preamble.typ": *

= Coveralls GitHub Action <example-coveralls-github>

A simple example .yaml definition which showcases what the Coveralls GitHub Action definition file @coveralls-github-action could look like.


```
name: Coverage

on:
  push:
    branches: [main]
  pull_request:

jobs:
  coverage:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: oven-sh/setup-bun@v2
      - run: bun test --coverage --coverage-reporter=lcov
      - uses: coverallsapp/github-action@v2
        with:
          github-token: ${{ secrets.GITHUB_TOKEN }}
          file: coverage/lcov.info
```