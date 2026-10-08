/** 04.typ
 *
 * This is an example chapter in a multi-file typst project.
 *
***/

#pdf.attach(
  "04.typ",
  relationship: "source",
  mime-type: "text/vnd.typst",
  description: "The Typst source code for the example conclusions chapter 4 of this thesis.",
)

#import "../preamble.typ": *

= Tests <tests>

Test contents

== In-text citations <in-text-citations>

For the unit testing of the library: Give short explanation of the general principles you shall apply when designing the unit tests 

== In addition <in-addition>

Provide detailed unit tests for two of the selected utility library functions. 

No AI usage allowed in this section (due to upcoming instructions in phase 2 for comparing human created tests with AI generated) 

Design comprehensive set of unit tests for at least two of the utility library functions.
You do not need to provide the code for them yet, but used parameters and expeted results/behavior and purpose of the test case is enough. 
Note also if you need to stub anything for their unit testing. 

== Other testing <other-testing>

For E2E tests Playwright is a common choice, which can be used to automate browser testing with many languages like JavaScript, Python, C\# and Java.
Since the production environment of the project has not been defined, it is rather difficult to say with absolute certainty which tools should be chosen.
We can only make a recommendation about the testing tools and testing environment.

However as an addition to unit tests other testing activities should be considered and probably used when it comes to the e-commerce application. The other planned testing activities would be:
- Integration testing
- Security testing
- Performance and load testing
- Usability testing
- Acceptance testing
"Addition information about these testing approaches can be found in Appendix XX"
(laitetaanko näistä appendixiin linkki johonkin wikiin, esim https://en.wikipedia.org/wiki/Integration_testing ? Ei ole välttämätön mutta silloin tässä ei tarvitsis niitä avata)

In addition, it should be considered that the highest-risk areas of the application are likely to be the shopping cart functionality, checkout process, user authentication and all operations related to payment. Failures in the these areas are highly likely to negatively the affect customer experience. Therefore, testing in general should have high priority for these features. Both individual test cases and end-to-end customer journey testing should be applied to ensure the correct functionality.

*Placeholder text below:*

What kind of other testing should be performed in the context of the e-commerce store, given what you know from the description and the e2e scenarios you created. 
The depth of the testing? 
What is important?
What are potential risky areas? 
Provide guidance for the testers.

Even if the actual test implementation in the 2nd phase will be more limited, this section is expected to discuss testing beyond unit tests.

== AI and testing <ai-testing>