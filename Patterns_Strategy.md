![strategy]

The Strategy pattern broadcasts communication. A subject automatically broadcasts notifications to all of it's observers. The subject doens't know how many indepent objects there are. It's only responsibility is to broadcast these notifications.

**Strategy klasse:**

1. Check if the node is an interface or an abstract class (2p)
2. Check if the node contains a method with an empty body (1p)
3. Check if the class is being used by atleast one other class (1p)

**Concrete strategy klasse:**

1. Check if the class inherits or implements the strategy class
2. Check if the class doesn't use the context class (1p)
3. Check if the class doens't instantiate or declare any objects from another class (2p)

**Context klasse:**

1. Check if the class has a privaty field or property (0.5p) that has a strategy class as type (1p)

[strategy]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/class/patterns/strategy.puml