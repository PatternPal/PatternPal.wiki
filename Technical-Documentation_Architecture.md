The system has been divided into multiple projects to split up responsibilities and to prevent potentional duplicate code. These projects are divided into front-end and back-end. These projects are further divided into other projects. The diagram below contains an explanation about how these projects are interconnected. 

![system]


[system]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/system.puml

# C4 Model
To show the architecture of this project, we're using the C4 model. 

## System Context Diagram
This shows the context of our project. This means its users and the systems it interacts with.

![systemcontext]

[systemcontext]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/systemcontext.puml

PatternPal has been made specifically for students, which is why the person in the diagram is called "Student". It can also be used by other people, but students are the target audience.
A student that uses our extension, uses Visual Studio for coding and our extension specifically for implementing design patterns and checking whether there are design patterns in their code.

## Container Diagram
Here we zoom closer into the application. This shows the "containers" of the project, which are separately runnable units that execute code or store data.

![container]

[container]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/container.puml

A user can check for design patterns in two ways. They either use the extension itself or they use the console application.
The extension sends API requests containing logs (if this setting is turned on) to the Logging API. Then the Logging API adds it to the database.

## Component Diagram
Here we zoom into the containers, it shows the individual components of the containers. We will look at the logging container seperately from the rest, as they don't share any containers.
The console application and the extension do share one, the Recognizer Module.

![extensioncomponent]

[extensioncomponent]:https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/extensioncomponent.puml

The Clientside Logging Controller only sends requests to the Logging API if this setting has been turned on.

![loggingcomponent]

[loggingcomponent]:https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/loggingcomponent.puml

The Repository Module is made using the Repository Pattern and the Unit Of Work Pattern, this makes it so you're always using the same version of the database. We also use Entity Framework to easily read to, write to and update the database.

## Code
Information about the code can be found in different parts of the documentation. 

All information about the patterns can be found [here](https://github.com/PatternPal/PatternPal/wiki/Technical-Documentation_Patterns).

Information about the loggingAPI can be found [here](https://github.com/PatternPal/PatternPal/wiki/Technical-Documentation_Logging).

Information about SyntaxGraph can be found [here](https://github.com/PatternPal/PatternPal/wiki/Technical-Documentation_SyntaxGraph).

Information about implementing step by step instructions can be found [here](https://github.com/PatternPal/PatternPal/wiki/Instructions_Step-by-Step).
