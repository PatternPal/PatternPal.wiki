# Strategy
The Strategy pattern broadcasts communication. A subject automatically broadcasts notifications to all of its observers. The subject doesn't know how many independent objects there are. Its only responsibility is to broadcast these notifications.
## Diagram
![strategy]

## Requirements
To recognize the Strategy pattern, the code has to meet the following requirements:

**Strategy class:**

* Check if the node is an interface or an abstract class
* Check if the node contains a method with an empty body
* Check if the class is being used by at least one other class

**Concrete strategy class:**

* Check if the class inherits or implements the strategy class
* Check if the class doesn't use the context class
* Check if the class doesn't instantiate or declare any objects from another class

**Context class:**

* Check if the class has a private field or property that has a strategy class as type

[strategy]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/class/patterns/strategy.puml