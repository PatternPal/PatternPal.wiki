![state]

**State node:**

1. Check if the node is an abstract class or has an interface (2p)
2. Check if the class contains a method that:
   - returns type void (1p)
   - has an empty body (1p)
3. Check if the class is used by atleast one other class (0.5p)

**Concrete state node:**

1. Check if the class inherits or implements the state class
2. Check if the class contains a method that:
   - returns type void (1p)
   - makes a new state that's different than itself (2p)

**Context node:**

3. Check if the class has a private field or property (0.5p) that has a state class as it's type (1p)

[state]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/class/patterns/state.puml