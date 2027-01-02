---
title: Artikeleenheden
description: In welke hoeveelheden artikelen bij de leverancier besteld, door de leden besteld en afgerekend worden
---

Leveranciers verkopen hun artikelen vaak in andere hoeveelheden dan de leden nodig hebben: cider komt in kratten, maar de leden willen losse flessen. Daarom kun je in Foodsoft voor ieder artikel apart bepalen

- in welke eenheid je het bij de leverancier bestelt,
- in welke eenheid en in welke stappen de leden het bestellen,
- in welke eenheid je het ontvangt en afrekent,
- op welke eenheid de prijs betrekking heeft.

Foodsoft rekent tussen deze eenheden om.

> Deze eenheden bestaan sinds Foodsoft 5. In Foodsoft 4 waren er in plaats daarvan een vrije teksteenheid en een aantal per verpakking. Onder [Oude artikelen omzetten](#oude-artikelen-omzetten) lees je hoe je je oude artikelen omzet, en onder [Upgraden naar Foodsoft 5](/nl/documentation/upgrade-5) wat er verder veranderd is.
{.is-info}

# Soorten eenheden

- **Gestandaardiseerde eenheden** zoals kilogram, gram of liter: Foodsoft weet hoe ze zich tot elkaar verhouden, bijvoorbeeld dat 1 kilogram 1000 gram is.
- **Stukseenheden** zoals stuk, fles, verpakking of krat: Foodsoft weet niet hoeveel daarin zit. Dat geef je op bij *Inhoud*.
- **Aangepaste eenheden**: een tekst naar keuze van hoogstens 15 tekens.

> Gebruik aangepaste eenheden alleen als er geen andere eenheid past. Foodsoft kan er niet mee rekenen.
{.is-warning}

Bij de leverancierseenheid maakt de soort een belangrijk verschil:

| | Stukseenheid | Gestandaardiseerde eenheid |
| --- | --- | --- |
| **Voorbeeld** | Aardappels in een zak van 25 kg | Wortels per kilogram |
| **Bestelling bij de leverancier** | alleen hele zakken | iedere hoeveelheid, bijvoorbeeld 5,5 kg |
| **Er is 23 kg besteld** | er is nog 2 kg nodig om de zak vol te krijgen | er wordt 23 kg besteld |
| **[Tolerantie](/nl/tutorials/toleranz)** | mogelijk | niet nodig, het veld ontbreekt |

# Velden

Je vindt deze velden als je onder *Producten > Leveranciers/producten* [een artikel toevoegt of bewerkt](/nl/documentation/admin/suppliers#artikelen-toevoegen).

## Te bestellen bij leverancier in

De eenheid waarin je bij de leverancier bestelt, bijvoorbeeld *krat* of *kilogram*. In de artikellijst staat die in de kolom *Lev.-eenh.*

Wil je een eigen naam gebruiken, kies dan *Aangepast* en typ de naam ernaast in.

## Inhoud

Wat er in één leverancierseenheid zit, bijvoorbeeld 6 flessen in een krat. Klik op *Inhoud toevoegen* om dit in te voeren.

Je kunt meerdere regels toevoegen. Iedere regel heeft betrekking op de regel ervoor, bijvoorbeeld *6 fles per krat* en daarna *1 liter per fles*.

Gestandaardiseerde eenheden hebben meestal geen inhoud nodig.

## Minimale bestelhoeveelheid

Hoeveel je van dit artikel minstens moet bestellen, in leverancierseenheden. Voorbeeld: de brouwerij verkoopt bier pas vanaf 2 kratten. Laat het veld leeg als er geen minimumhoeveelheid is.

> Een minimale bestelwaarde voor de hele bestelling stel je in bij de [gegevens van de leverancier](/nl/documentation/admin/suppliers#minimale-bestelwaarde).
{.is-info}

## Wordt afgerekend per

In deze eenheid voer je in hoeveel er geleverd is als je een bestelling [ontvangt](/nl/documentation/admin/orders#bestellingen-ontvangen) en afrekent.

Voor artikelen die op gewicht verkocht worden, is een gewichtseenheid het beste, ook als de leden ze per stuk bestellen. Zie het [voorbeeld met de kool](#bestellen-per-stuk-afrekenen-op-gewicht).

## Te bestellen voor leden in

Hier voer je een getal en een eenheid in. Het getal is de stap waarin de leden kunnen bestellen:

- *1 × fles*: 1, 2, 3 … flessen
- *0,5 × kilogram*: 0,5 kg, 1 kg, 1,5 kg …

> Kies je *gram* als eenheid, dan zien de leden de prijs voor één gram, die meestal op € 0,00 afgerond wordt. Kies liever *kilogram* met een kleine stap, bijvoorbeeld 0,1.
{.is-warning}

## Nettoprijs per

Naast de nettoprijs kies je op welke eenheid die betrekking heeft, bijvoorbeeld € 15 per krat of € 2,50 per fles. Gebruik de eenheid uit de prijslijst van de leverancier.

> Het statiegeld heeft altijd betrekking op de leverancierseenheid, ook als je voor de prijs een andere eenheid kiest. Voer voor een krat met 6 flessen met elk € 0,30 statiegeld dus € 1,80 in.
{.is-warning}

# Voorbeelden

## Hele krat, losse flessen

De appelhof levert cider in kratten met 6 flessen van 1 liter. Een krat kost € 15 plus € 1,80 statiegeld. De leden bestellen flessen.

![Het artikel cider bewerken](/uploads-nl/admin-article-units-kiste.png)

De leden zien de prijs voor één fles: € 2,80. Bij de leverancier worden alleen hele kratten besteld.

## Iedere hoeveelheid op gewicht

De appelhof weegt appels af zoals gewenst. Eén kilogram kost € 2,40. De leden bestellen in stappen van een halve kilogram.

![Het artikel appels bewerken](/uploads-nl/admin-article-units-gewicht.png)

Hier zijn alle eenheden *kilogram*. Er wordt precies zoveel besteld als de leden samen willen.

## Grote zak om te verdelen

Aardappels komen in een zak van 25 kg voor € 35. De leden vullen hun eigen tassen met de hoeveelheid die ze besteld hebben.

![Het artikel aardappels bewerken](/uploads-nl/admin-article-units-sack.png)

De leden bestellen per kilogram, voor € 1,40 per kilogram. Om de zak vol te helpen krijgen, kunnen ze een [tolerantie](/nl/tutorials/toleranz) opgeven.

## Bestellen per stuk, afrekenen op gewicht

Kolen worden per stuk besteld, maar hun gewicht verschilt. Een gemiddelde kool weegt 2 kg en kost € 3.

![Het artikel kool bewerken](/uploads-nl/admin-article-units-stueck.png)

Omdat er per *kilogram* afgerekend wordt, voer je na de levering het werkelijke gewicht in, bijvoorbeeld 4,3 kg voor 2 kolen. Je kunt het gewicht ook per huishouden invoeren.

# Meerdere artikelen tegelijk bewerken

Onder *Producten > Leveranciers/producten > artikelen > Alles bewerken* staat in iedere regel de leverancierseenheid. Met het tandwiel ernaast open je de andere eenheden.

![Alle artikelen van een leverancier bewerken](/uploads-nl/admin-article-units-alle-bearbeiten.png)

# Kiezen welke eenheden beschikbaar zijn

*Producten > Artikeleenheden*

> Hiervoor heb je het [recht](/nl/documentation/admin/users) "Artikelen" nodig.
{.is-info}

Foodsoft kent heel veel eenheden. Om de keuzelijst bij het bewerken van artikelen overzichtelijk te houden, staan daar alleen de gangbaarste in. Op deze pagina kun je eenheden aan de keuzelijst toevoegen of eruit verwijderen.

![Lijst met artikeleenheden](/uploads-nl/admin-article-units-liste.png)

Zoek op de naam of het symbool van de eenheid. Vind je de eenheid niet, haal dan het vinkje weg bij *Alleen aanbevolen*. Dan worden alle eenheden doorzocht.

Als je een eenheid verwijdert, blijven artikelen die de eenheid al gebruiken ongewijzigd.

# Oude artikelen omzetten

Bij een upgrade naar Foodsoft 5 blijven alle artikelen automatisch behouden. Hun eenheid en aantal per verpakking worden een aangepaste eenheid:

| | Foodsoft 4 | Foodsoft 5 na de upgrade |
| --- | --- | --- |
| **Eenheid** | 500 g | Te bestellen bij leverancier in: 10x500 g |
| **Aantal per verpakking** | 10 | Inhoud: 10 stuk |
| **Bestelling door de leden** | 500 g | 1 stuk |
| **Nettoprijs** | € 1,50 | € 15 |

Je kunt hiermee net zo verder werken als voorheen. Maar Foodsoft kan hoeveelheden pas omrekenen als je naar de nieuwe eenheden overgestapt bent. Een assistent helpt je daarbij. Je start die voor iedere leverancier apart:

1. Open *Producten > Leveranciers/producten* en klik bij de leverancier op *artikelen*.
2. Klik op *Oude artikelen omzetten*.
3. Klik op *Back-up van artikelen downloaden* en bewaar het bestand.
4. Klik op *Volgende stap*.
5. Controleer de voorstellen en pas ze zo nodig aan. Haal het vinkje weg bij eenheden die moeten blijven zoals ze zijn.
6. Klik op *Nu omzetten*.
7. Controleer de eenheden en prijzen in de artikellijst.

![Voorstellen voor nieuwe eenheden](/uploads-nl/admin-article-units-migration.png)

Iedere regel geldt voor alle artikelen die dezelfde oude eenheid hebben. Eenheden die de assistent niet herkent, bijvoorbeeld `fles 0,5l`, ontbreken in de lijst. Bewerk die artikelen daarna zelf.

> De prijs blijft bij het omzetten gelijk. Kies dus een leverancierseenheid die dezelfde hoeveelheid betekent als voorheen. Voor een artikel met de eenheid `500 g` is dat *stuk* met 500 gram als inhoud. Met *kilogram* zou een prijs van € 1,50 voor 500 g € 1,50 voor 1 kg worden.
{.is-danger}

De knop verdwijnt als het omzetten klaar is. Heb je hem weer nodig, vink dan bij het [uploaden van een artikellijst](/nl/documentation/admin/suppliers#artikelen-importeren) *Omzetten van artikeleenheden opnieuw mogelijk maken.* aan.
