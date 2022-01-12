The adapter pattern can be implemented in two ways. They both get tested and feedback will be given for the method that scores the most points.

# Object adapter

![object_adapter]

Adapter node:
- Check if the node has atleast one interitance or implementation (1p)
- Check if the node has atleast one adaptée that meets the following requirements:
    - Is being used by the adapter (1p)
    - Is being used as a variable by the adapter and meets the following requirements:
        - That for every method in the adapter:
            - The variable is being used in the method (2p)
            - The method doesn't return an instance of the adaptée (1p)
            - The method isn't implemented or overwritten (1p)

# Class adapter

![class_adapter]

Adapter node:

- Check if the node has atleast two inheritances or implementations (1p)
- Check if the node has atleast one adaptée that meets the following the requirements:
    - That it isn't being inherited by the adapter (2p)
    - That for every method in the adapter the following requirements apply:
        - Calls a function from the parent class (2p)
        - The method isn't an instance of what the adaptée returns (1p)
        - The method is implemented or overwritten (1p)

[object_adapter]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/class/patterns/adapter.puml

[class_adapter]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/class/patterns/adapter.puml&idx=1