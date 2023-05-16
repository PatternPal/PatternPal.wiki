**⚠️ As of 03/2023: outdated.**

For the design recognizers we have a specific syntax tree/graph that we use. We generate this structure
by first using Roslyn [(see Tools)](./Technical-Documentation_Tools) for generating an
[AST](https://en.wikipedia.org/wiki/Abstract_syntax_tree).

# Syntax Nodes

With the AST we can generate our nodes. This is important because the nodes in the AST are very small and don't include
much information about, for example, a class.

![syntax_nodes]

_NOTE: this diagram has been simplified from the actual code, in the code we have a lot of interfaces for small stuff
such as modifiers_

In this diagram you can see we have three types of nodes.

* IRoot
* IEntity
* IMember

These will be used in the rest of this chapter to specify all of its members.

# Syntax Tree

With these nodes we then generate a tree with the following structure:

![syntax_tree]

Most notable in this structure is the self references of the IEntity and IRoot.
Those exist because a class could contain another class, and a namespace can contain other namespaces.

# Syntax Graph

The last step is generating a graph from all entities.
For this we look at a couple of types of relations.

 * Implements: An entity implements (or extends for interfaces) an interface.
 * Extends:    A class extends another class.
 * Uses:       When there is a reference to another class in a method or other code.
 * Creates:    When there is constructor called of another class

![syntax_graph]

[syntax_nodes]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/class/syntax_nodes.puml
[syntax_tree]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/class/syntax_tree.puml
[syntax_graph]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/class/syntax_graph.puml