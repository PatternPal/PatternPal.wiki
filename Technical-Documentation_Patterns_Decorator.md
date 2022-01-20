# Decorator
## Diagram
![decorator]

## Requirements
To recognize the Decorator pattern, the code has to meet the following requirements:

**Decorator node:**

* Check if the node is an abstract class
* Check if the node implements or inherits a component
* Check if the node is being inherited by a concrete decorator
* Check if the node has a public or protected constructor and if the constructor has a component as parameter
* Check if the node has a property or field that contains the component

**Component node:**

* Check if the node has methods
* Check if the node has at least two implementations
   
**Concrete component node:**
* Check if the node inherits a method from the component

**Concrete decorator node:**

* Check if the node has a public constructor
* Check if the node has a constructor that contains the component as a parameter
* Check if the node has a constructor that contains the component as an argument
* Check if the node inherits a method from the component
* Check if the node calls the base in the method

[decorator]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/class/patterns/decorator.puml 