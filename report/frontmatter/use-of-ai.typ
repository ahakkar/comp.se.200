
#pdf.attach(
  "use-of-ai.typ",
  relationship: "source",
  mime-type: "text/vnd.typst",
  description: "The Typst source code for the front matter section describing how AI was used in producing this work.",
)

== Names and versions of AI tools

We hereby declare, that the AI-based applications used in this work are as follows:

#table(
	align: top + left,
	columns : (70%,30%),
	table.header(
		[*Application*],
		[*Version*]
	),
	[Claude web chat],
	[Sonnet 5.5. High],
)

== Purpose of using AI tools

AI web chat was used to generate the mandatory test function files.

== Parts of this work where AI tools were used

The two `function.AI.test.js` files in `/lib/test` folder of the project's code repository.