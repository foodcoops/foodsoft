---
title: Voorraad
description: "De voorraad en de inventaris van de foodcoop beheren (menu: \"Producten\" > \"Voorraad\")"
---

# Hoe de voorraad werkt

De voorraad is bedoeld om artikelen te beheren die de foodcoop van tevoren inkoopt en in de opslagruimte bewaart. Net als bij bestellingen bij leveranciers kun je aparte voorraadbestellingen aanmaken, waarin de huishoudens van de foodcoop artikelen uit de voorraad kunnen bestellen. Foodsoft houdt bij hoeveel er van deze artikelen op voorraad is en verlaagt dat aantal als ze besteld worden. Is een artikel op, dan kan het niet meer besteld worden. Je kunt voorraadartikelen zonder Foodsoft rechtstreeks bij de producent bestellen, of als onderdeel van een normale Foodsoft-bestelling, naast de bestellingen van de leden (aanvulbestelling).

> Haal deze twee soorten bestellingen niet door elkaar:
> (1) **Aanvulbestelling**: vult de voorraad aan met artikelen van de leverancier
> (2) **Voorraadbestelling**: laat leden artikelen uit de voorraad bestellen en meenemen
{.is-info}

De voorraad heeft een eigen artikellijst. Je kunt daar artikelen van leveranciers aan toevoegen, of voorraadartikelen aanmaken die losstaan van de artikelen van de leveranciers.

Ook voor voorraadartikelen is er in Foodsoft altijd een leverancier nodig. Een leverancier kan echter zowel voorraadartikelen als artikelen voor rechtstreekse bestellingen van de leden hebben. Zo kunnen bijvoorbeeld extra artikelen die nodig zijn om in een bestelling volle colli te krijgen, aan de voorraad toegevoegd worden:

> Voorbeeld: 6 stuks per collo, 10 stuks besteld door leden, dus er moeten 2 x 6 = 12 bij de leverancier besteld worden. Daarvan gaan er 10 rechtstreeks naar de leden en 2 naar de voorraad.

Met de functie "Levering" kun je
- nieuwe voorraadartikelen aanmaken of uit de artikellijst van de leverancier kopiëren (alleen eenmalig nodig, of als er iets verandert), en
- voorraadartikelen in Foodsoft aan de voorraad toevoegen door in te voeren hoeveel stuks van welk artikel erbij komen.

Met voorraadbestellingen kunnen leden voorraadartikelen meenemen. De hoeveelheid op voorraad wordt dan verlaagd: zolang de voorraadbestelling niet afgerekend is, alleen de "beschikbare hoeveelheid"; na het afrekenen ook de werkelijke hoeveelheid op voorraad.

> Het is belangrijk dat leden alleen artikelen uit de voorraad van de foodcoop meenemen die ze van tevoren besteld hebben. Anders kan het zijn dat er voor andere leden, die artikelen al besteld hebben maar pas later willen ophalen, niets meer over is.
{.is-warning}

## Werkwijze

Bij voorraadartikelen ga je als volgt te werk:

1. Voeg de leverancier toe als die nog niet bestaat (eenmalig), zie [Leveranciers](/nl/documentation/admin/suppliers)
2. Maak de artikelen aan (eenmalig, of als ze nieuw zijn), zie [Leveranciers](/nl/documentation/admin/suppliers)
3. Maak voorraadleveringen aan voor leveranciers om artikelen aan de voorraad toe te voegen. Normaal gesproken doe je dat als er leveringen van leveranciers in de opslagruimte aangekomen zijn, of in het begin, als je de voorraad in Foodsoft inricht en er al artikelen in de opslagruimte staan.
   1. Kopieer daarvoor de artikelen van de leverancier als voorraadartikelen (eenmalig)
   2. of maak nieuwe aan.
   3. Maak in Foodsoft een factuur voor de levering aan, op basis van de factuur van de leverancier
4. Maak een voorraadbestelling aan. Zodra een artikel besteld wordt, wordt het aantal beschikbare artikelen verlaagd.
5. Pas de voorraadbestelling aan (als bestelde artikelen er niet waren) en reken die af
6. Ga terug naar stap 3 of 4

# Lijst met voorraadartikelen

Menu **Producten > Voorraad**

Artikelen zijn per leverancier gegroepeerd. Gebruik de zoekfunctie van je webbrowser (Ctrl+F) om artikelen in langere lijsten sneller te vinden.

> Weergaveopties: niet-beschikbare artikelen tonen/verbergen. Standaard worden niet-beschikbare artikelen niet getoond.
{.is-warning}

## Betekenis van de kolommen

