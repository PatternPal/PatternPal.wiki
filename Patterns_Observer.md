Voor observer pattern zijn er twee manieren om de Subject te implementeren: met een interface, of zonder. Omdat beide
implementaties valide zijn, maar toch een andere structuur aanhouden, wordt er op beide gecontroleerd en wordt degene
met de hoogste score teruggestuurd.

De implementatie van de observer is in beide gevallen hetzelfde dus worden hiervoor dezelfde checks gebruikt.

#Observer checks

Observer node:

- Check of de node tenminste 1 methode heeft (0,33p)
- Check of de node door andere nodes gebruikt wordt (0,33p)
- Check of de node door andere nodes geïmplementeerd worden (0,33p)

## Met subject interface

![observer_with_interface]

Subject node:

- Check of de node tenminste 3 methodes heeft (0,66p)
- Check of 2 methodes heeft met een Observer node als parameter (1p)
- Check of de node door andere nodes geïmplementeerd worden (0,33p)

Concrete subject node:

- Check of de node een klasse is (0,33p)
- Check of de node een lijst heeft van Observer nodes (0,33p)

## Zonder subject interface

![observer_without_interface]

Concrete subject node:

- Check of de node tenminste 3 methodes heeft (0,33p)
- Check of 2 methodes heeft met een Observer node als parameter (1p)
- Check of de node een klasses (0,33p)
- Check of de node niks implementeert (0,33p)
- Check of de node een lijst heeft van Observer nodes (1p)

[observer_with_interface]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/class/patterns/observer.puml
[observer_without_interface]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/class/patterns/observer.puml&idx=1