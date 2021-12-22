![src/class/patterns/state.puml](https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/class/patterns/state.puml)

**State node:**

1. Check of de node een interface is of een abstracte klasse (2p);
2. Check of de klasse een methode bevat met als returntype void (1p) en een lege body(1p);
3. Check of de klasse wordt gebruikt (usedBy) minimaal 1 andere klasse (0.5p).

**Concrete state node:**

1. Check of de klasse de state klasse overerft/implementeerd;
2. Check of de klasse een methode bevat met void als returntype (1p), een nieuwe state aanmaakt die niet gelijk is aan
   zichzelf (2p).

**Context node:**

3. Check of de klasse een private field/property heeft (0.5p) met als type de state klasse(1p).
