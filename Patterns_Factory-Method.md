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