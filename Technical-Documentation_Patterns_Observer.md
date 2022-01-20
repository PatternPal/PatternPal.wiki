# Observer
There are two ways to implement the observer pattern: with an interface or without. Because both implementations are valid we check for both implementations and use the implementation that scores the highest.

The implementation of the observer is in both cases the same, therefore we use the same checks.

## Observer checks

**Observer node:**

- Check if the node has at least one method
- Check if the node is being used by other nodes
- Check if the node is being implemented by other nodes

### With subject interface

![observer_with_interface]

**Subject node:**

- Check if the node has at least three methods
- Check if two methods contain an Observer node as parameter
- Check if the node is getting implemented by other nodes

**Concrete subject node:**

- Check if the node is a class
- Check if the node has a list of Observer nodes

### Without subject interface

![observer_without_interface]

**Concrete subject node:**

- Check if the node has at least three methods
- Check if two methods contain an Observer node as parameter
- Check if the node is a class
- Check if the node implements nothing
- Check if the node has a list of Observer nodes

[observer_with_interface]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/class/patterns/observer.puml
[observer_without_interface]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/class/patterns/observer.puml&idx=1