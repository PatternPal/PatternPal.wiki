For the design recognizers we have a specific syntax tree/graph that we use to be analysed. We generate this structure
by first using Rosalyn [(see Tools)](./Technical-Documentation_Tools) for generating an
[AST](https://en.wikipedia.org/wiki/Abstract_syntax_tree).

# Syntax Nodes

With the AST we can generate our nodes. This is important because the nodes in the AST are very small and don't include
much information about for example a class.

![syntax_nodes]

_NOTE: this diagram has been simplified from the actual code, in the code we have a lot of interface for small stuff
such as modifiers_

In this diagram you can see we have three types of nodes.

* IRoot
* IEntity
* IMember

These will be used in the rest this chapter to specify all of its members.

# Syntax Tree

With these nodes we then generate a tree with the following structure:

![syntax_tree]

[syntax_nodes]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/class/syntax_nodes.puml
[syntax_tree]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/class/syntax_tree.puml