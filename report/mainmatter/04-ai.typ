/** 04-ai.typ
 *
 * This is an example chapter in a multi-file typst project.
 *
***/

#pdf.attach(
  "04-ai.typ",
  relationship: "source",
  mime-type: "text/vnd.typst",
  description: "The Typst source code for the example conclusions chapter 4 of this thesis.",
)

#import "../preamble.typ": *

= AI and testing

Use of AI for this Test Report is covered at Use of AI section in frontmatter.
During testing AI was used as discussed in the plan, to supplement testing done by humans.
Basically that meant producing the two AI generated test files for the mandatory AI tests, labeled as function.AI.test.js in `/lib/test`.
They were generated with one shot prompt with Claude Opus 5.5 'high' in the web browser on www.claude.ai. 
The prompt and the function files and any additional function files the files recursively included were pasted to the AI chat.
Resulting test file was saved to the project's files.

AI could be used to generate a full test suite with AI for the whole library, including the `/internal` folder.
It wouldn't make that much sense, as described in previous chapter, but it is possible, and the work would get done fast.
Ai could also be sued to generate E2E tests with Playwright, Integration tests, basically the whole test suite.
The only question is how good the AI generated tests are.
That the tests exist and they cover a certain number of the tested software could be good enough for the company.