- **Artikel**: naam van het artikel, met een link naar de details
- **Op voorraad**: het aantal artikelen dat op voorraad zou moeten zijn als lopende voorraadbestellingen nog niet opgehaald zijn, en gesloten voorraadbestellingen opgehaald en afgerekend zijn.
- **Besteld**: artikelen die besteld zijn en waarvan de bestelling nog niet afgerekend is.
- **Beschikbaar**: "Op voorraad" min "Besteld". Dit zou het aantal artikelen moeten zijn dat
  - op dit moment nog besteld kan worden
  - op dit moment op voorraad is als alle voorraadbestellingen gesloten zijn en alle bestelde artikelen opgehaald zijn.

|Status|Op voorraad|Besteld|Beschikbaar|Werkelijke hoeveelheid | Verschil werkelijke hoeveelheid - beschikbaar |
|------|:------:|:------------:|:-------:|:-------------:|:-------------------------------------:|
|10 stuks geleverd                            |      10|        0|       10|            10|  0 |
|2 besteld, maar nog niet opgehaald          |      10|        2|        8|            10| +2 |
|2 besteld en opgehaald                       |      10|        2|        8|             8|  0 |
|2 besteld, opgehaald + afgerekend            |       8|        0|        8|             8|  0 |
|2 besteld en niet opgehaald, maar afgerekend |     8|        0|        8|            10| +2 |
|niets besteld, maar 3 meegenomen             |      10|        0|       10|             7| -3 |
|1 op voorraad, besteld, maar niet afgerekend en niet opgehaald  |  1|  1|  0|          1| +1 |
|een artikel is meegenomen zonder bestelling  |  1|      0|  1|          0| -1 |

> In sommige situaties wijkt de werkelijke hoeveelheid op voorraad af van de beschikbare hoeveelheid die bij het bestellen getoond wordt. Dat kan ertoe leiden (of verleiden) dat mensen artikelen uit de voorraad meenemen die niet beschikbaar zijn. In de voorraadbestelling is het beschikbare aantal dan 0, of staat het artikel er helemaal niet bij, omdat iemand anders het al besteld, maar nog niet opgehaald heeft. Het artikel staat dus wel in de opslagruimte, maar kan niet besteld worden. Hoewel het in deze situatie niet meegenomen mag worden, gebeurt dat toch. Omgekeerd kunnen artikelen meegenomen worden zonder dat ze besteld zijn, bijvoorbeeld omdat de bestelling niet opgeslagen is of omdat er een ander artikel meegenomen is dan er besteld was. Dan is een artikel dat besteld is, en volgens Foodsoft beschikbaar is, er niet.
{.is-warning}

## Details van een voorraadartikel

Klik onder **Producten > Voorraad** op de naam van een artikel om de details te bekijken.

### Artikelinformatie

- Leverancier
- Naam
- Eenheid
- Nettoprijs
- BTW
- Statiegeld
- Foodcoop-prijs
- Categorie
- Notitie
- Op voorraad
- Beschikbaar

### Een artikel bewerken

Voorraadartikelen hebben maar één eenheid, die geldt voor levering, bestelling en prijs, bijvoorbeeld *verpakking* met een inhoud van 500 gram. Die kan afwijken van de eenheid van het artikel bij de leverancier, want uit de voorraad nemen leden losse verpakkingen en geen kratten.

Je kunt alleen de naam, eenheid, categorie en notitie bewerken. De prijs, de btw en het statiegeld kunnen niet bewerkt worden. Om die te wijzigen, moet je een kopie van het artikel maken, die een andere naam moet hebben. Je kunt bij het nieuwe artikel bijvoorbeeld het jaar en de maand vermelden in de vorm 2025-08, zodat duidelijk is welk artikel actueel is.

> Ook hoeveel er van een artikel op voorraad is, kun je niet bewerken, maar je kunt dat aanpassen met een **inventaris**.
{.is-info}

### Verloop van de voorraad

Hier zie je het verloop van de hoeveelheid op voorraad. Daarin zijn verwerkt:
- Voorraadbestellingen: alleen afgerekende
- Leveringen
- Inventarissen

## Een nieuw voorraadartikel aanmaken

Hoe je een leverancier en artikelen aanmaakt, lees je onder [Leveranciers](/nl/documentation/admin/suppliers).

> Je kunt voorraadartikelen alleen aanmaken, of van de leverancier naar de lijst met voorraadartikelen kopiëren, als er daadwerkelijk een levering is, zie hieronder.
{.is-info}

## Een voorraadartikel verwijderen
Als een artikel niet meer nodig is, omdat er niets meer van over is en het niet meer voor deze prijs aan de voorraad geleverd wordt, kun je het het beste verwijderen. Het staat dan niet in voorraadbestellingen, maar bijvoorbeeld wel in inventarissen. Dat wordt na verloop van tijd verwarrend als er meerdere vergelijkbare artikelen zijn, waarvan de meeste niet meer gebruikt worden.

