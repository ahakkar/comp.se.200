/** 01-intro.typ
 *
 * This is an example introdution in a multi-file Typst project.
 *
***/

#pdf.attach(
  "01-intro.typ",
  relationship: "source",
  mime-type: "text/vnd.typst",
  description: "The Typst source code for the introduction chapter 1 of this thesis.",
)

#import "../preamble.typ": *

= Introduction

This report contains the test results for the prospective utility library.
As mentioned in the test plan, the library has no name, so it is just called "the library".
It is a bad, buggy and still mostly untested library, which looks like to be a clone of the LODASH JavaScript utility library.
The testing was done to evaluate the quality and usability of the library - does it have potential to be used with an E-Commerce site or not?

To evaluate the library, unit tests were written with Jest-style syntax for the following functions: filter, toNumber, isEmpty, reduce, toString, get, toInteger, slice, difference, memoize.
The Bun JavaScript Runtime was used to run the tests and produce coverage reports.
A GitHub CI pipeline generates reports and uploads them to Coveralls, from where coverage reports can be examined.

The document also contains description of the CI pipeline, testing findings, some discussion about AI usage in testing, and course feedback from both of the authors.
The contents can be used to evaluate whether the library is reliable enough to adopt to use, and to see what kind of defects it currently contains.
The document can be distributed to various stakeholders so they can form an educated opinion and make decisions based on the state of the library.
