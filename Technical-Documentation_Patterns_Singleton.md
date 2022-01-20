# Singleton
## Diagram
![singleton]

## Requirements
To recognize the Singleton pattern, the code has to meet the following requirements:

- The Singleton class has a private constructor
- The Singleton class has a method that meets the following requirements:
  - The method is static
  - The method returns an instance of itself
  - The method returns a class that's being declared in the same method
- The Singleton class contains a field that meets the following requirements:
  - The field is private
  - The field is static
  - The type of the field is itself

[singleton]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/class/patterns/singleton.puml