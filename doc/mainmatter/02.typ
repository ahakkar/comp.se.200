/** 02.typ
 *
 * This is an example chapter in a multi-file Typst project.
 *
***/

#pdf.attach(
  "02.typ",
  relationship: "source",
  mime-type: "text/vnd.typst",
  description: "The Typst source code for the writing instructions chapter 2 of this thesis.",
)

#import "../preamble.typ": *

= Context of testing <context>

== End-to-End Scenarios <scenarios>

The following four scenarios represent common user interactions with the e-commerce store. They are not presented in any particular order
of importance. Together, they cover several of the store's core functionalities and provide a basis for identifying some of the functionality
that needs to be tested. It is also worth noting that the scenarios described here are primarily so called "happy-path" -scenarios, where the expected 
outcome is attained. The last scenario contains an unsuccessful action for a customer, however the overall scenario still represents an expected system behavior.

=== Scenario 1

Customer searches for and purchases a product: 
Customer searches for a food product -> 
filters the results -> 
selects a product from the results- > 
adds it into the shopping cart ->  
checks that the cart and total price are correct -> 
proceeds to the checkout -> 
completed the payment through the third-party payment service.

#figure(
  image("../images/scenario_1_sequence.png", width: 71%),
  caption: [Sequence diagram: Search, add to cart, checkout with payment]
)

This is an important scenario as it covers very basic functionalities such as search, filtering, product data, usage of shopping cart, price calculation and checkout.

=== Scenario 2

Customer modifies the shopping cart before checkout: A customer searches for several products -> adds multiple products to the cart -> user changes and/or removes an item -> adds another item -> user verifies that the cart content and the total price are up to date and correct -> user proceeds to checkout.

This case is more about the shopping cart functionality and adds coverage for adding/removing products and seeing how it affects the recalculation of totals (price/quantity). This also has a potential boundary being an empty cart.

Due to the large size of the diagram, it can be found separately at @cart-edits-and-totals.

=== Scenario 3

Producer adds a new product: Producer of a product logs into the producer view -> enters a product information with mandatory fields -> submits the product -> e-commerce store validates the mandatory fields and the input format -> product is added -> the new product can be found and purchased in the e-commerce store.

This scenario is being useful as it is doing the product validation and validating mandatory input fields and possible type checking for price etc. Obviously it also covers the case of a producer adding a new product into the store.

#figure(
  image("../images/scenario_3_sequence.png", width: 78%),
  caption: [Sequence diagram: Producer adds a product]
)

=== Scenario 4

Customer attempts to add a product that was already reserved by another customer(low quantity): A customer searches for a product which is still available -> before the customer adds the product to the shopping cart, another user adds the same product causing the product to become unavailable for the first customer -> first customer attempts to add the product to their cart -> the system checks the current availability and prevents the product from being added. The customer is informed that the product is no longer available.

This scenario contains the functionality for tracking product availability and making sure that a product cannot be added to the shopping cart if it is no longer available. Search and adding to the cart both need to validate the availability as the situation might have changed after the product was initially displayed to the user. In addition, the scenario checks the system behavior when two different users are attempting to obtain the same limited product at the approximate same time.

#figure(
  image("../images/scenario_4_sequence.png", width: 115%),
  caption: [Sequence diagram: Stock conflict between two users]
)

#pagebreak()

== Testing scope <testing-scope>

The libary functions are prioritized based on:
+ Criticality: Based on E2E scenarios above, how business critical the function could be
+ Breadth: How many times it is likely the function is going to be used
+ Complexity: Cyclomatic complexity calculated with python's `lizard` package
+ Edge: Code's type coercion, mutation, NaN/null/undefined handling, floating point, locale, timezone dependence etc.

Each category is rated from 0 to 5 manually by inspecting code, except code complexity.
The full table can be found at @lib-prio-matrix.
Ten (10) highest scoring functions were selected for further testing.
To avoid focusing testing just on a few categories of functions, we picked top two scoring functions from each distinct category. 

We recommend the following functions to be chosen for further testing: 
- `filter, toNumber, isEmpty, reduce, toString`
- `get, toInteger, slice, difference, memoize`

_Any other testing scope or responsibility related information_

== Testing related assumptions <testing-assumptions>

There are assumptions that are made considering the testing and they are following:
- Network connectivity is available during the usage. Currently network outage is outside of the testing scope
- Third-party services such as the payment services are available and functioning normally
- A viable test data exists and can be modified freely during testing. Test data should be sufficiently similar to an actual production data
- Tests have necessary access to different user profiles (user/producer)
- The utility library source code is available for the unit tests
- The e-commerce store provides needed documentation for the testers. The expected behavior of the system should be determinable with the documents
