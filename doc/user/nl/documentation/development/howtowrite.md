---
title: Handleiding voor de Foodsoft-documentatie
description: Hoe je de pagina's van deze Foodsoft-documentatie bewerkt
---

Deze handleiding geldt voor alle delen van de documentatie. Ze moet helpen om een eenheid te maken van tekst en opmaak.

# Meewerken

De documentatie staat samen met de broncode van Foodsoft op GitHub, in de map [doc/user](https://github.com/foodcoops/foodsoft/tree/master/doc/user). Elke pagina is daar een tekstbestand in het formaat [Markdown](https://vitepress.dev/guide/markdown). Om iets te wijzigen heb je een gratis account op [GitHub](https://github.com/signup) nodig.

> Wil je alleen op een fout of een ontbrekende beschrijving wijzen? Maak dan een [issue](https://github.com/foodcoops/foodsoft/issues) aan op GitHub.
{.is-info}

## Een pagina bewerken in de webbrowser

1. Open op GitHub de map [doc/user/nl](https://github.com/foodcoops/foodsoft/tree/master/doc/user/nl) en daarin het bestand van de pagina. Het pad van het bestand komt overeen met het adres van de pagina: `/nl/documentation/usage/order` vind je in `nl/documentation/usage/order.md`.
1. Klik rechtsboven op het potlood (*Edit this file*). De eerste keer biedt GitHub aan om een eigen kopie van Foodsoft te maken (*fork*). Bevestig dit.
1. Bewerk de tekst. Onder *Preview* zie je een voorbeeld, maar zonder de gekleurde kaders.
1. Klik op *Commit changes...*, beschrijf kort wat je hebt gewijzigd en stel de wijziging voor (*Propose changes*).
1. Maak met *Create pull request* een pull request aan. Daarmee vraag je om je wijziging over te nemen. Ze wordt nagekeken en verschijnt daarna in de documentatie.

## De documentatie bewerken op je eigen computer

Voor grotere wijzigingen is het handiger om de documentatie op je eigen computer te bewerken. Daar zie je ook precies hoe het er later uitziet. Een handleiding vind je in het [README-bestand van de documentatie](https://github.com/foodcoops/foodsoft/blob/master/doc/user/README.md) (Engels).

# Structuur

## Een nieuwe pagina maken

Als je nieuwe pagina's wilt maken en/of inhoud van de ene pagina naar de andere wilt verplaatsen, overleg dit dan eerst in een [issue](https://github.com/foodcoops/foodsoft/issues).

Elk bestand begint met de titel en de beschrijving van de pagina. De titel wordt automatisch boven de tekst weergegeven en hoeft daar niet herhaald te worden:

```md
---
title: Bestellen
description: Overzicht en handleiding voor het bestellen en ophalen
---
```

De nieuwe pagina verschijnt pas in het menu als je haar toevoegt aan het bestand `doc/user/.vitepress/sidebar/nl.json`.

# Teksten

> Een enkele regelovergang in de tekst is ook op de pagina een regelovergang. Schrijf elke alinea dus op één regel. Met een lege regel begint een nieuwe alinea.
{.is-info}

## Verwijzingen naar menu-items, knoppen en links in Foodsoft

Schrijf *Foodsoft-menu-item > submenu-item* cursief

Doe dit ook bij knoppen en bij combinaties van menu + knoppen/links: *Foodsoft-menu-item > submenu-item > naam van de knop*

Voorbeelden:
- *Administratie > Gebruikers*
- *Administratie > Gebruikers > Nieuwe gebruiker*

## De kaders gebruiken

Een kader is een citaat: elke regel begint met `>`. De regel direct eronder bepaalt de kleur. Zonder die regel blijft het een gewoon citaat:

```md
> Het invullen van een telefoonnummer is optioneel.
{.is-info}
```

Als het kader eindigt met een lijst of een codeblok, krijgt het geen kleur.

### Citaat

Voor voorbeelden of persoonlijke aanbevelingen.

Voorbeeld:

> Als je bijvoorbeeld twee eenheden bestelt en er daarna eerst één en dan nog één weghaalt, is de totale waarde van de bestelling nul.

### Info

Aangeduid met: `{.is-info}`

Voorbeeld:

> Het invullen van een telefoonnummer is optioneel.
{.is-info}

### Succes

Aangeduid met: `{.is-success}`

Voorbeelden:

> Deze functie is vooral geschikt voor ...
{.is-success}

> Deze functie is aan Foodsoft toegevoegd ...
{.is-success}

### Waarschuwing

Aangeduid met: `{.is-warning}`

Voorbeeld:

> Het verwijderen van een leverancier kan niet ongedaan worden gemaakt.
{.is-warning}

### Fout

Aangeduid met: `{.is-danger}`

- Bekende fouten of tekortkomingen van Foodsoft, het liefst met een link naar het bijbehorende GitHub-issue
- Aanwijzingen dat delen van de documentatie ontbreken of herzien moeten worden
- Verander het in *Succes* als het klaar is

Voorbeelden:

> Foodsoft heeft deze functie nog niet (zie [GitHub-issue](https://github.com/foodcoops/foodsoft/issues)).
{.is-danger}

> Hier ontbreken nog een beschrijving en een screenshot.
{.is-danger}

## Links naar andere pagina's van de documentatie

Geef het adres op zonder het begin en zonder `.md`, indien nodig met de kop na een `#`:

```md
[Een bestelling afrekenen](/nl/documentation/admin/orders#een-bestelling-afrekenen)
```

Als je een kop wijzigt, verandert ook het adres ervan. Pas dan ook de links aan die ernaartoe leiden.

## Links naar externe pagina's

Mogelijk/gewenst:
- GitHub, ...

Niet gewenst/te vermijden:
- Pagina's die niet voor iedereen toegankelijk zijn, bijvoorbeeld een forum waarvoor je moet inloggen
- Pagina's die alleen voor foodcoops in een bepaald land bedoeld zijn
- Foodcoops
- Leveranciers

## Genderneutrale taal

Gebruik genderneutrale woorden, en vermijd "hij" of "zij" voor één persoon, bijvoorbeeld door het meervoud te gebruiken of door de lezer met "je" aan te spreken. Voorbeeld: *Gebruikers kunnen hun wachtwoord wijzigen.*

# Afbeeldingen

## Map- en bestandsnamen

- Zet afbeeldingen in de map van de taal, voor Nederlandse pagina's dus `doc/user/public/uploads-nl/`. Een afbeelding heeft in elke taal dezelfde bestandsnaam.
- Bestandsnaam: `map-submap-pagina-afbeelding.png` of `.jpg`, in kleine letters en met koppeltekens

Voorbeelden:
- `admin-orders-bestellung-anlegen-endaktion.png`
- `usage-order-bestellen.png`

Zo voeg je een afbeelding in een pagina in, indien nodig met een maximale breedte:

```md
![Een bestelling aanmaken](/uploads-nl/admin-orders-bestellung-anlegen-endaktion.png){width=400}
```

## Screenshots van Foodsoft

De meeste screenshots worden gemaakt door een script dat een Foodsoft met voorbeeldgegevens vult. Zo zien alle afbeeldingen er hetzelfde uit en kunnen ze voor andere talen en nieuwe versies opnieuw worden gemaakt. Een handleiding vind je in het [README-bestand van het script](https://github.com/foodcoops/foodsoft/blob/master/doc/user/scripts/screenshots/README.md) (Engels).

Als je zelf een screenshot maakt, let dan op het volgende:

- Foodsoft-installatie: https://demo.foodcoops.net/
- Breedte van het browservenster: 1000 pixels (binnenkant)
- Namen van echte gebruikers en leveranciers: onherkenbaar maken (grijs maken); gebruik bij voorkeur verzonnen namen in de demo-installatie
- Gewenst afbeeldingsformaat: PNG (.png)
