---
title: Leveranciers delen met andere foodcoops
description: Artikellijsten delen en synchroniseren tussen meerdere Foodsofts
---

Als meerdere foodcoops bij dezelfde leverancier bestellen, hoeft maar één daarvan de artikelen bij te houden. De andere halen ze met een link op in hun Foodsoft. Ook een leverancier met een eigen Foodsoft of geschikte software kan de artikelen zo aanbieden.

> Deze functie bestaat sinds Foodsoft 5. Ze vervangt het programma `sharedlists`.
{.is-info}

# Je eigen artikelen delen

> Geef alle artikelen die je wilt delen een [artikelnummer](/nl/documentation/admin/suppliers#artikelnummer). De andere Foodsofts kunnen artikelen zonder artikelnummer niet importeren.
{.is-warning}

1. Klik onder *Producten > Leveranciers/producten* op de naam van de leverancier.
2. Klik op *Delen*. Er wordt dan een link gemaakt.
3. Stuur de link naar de andere foodcoops.

![Pagina van een leverancier met de link om te delen](/uploads-nl/admin-shared-suppliers-teilen.png)

> Iedereen die de link kent, kan de artikelen en prijzen van deze leverancier lezen zonder in te loggen. Niemand kan er iets mee wijzigen.
{.is-info}

Met *Niet meer delen* maak je de link ongeldig. Deel je de leverancier later opnieuw, dan wordt er een nieuwe link gemaakt, die je weer aan iedereen moet sturen.

# Artikelen overnemen

## De leverancier instellen

1. [Voeg de leverancier toe](/nl/documentation/admin/suppliers#een-leverancier-toevoegen) als je die nog niet hebt.
2. Bewerk de leverancier en plak de link die je gekregen hebt bij *Synchronisatiebron*.
3. Kies een synchronisatiemethode (zie hieronder) en sla op.

![Velden voor het synchroniseren](/uploads-nl/admin-shared-suppliers-quelle.png)

| Methode | Wat er gebeurt | Geschikt voor |
| --- | --- | --- |
| **Alle artikelen (nieuwe zijn beschikbaar)** | Alle artikelen worden overgenomen. Nieuwe kunnen meteen besteld worden. | kleine leveranciers van wie je het hele assortiment bestelt |
| **Alle artikelen (nieuwe worden onbeschikbaar)** | Alle artikelen worden overgenomen. Nieuwe kunnen pas besteld worden als je ze beschikbaar maakt. | kleine leveranciers bij wie je een selectie kiest |
| **Artikelen kiezen uit lijst** | Je kiest afzonderlijke artikelen uit. Alleen die worden bijgewerkt. | groothandels met veel artikelen |

> De eerste twee methoden kunnen hoogstens 200 artikelen overnemen, tenzij je server anders ingesteld is. Gebruik voor langere lijsten de derde.
{.is-info}

## Synchroniseren

Open de artikellijst van de leverancier en klik op *Synchroniseren*. Foodsoft vergelijkt de artikelen op artikelnummer en laat zien wat er nieuw is en wat er veranderd is. Er wordt pas iets overgenomen als je op *Alles synchroniseren* klikt.

![Nieuwe artikelen voor het overnemen](/uploads-nl/admin-shared-suppliers-synchronisieren.png)

- Categorieën worden niet meegestuurd. Kies ze bij nieuwe artikelen zelf.
- Artikelen die in de bron niet meer bestaan, blijven in jouw Foodsoft staan. Verwijder ze zelf of maak ze onbeschikbaar.
- Je eigen wijzigingen aan overgenomen artikelen worden de volgende keer overschreven.

## Afzonderlijke artikelen kiezen

Bij de methode *Artikelen kiezen uit lijst* heeft de artikellijst de knop *Zoeken/importeren*. Zoek op naam en klik op *importeren* naast de artikelen die je wilt. Daarna werkt *Synchroniseren* alleen de artikelen bij die je geïmporteerd hebt.

## Dagelijks synchroniseren

Als je *Synchronisatie automatisch uitvoeren (dagelijks)* aanvinkt, worden wijzigingen iedere dag overgenomen zonder dat iemand ze controleert.

> Synchroniseer de eerste keer handmatig en controleer de artikelen. Schakel het dagelijks synchroniseren pas daarna in.
{.is-success}

Onder [Artikelen bijwerken](/nl/documentation/admin/suppliers#artikelen-bijwerken) lees je wat er met lopende en gesloten bestellingen gebeurt als een artikel verandert.

# Artikelen uit andere software

De bron hoeft geen Foodsoft te zijn. Het kan ook een bestand in JSON-formaat op een web- of FTP-server zijn, met dezelfde opbouw als de gegevens achter een link om te delen. Het adres begint dan met `https://` of `ftp://`.

> De methode *Artikelen kiezen uit lijst* werkt alleen als de server ook zoeken ondersteunt.
{.is-info}
