![factory_method]

To recognize the Factory Method design pattern it has to meet the following requirements:

- The abstract creator class uses another class (1p)
- The abstract creator is abstract (2p)
- The abstract creator has a method that meets the following requirements:
  - The method is public (0.5p)
  - The method is abstract (1p)
  - The method returns a product (2p)
- The abstract creator class has a child class that meets the following requirements:
  - The child class has atleast one method that creates a produduct (1p)
  - The child class creates a concrete product that:
    - has a field or method (1p)
    - inherits a product that:
      - has methods or fields (1p)
      - gets returnt

[factory_method]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/class/patterns/factory_method.puml