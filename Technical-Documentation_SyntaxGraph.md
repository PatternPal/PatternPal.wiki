For the design recognizers we have a specific syntax tree/graph that we use to be analysed. We generate this structure
by first using Rosalyn [(see Tools)](./Technical-Documentation_Tools) for generating an
[AST](https://en.wikipedia.org/wiki/Abstract_syntax_tree).

# Syntax Nodes

With the AST we can generate our nodes. This is important because the nodes in the AST are very small and don't include
much information about for example a class.

![syntax_nodes]




[syntax_nodes]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/class/syntax_nodes.puml