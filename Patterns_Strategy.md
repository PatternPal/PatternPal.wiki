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