# State
## Diagram
![state]

## Requirements
To recognize the State pattern, the code has to meet the following requirements:

**State node:**

* Check if the node is an abstract class or has an interface
* Check if the class contains a method that:
   - returns type void
   - has an empty body
* Check if the class is used by at least one other class

**Concrete state node:**

* Check if the class inherits or implements the state class
* Check if the class contains a method that:
   - returns type void
   - makes a new state that's different than itself

**Context node:**

* Check if the class has a private field or property that has a state class as its type

[state]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/class/patterns/state.puml