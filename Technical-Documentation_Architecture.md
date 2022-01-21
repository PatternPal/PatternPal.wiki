# Project overview

The system has been divided into multiple projects to split up responsibilities and to prevent potentional duplicate
code. These projects are divided into front-end and back-end. These projects are further divided into other projects.
The diagram below contains an explanation about how these projects are interconnected.

![system]


[system]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/system.puml

# C4 Model

To illustrate the architecture of the project, we will use the C4 model.

## Level 1: System Context Diagram

This shows the context of our project. In other words, it shows its users and the systems it interacts with.

![systemcontext]

[systemcontext]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/systemcontext.puml

PatternPal has been made specifically for students, which is why the person in the diagram is called "Student". It can
also be used by other people, but students are the target audience. A student that uses our extension, uses Visual
Studio for coding and our extension specifically for implementing design patterns and checking whether there are design
patterns in their code.

## Level 2: Container Diagram

In the diagram below, we zoom closer into the application. Here, the "containers" of the project are shown. Containers
are separately runnable units that execute code or store data.

![container]

[container]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/container.puml

A user can check for design patterns in two ways. They either use the extension itself or they use the console
application. The extension sends API requests containing logs (if this setting is turned on) to the Logging API. The
Logging API then adds it to the database.

## Level 3: Component Diagram

In the diagrams below, we zoom into the containers. The diagram shows the individual components of the containers. We
will look at the logging container separately as they don't share any containers. The console application and the
extension do share a container, the Recognizer Module.

### Extension and ConsoleApp

![extensioncomponent]

[extensioncomponent]:https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/extensioncomponent.puml

The Clientside Logging Controller only sends requests to the Logging API if this setting has been turned on.

### Logging API

![loggingcomponent]

[loggingcomponent]:https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/PatternPal/PatternPal/src/loggingcomponent.puml

The Repository Module is made using the Repository Pattern and the Unit Of Work Pattern, this ensures that the same
version of the database is being used. We also use Entity Framework to easily read to, write to and update the database.
More information about these patterns can be
found [here](https://docs.microsoft.com/en-us/aspnet/mvc/overview/older-versions/getting-started-with-ef-5-using-mvc-4/implementing-the-repository-and-unit-of-work-patterns-in-an-asp-net-mvc-application)
.

## Level 4: Code

Information about the code can be found in different parts of the documentation.

All information about the patterns can be
found [here](https://github.com/PatternPal/PatternPal/wiki/Technical-Documentation_Patterns).

Information about the Logging API can be
found [here](https://github.com/PatternPal/PatternPal/wiki/Technical-Documentation_Logging).

Information about SyntaxGraph can be
found [here](https://github.com/PatternPal/PatternPal/wiki/Technical-Documentation_SyntaxGraph).

Information about implementing step by step instructions can be
found [here](https://github.com/PatternPal/PatternPal/wiki/Instructions_Step-by-Step).