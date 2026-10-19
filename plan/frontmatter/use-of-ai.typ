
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
	[ChatGPT],
	[GPT-6],
)

== Purpose of using AI tools

We used abovementioned AI tools as a search engine, and to clarify the possible meaning of the task at hand.
It feels like the Internet search engine result quality has gone down over the years, especially since the major use of LLM's for web page generation prolifirated after their mass introduction in 2023.
An AI chat can respond more specifically to user requests about what sources could be further investigated, when the user wants to expand their knowledge on a certain subject.

== Parts of this work where AI tools were used

Work on understanding using the Tauthesis Typst template and Typst syntax.
Transpiling Draw.io diagram screen captures to Mermaid's DSL.
Suggesting alternative JavaScript runtime engines for Node.js to explore.
Suggesting a potential ranking method for prioritizing the functions of the library to be tested.
Generating Python code which creates a template JSON for users to fill.
Generating Typst code which reads the JSON and draws the Prioritization matrix table on apppendix @lib-prio-matrix.