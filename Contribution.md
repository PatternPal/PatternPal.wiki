# Code conventions

Voor dit project gebruiken we [sonarqube][1] om de kwaliteit van de code te verbeteren en deze hetzelfde te houden
binnen het project. Ook gebruiken we hierbij [EditorConfig][2] zodat dezelfde basic code style geforceerd wordt binnen
het project.

In het project gebruiken we verschillende programmeer principes:

- DRY: Don’t Repeat Yourself (herhaal jezelf niet), dit voorkomt meerdere stukken code die hetzelfde doel bereiken.
- SOLID, betekent dat de code in het project makkelijk te onderhouden en uit te breiden is.
- KISS: Keep It Short, Stupid (houdt het kort en simpel), wat ervoor zorgt dat de geschreven code makkelijk te begrijpen
  is en er geen onnodige complexiteit bevindt.

Verder zullen namen van klassen, methodes en documentatie in het Engels geschreven worden zodat er ook later door
internationale partijen mee gewerkt kan worden. De style van documentatie moet de standaard
van [Microsoft Documentation Comments][3] volgen. Voor inline code comments is geen conventie.

De code moet volgens de [C# Coding Conventions][4] geschreven worden.

Versies van het project maken gebruik van [Sementic Versioning][5]. Om de changelog bij te houden in de repository maken
wij gebruik van [keepachangelog][6]

De CI/CD maakt gebruikt van bepaalde [commit syntax][7] voor versie bumping, deze is niet verplicht te gebruiken maar is
handig om deze te gebruiken als we bijvoorbeeld willen zorgen dat de versie correct verhoogd wordt.

Voor branch naming gebruiken we de volgende ebnf syntax:

```ebnf
branch_name    ::= default_branch | (branch_type, "/", [github_issue, "-"], description); 
default_branch ::= "master" | "develop"; 
branch_type    ::= "feature" | "fix" | "improvement"; 
github_issue   ::= "#", postive_number;
description    ::= letter, {letter | "-"};
```

Voor version control gebruiken we Github. Voor issues en pull requesten worden de templates die in de repository staan
gebruikt.

## Testing

Voor alles dat getest kan worden met unit tests gebruiken we Nunit. Wanneer dit niet mogelijk is beschrijven we de test
case in een apart document met het gewenste resultaat. Alleen hoofdfunctionaliteiten zijn verplicht om te testen.

# Definition of Done

Voordat een onderdeel van het product wordt toegevoegd aan het eindproduct moet het aan de volgende eisen voldoen:

- Er zijn unit tests geschreven waar relevant en alle unit testen falen niet. Met uitzondering van uitleg van de falende
  test.
- De code is voorzien van commentaar. (Zie code conventies)
- De code is gecommit naar github naar de branch van deze functie
- De changelog is aangepast met de gemaakte aanpassingen
- Er is een pullrequest aangemaakt naar development, en is door 2 projectleden goedgekeurd.
- De pullrequest is gemerged naar development.
- Functioneel ontwerp wordt zo nodig bijgewerkt;
- Technisch ontwerp wordt zo nodig bijgewerkt;
- (Sonarqube)
- De geschreven code voldoet aan de opgestelde code conventies. Zie document Code Conventions;
- De code voldoet aan de acceptatiecriteria van de issue.
- Waar nodig worden er test scenario’s opgesteld en wordt de issue functioneel getest. De resultaten worden in het
  testrapport geregistreerd.
- Een issue op ready-to-review wordt gereviewd door iemand anders dan diegene die assigned is aan de issue. De feedback
  is verwerkt.

[1]: https://www.sonarqube.org/

[2]: https://editorconfig.org/

[3]: https://docs.microsoft.com/en-us/dotnet/csharp/language-reference/language-specification/documentation-comments

[4]: https://docs.microsoft.com/en-us/dotnet/csharp/fundamentals/coding-style/coding-conventions

[5]: https://semver.org/spec/v2.0.0.html

[6]: https://keepachangelog.com/en/1.0.0/

[7]: https://github.com/conventional-changelog/conventional-changelog/tree/master/packages/conventional-changelog-angular
