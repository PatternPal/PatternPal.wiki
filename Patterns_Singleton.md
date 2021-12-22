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