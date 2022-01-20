# Factory Method
## Diagram
![factory_method]

## Requirements
To recognize the Factory Method pattern, the code has to meet the following requirements:

- The abstract creator class uses another class
- The abstract creator is abstract
- The abstract creator has a method that meets the following requirements:
  - The method is public
  - The method is abstract
  - The method returns a product
- The abstract creator class has a child class that meets the following requirements:
  - The child class has at least one method that creates a product
  - The child class creates a concrete product that:
    - has a field or method
    - inherits a product that:
      - has methods or fields
      - gets returned

[factory_method]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/class/patterns/factory_method.puml