> Nadat je een artikel verwijderd hebt, is het in Foodsoft niet meer zichtbaar, maar het staat nog wel in de database en kan daaruit hersteld worden.
{.is-warning}

> Onder [Databasevoorbeelden: ongebruikte voorraadartikelen verwijderen](/nl/documentation/admin/datenbank#ongebruikte-voorraadartikelen-verwijderen) lees je hoe je veel ongebruikte artikelen in één keer verwijdert.
{.is-info}

# Voorraadartikelen bij de leverancier bestellen

## Mogelijkheid 1: bestellen met Foodsoft

Als er een bestelling bij een leverancier voor de leden is, kun je daarin ook artikelen voor de voorraad bij deze leverancier bestellen:

Bestellingen \> Beheer bestellingen \> bestelling Tonen \> Voorraadbestelling.

Je kunt ook een bestelling alleen voor een aanvulbestelling aanmaken om een bestellijst voor de leverancier te maken, en die meteen weer sluiten als je niet wilt dat leden rechtstreeks bij de leverancier bestellen. Er is op dit moment geen functie om bepaalde artikelen alleen voor de aanvulbestelling beschikbaar te maken, maar niet voor leden (bijvoorbeeld olieleverancier: grote jerrycans van 5 l alleen voor de aanvulbestelling, flessen van 1 l voor leden).

> Zoals onder Bestellingen beschreven, kun je na het sluiten van de bestelling een bestellijst maken, bijvoorbeeld als pdf, en die naar de leverancier sturen.
Het voordeel is dat in deze lijst ook de prijzen staan die in Foodsoft opgeslagen zijn, en dat de leverancier het kan laten weten als ze niet kloppen. Deze manier is vaak makkelijker, vooral bij veel verschillende artikelen. Als foodcoopleden ook rechtstreeks moeten kunnen bestellen, is het een must.
{.is-success}

> Helaas zijn de functies voor aanvulbestellingen en leveringen in Foodsoft nog niet aan elkaar gekoppeld. Je moet het aantal geleverde artikelen dus altijd nog een keer invoeren met de functie "Levering" (zie het volgende hoofdstuk), ook als je het al in een aanvulbestelling ingevoerd hebt.
{.is-danger}

> Maak je een factuur aan en wijs je daar zowel een gezamenlijke bestelling voor huishoudens en voorraad als de levering aan de voorraad aan toe, dan zouden de artikelen voor de voorraad dubbel meetellen. In dat geval raden we je aan om na het sluiten van de bestelling met *Bestelling ontvangen* de artikelen van de voorraadlevering eruit te halen (dus het aantal stuks van ieder artikel te verlagen met het aantal voorraadartikelen), en ook de bestellingen voor de voorraad met *Bestelling afrekenen* op 0 te zetten.
{.is-danger}

## Mogelijkheid 2: voorraadartikelen bestellen zonder Foodsoft

Je kunt voor de voorraad ook rechtstreeks bij de leverancier bestellen, bijvoorbeeld telefonisch, per e-mail of in een webwinkel, zonder Foodsoft te gebruiken.

> Dit is vaak de makkelijkere mogelijkheid, vooral bij maar een paar artikelen.
{.is-success}

> Ook in dit geval is de volgende stap belangrijk: de artikelen met een levering aan de voorraad toevoegen.
{.is-warning}

# Levering: artikelen aan de voorraad toevoegen

**Producten \> Voorraad \> Nieuwe levering ... \> leverancier**

1. Eenmalig, bij de eerste levering, als er nieuwe artikelen zijn of de prijs veranderd is:
   - Maak voorraadartikelen van de artikelen van de leverancier (aanbevolen; voordeel: het artikel van de leverancier kan gewijzigd en opnieuw naar de voorraad gekopieerd worden, terwijl een voorraadartikel alleen verwijderd en opnieuw aangemaakt kan worden); of:
   - Maak nieuwe voorraadartikelen aan (zonder dat er eerder artikelen bij de leverancier aangemaakt zijn; nadeel: als er iets verandert, kan het voorraadartikel alleen verwijderd en opnieuw aangemaakt worden)
1. Selecteer de voorraadartikelen en voer per artikel het aantal geleverde stuks in
1. Vul je naam in het notitieveld in
1. Maak een [factuur](/nl/documentation/admin/finances/invoices) aan

Zie voor details **Tutorial - Lagerartikel anlegen und einbringen.pdf** (in het Duits)

> Aanbeveling: vul je naam in het notitieveld van de levering in, zodat later duidelijk is wie die aangemaakt heeft. Foodsoft laat niet zien wie leveringen aangemaakt heeft.
{.is-info}

> De prijzen van voorraadartikelen kunnen niet gewijzigd worden. Komt er een nieuwe levering met een andere prijs, dan mag er van de oude artikelen niets meer op voorraad zijn, zodat je dit voorraadartikel kunt verwijderen en opnieuw kunt aanmaken met een andere prijs. Anders moet je voor de nieuwe artikelen nog een voorraadartikel aanmaken met de nieuwe prijs en een andere naam, bijvoorbeeld "Rozijnen" (oude voorraad) en "Rozijnen 2021-05" (voor de nieuwe).
{.is-warning}

# Een factuur voor een levering aanmaken

Dit kun je doen:
1. direct na het invoeren van de levering, of
1. op ieder moment (ook later) via Facturen > Nieuwe factuur toevoegen > leverancier > kies de levering op datum

# Een voorraadbestelling voor leden aanmaken

Met een voorraadbestelling kunnen de foodcoopleden artikelen uit de voorraad bestellen. Leden zien die dan tussen de andere bestellingen, met **Voorraad** als naam van de leverancier.

**Producten \> Voorraad \> Voorraadbestelling openen** - hiervoor heb je het recht **Artikelen** of **Leveranciers** nodig. De bestelling verschijnt dan onder Bestellingen > Beheer bestellingen, waar je die nog kunt bewerken.

Als je een voorraadbestelling aanmaakt, worden automatisch alleen de artikelen opgenomen waarvan er op dat moment in Foodsoft meer dan nul op voorraad zijn. Is dat aantal eerst nul en wordt het later hoger, bijvoorbeeld door een inventaris of levering, dan voegt Foodsoft het artikel niet automatisch toe aan lopende bestellingen, maar alleen aan bestellingen die na de wijziging aangemaakt worden. In dat geval kun je de lopende voorraadbestellingen bewerken en de betreffende artikelen toevoegen, zodat ze meteen beschikbaar zijn.

Tips:

- Maak iedere week een voorraadbestelling aan met de gebruikelijke ophaaldag van de andere bestellingen (bijvoorbeeld voorraadbestelling van zondag tot woensdag, ophalen op vrijdag). Deze voorraadbestelling staat dan ook op de bestellijsten onder Bestellingen \> Ophaaldagen.
- Maak iedere week een voorraadbestelling aan voor artikelen die leden bij het ophalen spontaan willen meenemen, op een ander moment dan de eerste voorraadbestelling (voorbeeld: woensdag tot dinsdag). Leden kunnen daar voorraadartikelen bestellen voordat ze ze meenemen. Toch nemen leden vaak artikelen mee zonder ze eerst te bestellen (bijvoorbeeld omdat ze geen tijd hebben, of omdat ze de artikelen niet kunnen vinden in de voorraadbestelling in Foodsoft). Thuis merken ze dan dat het artikel helemaal niet besteld kan worden, meestal omdat iemand anders het al besteld, maar nog niet opgehaald had.

# Een inventaris opnemen

De ervaring leert dat de werkelijke hoeveelheden op voorraad na enige tijd vaak niet meer overeenkomen met die in Foodsoft, omdat artikelen besteld, maar niet opgehaald worden, of omgekeerd. Daarom moet er af en toe een inventaris opgenomen worden om de voorraad in Foodsoft aan te passen aan de werkelijke voorraad, zie hieronder. Maar een inventaris heeft alleen zin als er op dat moment geen voorraadbestelling open is, en als alle voorraadartikelen die tot dan toe besteld zijn, opgehaald zijn.

We raden daarom het volgende aan:
- Sluit eerdere voorraadbestellingen van tevoren (en reken ze af?): tijdens de inventaris mag er geen voorraadbestelling open zijn.
- Laat de leden weten dat
  - ze alle voorraadartikelen die ze tot dan toe besteld hebben vóór de inventaris moeten ophalen (of het moeten laten weten als dat niet lukt: "Ik heb artikel X besteld, maar kan het pas na de inventaris ophalen"), zodat bij het tellen van de voorraad rekening gehouden kan worden met artikelen die niet opgehaald zijn;
  - ze tijdens de inventaris geen voorraadbestellingen kunnen plaatsen (en, zoals altijd, ook niets zonder bestelling mogen meenemen).
- Open pas een nieuwe voorraadbestelling als de inventaris klaar is.

Aantal in de inventarislijst = "Beschikbaar" in de voorraadlijst

> Het resultaat van de inventaris als geldbedrag tonen:
> [*https://github.com/foodcoops/foodsoft/issues/856*](https://github.com/foodcoops/foodsoft/issues/856)
{.is-danger}
