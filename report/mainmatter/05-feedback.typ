/** 05.typ
 *
 * This is an example chapter in a multi-file typst project.
 *
***/

#pdf.attach(
  "05-feedback.typ",
  relationship: "source",
  mime-type: "text/vnd.typst",
  description: "The Typst source code for the example conclusions chapter 4 of this thesis.",
)

#import "../preamble.typ": *

= Assignment feedback & Learning reflection

== Antti

*How much work I think the assignment was:*

#pad(left: 2em)[
  For me personally it was quite a lot of work. While I'm used to doing documents with Typst and the university's template --- everything there is thought out well before, and it keeps text and layout nicely separated -- the JavaScript part and covering all the subjects of the task was quite a lot of work.
  I don't mean it's bad that there's lots of work.
  It's just that especially in end of 2nd and 4th periods there's usually a lot of other courses and coursework going on, summer job hunting begins at the same time with IT-hekuma etc.

  Since JavaScript is not my specialty, it took a while to get going with the project.
  I don't think I wrote as much tests as I wanted or probably should have. 
  Work itself was not too hard, it was simply time-consuming.
  Using Bun was one method to reduce the time requirements, and I was glad we used it.
  Node-based setups usually need a lot of other packages and a lot of setup and they end up being a bit fiddly sometimes.
  They also require Dependabot monitoring for the packages, supply chain attack considerations and many other things which the complex npm ecosystem adds.
]

*What improvement ideas for the project I found and what I liked about it:*

#pad(left: 2em)[
  Maybe there was a bit too much guidance overall in the course.
  At advanced level I'd assume students are able themselves to figure out things a bit more.
  On the other hand, it keeps the structure of the different reports similar, so they are easier for the teachers and assistants to review.
  The Software Engineering Project Course I and II teach about the test reports and test plans already.
  The Software Testing course project work contents felt a bit repetitve considering that.

  Perhaps the focus could be a bit more on implementing different types of tests, and doing less written tasks.
  It felt like most of the time went to the report and filling all the requirements, and less time was available on actually learning about the testing.
  Overall I liked the chance to do write some actual tests and see how the work progresses, and producing nice-looking reports is always enjoyable.
]

*Reflection on my learning during the assignment and the course:*

#pad(left: 2em)[
  A lot of the theory during the course was new for me.
  In fact there was so much theory that I'm not sure I've learned it all properly yet!
  Perhaps for many subjects I know that they exist, but don't know how to apply them, or don't remember the exact details.
  I tried my best to learn the essential parts of the course - test design techniques, coverace and adequacy, test automation, different types of testing, risk analysis and so on.
  The assignment reinforced my existing idea about testing --- it is something which is usually skipped in hobby projects, since doing it properly takes quite a lot of time and effort 🙂
]

== Mikko

*How much work I think the assignment was:*

#pad(left: 2em)[
  There was quite a lot of work involved, especially considering that the assignment required not only implementation but also well-prepared documentation with a clear purpose. The actual workload naturally depended on how much time and effort each group member was willing to invest, but with the goal of producing the best possible outcome, the combination of the first and second parts felt somewhat heavy.
]

*What improvement ideas for the project I found and what I liked about it:*

#pad(left: 2em)[
  What I liked most was the opportunity to examine the given functions, understand how they worked, and then design a meaningful set of unit tests for them. This kind of hands-on approach works very well for me, as I learn best by actively exploring and testing the code myself. I do not have any specific suggestions for improving the project, as I felt that the assignment served its purpose well. After the first batch of unit tests, it was nice to see from the line-coverage reporting that what I had missed and what I had not thought about, I think it was a good lesson.
]

*Reflection on my learning during the assignment and the course:*

#pad(left: 2em)[
  Many of the practical aspects of the assignment were already familiar to me, and they were things I had worked with before. However, the theoretical side of many topics was new and, in some cases, still is. At times, it felt a bit unusual to apply formal theory to situations where common sense and experience have often been sufficient in real-world work environments.

  The most interesting part of the assignment was designing and thinking about unit tests and how to create meaningful test cases. I also enjoyed working on the documentation with Typst, as it gave me an opportunity to learn and use a tool that was new to me. I think that overall the course/project helped me connect some of my previous practical experience with the underlying theory about software testing.
]
