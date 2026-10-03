
#import "@preview/scholarly-tauthesis:0.23.1" as tauthesis

#pdf.attach(
  "B.typ",
  relationship: "source",
  mime-type: "text/vnd.typst",
  description: "The Typst source code for the cross-referencing test attachment B of this thesis.",
)

#import "../preamble.typ": *

= GitHub Issue template <github-issue-template>

The template is applied by GitHub to each new Issue created automatically.
Issues without a template can't be created.
Template syntax reference:
https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/syntax-for-issue-forms

```
---
name: Bug report
about: Report a bug found while unit testing the library
title: "[BUG] <function/module>: short description"
labels: bug
assignees: ""
---

## Function / module under test
<!-- e.g. utils.parse_date() in lib/src/dates.js -->

## Summary
<!-- One or two sentences: what goes wrong? -->

## Test case
<!-- The minimal input or test code that triggers the bug -->

## Expected result
<!-- What should happen? Cite function docs or source if possible. If undocumented, say so. -->

## Actual result
<!-- What happens instead? Include error message, stack trace, or wrong output. -->

## Severity
<!-- Delete the ones that don't apply -->
- [ ] Blocks adoption: Prevents the function to be used due to a critical bug.
- [ ] Minor: cosmetic bug or edge case

## Environment
- JavaScript Runtime version:
- OS:

## Notes
<!-- Optional: is this a real bug or undocumented behavior you disagree with? Related issues? Suspected cause? -->
```