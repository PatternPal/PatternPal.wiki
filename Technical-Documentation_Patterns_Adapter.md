# Adapter
The adapter pattern can be implemented in two ways. They both get tested and feedback will be given for the method that scores the most points.

## Object adapter
### Diagram
![object_adapter]

### Requirements
To recognize the Object adapter, the code has to meet the following requirements:

**Adapter node:**
- Check if the node has at least one inheritance or implementation
- Check if the node has at least one adaptee that meets the following requirements:
    - Is being used by the adapter
    - Is being used as a variable by the adapter and meets the following requirements:
        - That for every method in the adapter:
            - The variable is being used in the method
            - The method doesn't return an instance of the adaptee
            - The method isn't implemented or overwritten

## Class adapter
### Diagram
![class_adapter]

### Requirements
To recognize the Class adapter, the code has to meet the following requirements:

**Adapter node:**

- Check if the node has at least two inheritances or implementations
- Check if the node has at least one adaptee that meets the following the requirements:
    - That it isn't being inherited by the adapter
    - That for every method in the adapter the following requirements apply:
        - Calls a function from the parent class
        - The method isn't an instance of what the adaptée returns
        - The method is implemented or overwritten

[object_adapter]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/class/patterns/adapter.puml

[class_adapter]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/class/patterns/adapter.puml&idx=1