# Bridge
## Diagram
![bridge]

## Requirements
To recognize the Bridge pattern, the code has to meet the following requirements:

**Abstraction:**
* The Abstraction should be an abstract class or an interface
* The Abstraction should be implemented of inherited by at least one other node.
* The Abstraction should use at least one other node

If the Abstraction is an (abstract) class:

* The abstraction should use the Implementer
* The abstraction should have a reference to the Implementer (field or property)
* The abstraction methods use the Implementer methods

If Abstraction is an interface:

* The refined abstractions should use the Implementer
* The refined abstractions should have a reference to the Implementer (field or property)
* The refined abstractions methods use the Implementer methods

**Implementer:**
* The Implementer should be an interface or an abstract class
* The Implementer should be inherited or implemented by other classes
* The Implementer should be used by at least one other node

[bridge]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/class/patterns/bridge.puml