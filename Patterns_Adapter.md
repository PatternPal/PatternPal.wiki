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