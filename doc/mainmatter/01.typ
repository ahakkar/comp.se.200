/** 01.typ
 *
 * This is an example introdution in a multi-file Typst project.
 *
***/

#pdf.attach(
  "01.typ",
  relationship: "source",
  mime-type: "text/vnd.typst",
  description: "The Typst source code for the introduction chapter 1 of this thesis.",
)

#import "../preamble.typ": *

= Introduction <introduction>

Short introduction to the contents of the document 

== Purpose and contents

This document presents the current test plan for an e-commerce application which sells food products from various small producers. 
The main focus of the test plan is the evaluation and testing of the pre-existing utility library, which is being considered for reuse in the development of the application. 
Other purpose of this document is to define the general approach considering testing, the scope and applied tools in testing, how the test reporting is being done and the objectives of the test considering the project overall. 

The document also describes several of the main user scenarios of the application, describes the utility library which is considered relevant for tests and also explains the priorities used when selecting the testing targets.
In addition to the former mentioned the document also includes the description of the testing enrivonment and information about issue tracking process and overall quality criteria. 

This test plan also includes assumptions that are made about the application in the testing context.
The assumptions help guide the verification and evaluation of the functionality, reliability and overalll usability of the e-commerce system. 
