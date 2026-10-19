/** abstract.typ
 *
 * Fill in the English abstract of your thesis in this file. The
 * preamble is imported, in case you wish to use commands defined
 * there.
 *
***/

#pdf.attach(
  "abstract.typ",
  relationship: "source",
  mime-type: "text/vnd.typst",
  description: "Typst source code for the English abstract of this thesis.",
)

#import "../preamble.typ": *

Based on an examination, the previous team’s implementation of a custom utility library is a untested, buggy mess which should not be used. 
Many inspected functions had varying amounts of bugs.
Testing and spending any further time with the provided utility library @comp-se-200 is most likely a waste of everyone’s time, since a bug-free, well tested utility library already exists. 

The library as it stands now, looks like a bad and buggy partial implementation of the Lodash @lodash utility library. 
As a recommendation and a best practice @bloch2018effective[p. 259] @thomas2019pragmatic we advise to simply use Lodash instead directly with the E-commerce platform, and accept the previous teams’ work with their own utility library as a total loss. 

[_Since this is a course assignment we will nevertheless proceed to do as instructed in the CI Assignment instructions._] 
The requirement is to implement unit tests for the utility library's 10 most critical functions.
We prioritized all of the utility library's functions using a prioritization matrix.
First we created multiple end to end scenarios, and in context of them we rated the library's functions based on criticality, breadth, complexity and edge value handling. 
As a result we found out testing should be prioritized to filter, toNumber, isEmpty, reduce, toString, get, toInteger, slice, difference and memoize functions.

To implement unit tests and generate test reports, we recommend using Bun.
Out of the evaluated options Bun is a simple zero-dependency product which should be more than enough for the testing purposes.
We also present the general design principles of unit tests we shall use when implementing tests, and give example unit tests for toString and toInteger.
Other types of testing and using AI in testing is also covered in the end of the test plan.