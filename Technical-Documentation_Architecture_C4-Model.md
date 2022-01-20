# C4 Model
To show the architecture of this project, we're using the C4 model. 

## System Context Diagram
This shows the context of our project. This means its users and systems it interacts with.

![systemcontext]

[systemcontext]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/systemcontext.puml

## Container Diagram
Here we zoom closer into the application. This shows the "containers" of the project, which are separately runnable units that execute code or store data.

![container]

[container]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/container.puml

## Component Diagram
Here we zoom into the containers, it shows the individual components of the containers. We will look at the logging container seperately from the rest, as they don't share any containers.

![extensioncomponent]

[extensioncomponent]:https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/extensioncomponent.puml


![loggingcomponent]

[loggingcomponent]:https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/loggingcomponent.puml
## Code