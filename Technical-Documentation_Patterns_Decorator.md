# Decorator
## Diagram
![decorator]

## Requirements
To recognize the Decorator pattern, the code has to meet the following requirements:

**Decorator node:**

1. Check if the node is an abstract class
2. Check if the node implements or inherits a component
3. Check if the node is being inherited by a concrete decorator
3. Check if the node has a public or protected constructor and if the constructor has a component as parameter
4. Check if the node has a property or field that contains the component

**Component node:**

1. Check if the node has methods
2. Check if the node has at least two implementations
   Concrete component node:
3. Check if the node inherits a method from the component


**Concrete decorator node:**

1. Check if the node has a public constructor
2. Check if the node has a constructor that contains the component as a parameter
3. Check if the node has a constructor that contains the component as an argument
4. Check if the node inherits a method from the component
5. Check if the node calls the base in the method

[decorator]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/class/patterns/decorator.puml 