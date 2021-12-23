# Preface

Binnen het semester Quality of Software Development van de opleiding HBO-ICT wordt de module Design Patterns aangeboden.
Tijdens deze module leren studenten over verschillende design patterns en hoe deze toegepast kunnen worden.

Om de toepassing van design patterns gemakkelijker te maken is IDesign ontwikkeld. Met behulp van IDesign krijgen
studenten feedback op hun uitgewerkte design pattern en kunnen zij zich zo verbeteren.

In dit document zijn de technische specificaties en ontwerpkeuzes beschreven waar IDesign aan moet voldoen. Verder is er
in dit document beschreven hoe en waarom IDesign op deze manier ontwikkeld is.

Dit document is opgedeeld in de volgende hoofdstukken:

- [Logging](./Technical-Documentation_Logging)
- [Tools](./Technical-Documentation_Tools)
- [Architecture](./Technical-Documentation_Architecture)
- Flow

# Domain

Het domein van het problemen dat wij oplossen is eigenlijk alleen geschreven C# code. Om een beeld te krijgen van het
domein voor de oplossing is dit hieronder in een domeinmodel weergegeven.

![domain]

Belangrijke objecten in het domein zijn de class/interface en het design pattern.Verschillende onderdelen worden later
in het ontwerp toegelicht.

[domain]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/domain.puml