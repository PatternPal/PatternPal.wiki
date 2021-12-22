# Preface

Binnen het semester Quality of Software Development van de opleiding HBO-ICT wordt de module Design Patterns aangeboden.
Tijdens deze module leren studenten over verschillende design patterns en hoe deze toegepast kunnen worden.

Om de toepassing van design patterns gemakkelijker te maken is IDesign ontwikkeld. Met behulp van IDesign krijgen
studenten feedback op hun uitgewerkte design pattern en kunnen zij zich zo verbeteren.

In dit document zijn de technische specificaties en ontwerpkeuzes beschreven waar IDesign aan moet voldoen. Verder is er
in dit document beschreven hoe en waarom IDesign op deze manier ontwikkeld is.

Dit document is opgedeeld in de volgende hoofdstukken:

- Technische keuzes;
- Systeemarchitectuur;
- Flow.

<div style="page-break-after: always"></div>

# Technical choices

## Code conventies

De code wordt geschreven in C#. Interfaces worden gedocumenteerd met behulp van summaries. Voor overige conventies zal
de standaard van Microsoft worden aangehouden.

## Tools

### NDesk Options

Voor het uitlezen en specificeren van argumenten voor de commandline-interface wordt er gebruikgemaakt van NDesk
Options. Voor de commandline-interface is het nodig om design patterns te selecteren. Dit wordt gedaan door argumenten
mee te geven aan de executable. NDesk simplificeert het aanmaken en uitlezen van deze argumenten.

### Roslyn

Om C-sharp code te analyseren wordt er gebruikgemaakt van Roslyn (.NET Compiler Platform). Dit open source platform
bevat compilers en code analyse API's voor C# en 5 Visual Basic .NET-talen van Microsoft.

<div style="page-break-after: always"></div>

# Domain

Het domein van het problemen dat wij oplossen is eigenlijk alleen geschreven C# code. Om een beeld te krijgen van het
domein voor de oplossing is dit hieronder in een domeinmodel weergegeven.

![src/domain.puml](https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/domain.puml)

Belangrijke objecten in het domein zijn de class/interface en het design pattern.Verschillende onderdelen worden later
in het ontwerp toegelicht.

<div style="page-break-after: always"></div>

# System architecture

Het systeem is opgedeeld in meerdere projecten om zo verantwoordelijkheden op te splitsen en om potentiële dubbele code
te voorkomen. De projecten zijn opgedeeld in front-end en back-end. Deze zijn vervolgens weer verder opgedeeld in
projecten, dit is samen met de afhankelijkheden tussen projecten weergegeven in het diagram hieronder.

**Front-end**

- IDesign.ConsoleApp
- IDesign.Extension
- IDesign.CommonRescources

**Back-end**

- IDesign.Core
- IDesign.Recognizers

![src/system.puml](https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/system.puml)