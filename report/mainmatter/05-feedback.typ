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

- How much work was the assignment? Was something especially hard or too easy?

#pad(left: 2em)[
  A
]

- Did you discover any ideas for improvement? What was good?

#pad(left: 2em)[
  B
]

- Did you learn something new, or was everything already familiar? Reflect on your learning during the assignment and the course. 

#pad(left: 2em)[
  C
]

== Mikko

*How much work I think the assignment was:*

#pad(left: 2em)[
  There was quite a lot of work involved, especially considering that the assignment required not only implementation but also well-prepared documentation with a clear purpose. The actual workload naturally depended on how much time and effort each group member was willing to invest, but with the goal of producing the best possible outcome, the combination of the first and second parts felt somewhat heavy.
]

*What new ideas I found and what I liked about the project:*

#pad(left: 2em)[
  What I liked most was the opportunity to examine the given functions, understand how they worked, and then design a meaningful set of unit tests for them. This kind of hands-on approach works very well for me, as I learn best by actively exploring and testing the code myself. I do not have any specific suggestions for improving the project, as I felt that the assignment served its purpose well. After the first batch of unit tests, it was nice to see from the line-coverage reporting that what I had missed and what I had not thought about, I think it was a good lesson.
]

*Reflection on my learning during the assignment and the course:*

#pad(left: 2em)[
  Many of the practical aspects of the assignment were already familiar to me, and they were things I had worked with before. However, the theoretical side of many topics was new and, in some cases, still is. At times, it felt a bit unusual to apply formal theory to situations where common sense and experience have often been sufficient in real-world work environments.

  The most interesting part of the assignment was designing and thinking about unit tests and how to create meaningful test cases. I also enjoyed working on the documentation with Typst, as it gave me an opportunity to learn and use a tool that was new to me. I think that overall the course/project helped me connect some of my previous practical experience with the underlying theory about software testing.
]
