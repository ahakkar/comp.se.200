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