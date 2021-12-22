# Singleton

![src/class/patterns/singleton.puml](https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/class/patterns/singleton.puml)

Om het Singleton design pattern te kunnen herkennen moet er gecheckt worden op de volgende onderdelen:

- De Singleton klasse bevat een private constructor (0.5p);
- De Singleton klasse bevat een methode:
    - De methode is static; (1p);
    - De methode geeft een een instantiatie van zichzelf terug; (1p);
    - De methode geeft een klasse terug die aangemaakt wordt in de methode; (1p);
- De Singleton klasse bevat een field
    - Het field is private; (1p);
    - Het field is static; (1p);
    - Het field is zichzelf als type; (1p);

# Factory Method

![src/class/patterns/factory_method.puml](https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/class/patterns/factory_method.puml)

Om het Factory method design pattern te kunnen herkennen moet er gecheckt worden op de volgende onderdelen:

- De abstracte creator klasse gebruikt een andere klasse (1p)
- De abstracte creator is abstract (2p);
- De abstracte creator heeft een methode:
    - Deze is public; (0.5p);
    - Deze is abstract; (1p);
    - Deze geeft een product terug; (2p);
- De abstracte creator klasse heeft een child klasse:
    - Deze heeft tenminste 1 methode; (1p);
        - Deze creëert een product; (2p);
    - Deze Creëert een concrete product:
        - Die heeft een field of method; (1p)
        - Overerft een product:
            - Die methodes of fields heeft; (1p);
            - Die teruggegeven word

# Strategy

![src/class/patterns/strategy.puml](https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/class/patterns/strategy.puml)

Het strategy pattern biedt uitzend communicatie. Een subject zendt automatisch meldingen uit naar al zijn waarnemers.
Het subject weet niet hoeveel afhankelijke objecten er zijn. Het is alleen verantwoordelijk voor het uitzenden van
meldingen.

**Strategy klasse:**

1. Check of de node een interface is of een abstracte klasse; (2p);
2. Check of de node een methode bevat met een lege body (1p);
3. Check of de klasse wordt gebruikt (usedBy) minimaal 1 andere klasse (1p).

**Concrete strategy klasse:**

1. Check of de klasse de strategy klasse overerft/implementeerd;
2. Check of de klasse geen gebruik maakt (uses) van de context klasse (1p);
3. Check of de klasse geen object van een andere klasse aanmaakt (2p).

**Context klasse:**

1. Check of de klasse een private (0.5p) field/property bevat met als type de strategy klasse (1p).

# Observer

Voor observer pattern zijn er twee manieren om de Subject te implementeren: met een interface, of zonder. Omdat beide
implementaties valide zijn, maar toch een andere structuur aanhouden, wordt er op beide gecontroleerd en wordt degene
met de hoogste score teruggestuurd.

De implementatie van de observer is in beide gevallen hetzelfde dus worden hiervoor dezelfde checks gebruikt.

**Observer checks**

Observer node:

- Check of de node tenminste 1 methode heeft (0,33p)
- Check of de node door andere nodes gebruikt wordt (0,33p)
- Check of de node door andere nodes geïmplementeerd worden (0,33p)

**Met subject interface**

![src/class/patterns/observer.puml](https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/class/patterns/observer.puml)

Subject node:

- Check of de node tenminste 3 methodes heeft (0,66p)
- Check of 2 methodes heeft met een Observer node als parameter (1p)
- Check of de node door andere nodes geïmplementeerd worden (0,33p)

Concrete subject node:

- Check of de node een klasse is (0,33p)
- Check of de node een lijst heeft van Observer nodes (0,33p)

**Zonder subject interface**

![src/class/patterns/observer.puml&idx=1](https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/class/patterns/observer.puml&idx=1)

Concrete subject node:

- Check of de node tenminste 3 methodes heeft (0,33p)
- Check of 2 methodes heeft met een Observer node als parameter (1p)
- Check of de node een klasses (0,33p)
- Check of de node niks implementeert (0,33p)
- Check of de node een lijst heeft van Observer nodes (1p)

# Adapter

Het adapter pattern is op twee manieren te implementeren. Deze worden allebei getest en feedback voor de manier die het
meeste scoort, wordt dat geretourneerd.

**Object adapter**

![src/class/patterns/adapter.puml](https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/class/patterns/adapter.puml)

Adapter node:

- Check of de node tenminste 1 overerving of implementatie heeft (1p)
- Check of de node tenminste 1 adaptée heeft waarvoor geld:
    - Wordt gebruikt door de adapter (1p)
    - Staat als variabele in de adapter waarvoor geldt:
        - Dat voor elke methode in de adapter:
            - De variabele gebruikt wordt in de methode (2p)
            - De methode niet een instantie van de adaptée teruggeeft;(1p)
            - De methode wordt geïmplementeerd of overschreven (1p)

**Class adapter**
![src/class/patterns/adapter.puml&idx=1](https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/class/patterns/adapter.puml&idx=1)

Adapter node:

- Check of de node tenminste 2 overervingen of implementaties heeft (1p)
- Check of de node tenminste 1 adaptée heeft waarvoor geld:
    - Dat deze door de adapter wordt overgeërfd (2p)
    - Voor elke methode in de adapter geld:
        - Roept een functie van een parent klasse(2p)
        - De methode is niet een instantie van de adaptée return (1p)
        - De methode wordt geïmplementeerd of overschreven (1p)

# Decorator

![src/class/patterns/decorator.puml](https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/class/patterns/decorator.puml)

**Decorator node:**

1. Check of de node een abstracte klasse is (0.5pt)
2. Check of de node een component overerft of implementeert (1pt)
3. Check of de node overgeërfd wordt door een concrete decorator (1pt)
4. Check of de node een constructor heeft die public of protected is en of de node een constructor heeft die de
   component als parameter heeft (2pt)
5. Check of de node een property of field heeft die de component bevat (2pt)

**Component node:**

1. Check of de node methodes heeft (1pt)
2. Check of de node minstens 2 implementaties heeft (1pt)
   Concrete component node:
3. Check of de node een methode overerft van de component (1pt)

**Concrete decorator node:**

1. Check of de node een constructor heeft die public is (1pt)
2. Check of de node een constructor heeft die de component als parameter heeft (1pt)
3. Check of de node een constructor heeft die de component als argument heeft (1pt)
4. Check of de node een methode overerft van de component (1pt)
5. Check of de node base aanroept in de methode (1pt)

# State

![src/class/patterns/state.puml](https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/class/patterns/state.puml)

**State node:**

1. Check of de node een interface is of een abstracte klasse (2p);
2. Check of de klasse een methode bevat met als returntype void (1p) en een lege
   body(1p);
3. Check of de klasse wordt gebruikt (usedBy) minimaal 1 andere klasse (0.5p).

**Concrete state node:**

5. Check of de klasse de state klasse overerft/implementeerd;
6. Check of de klasse een methode bevat met void als returntype (1p), een nieuwe
   state aanmaakt die niet gelijk is aan zichzelf (2p).

**Context node:**

8. Check of de klasse een private field/property heeft (0.5p) met als type de state klasse
   (1p).

