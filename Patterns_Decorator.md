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