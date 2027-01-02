---
title: Configuratie
description: >-
  Uitleg over de algemene/administratieve instellingen van Foodsoft (menu:
  "Administratie")
---

# Gebruikers, huishoudens, werkgroepen en berichtengroepen

Zie [Gebruikers beheren](/nl/documentation/admin/users).

# E-mailproblemen

Als e-mails aan leden of leveranciers niet bezorgd kunnen worden, maakt Foodsoft hier een melding aan.

# Financiën

## Klassen en typen van financiële transacties

> Hier ontbreekt nog een tekst.
{.is-danger}

Zie ook [Rekeningen](/nl/documentation/admin/finances/accounts).

## Bankrekeningen en betalingsdiensten

> Hier ontbreekt nog een tekst.
{.is-danger}

Zie ook [Bankrekening](/nl/documentation/admin/finances/bank-accounts).

# Links

Beheer hier de links in het Foodsoft-menu "Links".

![Het menu "Links"](/uploads-nl/admin-settings-links-menue.png)

## Voorbeeld

![Voorbeeld van links](/uploads-nl/admin-settings-links-example.png)

# Instellingen

> Hier ontbreekt nog een uitgebreide beschrijving van de afzonderlijke instellingen.
{.is-danger}

## Foodcoop

- Naam
- Straat
- Postcode
- Stad
- Land
- Email
- Telefoon
- Hoofdpagina

## Financiën

- Foodcoop-opslag
- Standaard BTW

- Minimum tegoed: minimaal beschikbaar tegoed(?) dat nodig is om te kunnen bestellen; leeg = nul
- Leden handmatig afrekenen
- IBAN gebruiken
- Financiële links en foodcoop-transacties gebruiken: zie [Rekeningen](/nl/documentation/admin/finances/accounts)
- Zelfbediening gebruiken: leden kunnen bij het ophalen zelf invoeren wat ze meegenomen hebben, en transacties voor hun eigen huishouden aanmaken, zie [Zelfbediening](/nl/documentation/usage/order#zelfbediening)
- Bestelrooster
- Dozenvulfase vanaf
- Bestelling sluit
- Dozenvulfase

## Taken

- Periodieke taken
- Appelpunten

## Berichten

- E-mailinstellingen
- Adres afzender
- Antwoord-adres
- Berichten
- Mailing-lijst
- Mailing-lijst aanmelden

## Layout

- Voettekst - hier kun je ook [JavaScripts invoegen die de inhoud van pagina's aanpassen](/nl/documentation/admin/setting-javascripts).
- Aangepaste CSS
- PDF-documenten
  - Tekstgrootte
  - Paginaformaat
  - Nieuwe pagina's
  - Ieder huishouden op een nieuwe pagina
  - Ieder artikel op een nieuwe pagina

## Taal

- Standaardtaal
- Browsertaal negeren
- Tijdzone
- Valuta
  - spatie toevoegen

## Beveiliging

- Toegang tot: ieder lid van de foodcoop heeft standaard toegang tot de volgende onderdelen, zie [Rechten](/nl/documentation/admin/users#rechten)
- API-sleutels

## Overig

- Peilingen gebruiken
- Wiki gebruiken
- Gebruikersnamen gebruiken
- Profielgegevens standaard zichtbaar voor anderen: als er een nieuwe gebruiker aangemaakt wordt, kunnen andere leden het telefoonnummer en e-mailadres daarvan zien, tot de gebruiker dat in het [profiel](/nl/documentation/usage/profile-ordergroup#privacy) wijzigt.
- Tolerantie is duur: de tolerantie zo goed mogelijk benutten om zo groot mogelijke hoeveelheden te bestellen
- Verdeelstrategie: wat moet er gebeuren als er minder geleverd is dan besteld?
  - *Verdeel eerst onder degenen die het eerst hebben besteld*: Foodsoft wijst de artikelen toe in de volgorde waarin ze besteld zijn. Wie als laatste besteld heeft, krijgt minder of niets.
  - *Geen automatische verdeling*: de bestelde hoeveelheid blijft voor iedereen ingevoerd staan. Jullie spreken onderling af wie er minder krijgt, en voeren dat achteraf in, bijvoorbeeld met [zelfbediening](/nl/documentation/usage/order#zelfbediening).
- Uitnodigingen uitschakelen
- Ledenlijst deactiveren: *Foodcoop > Leden* wordt verborgen
- URL documentatie
- Tracking code
- Documenten delen
  - Toegestane extensies
  - Printer gebruiken

## Lijst

Alle instellingen samen in één lijst.

## Apps

# Inlogpagina en dashboard

## De inlogpagina van Foodsoft aanpassen

Je kunt de inlogpagina van Foodsoft aanpassen aan je foodcoop door een wikipagina met de titel **Public\_frontpage** aan te maken. De inhoud van deze wikipagina kan bijvoorbeeld zijn:

```
=== Foodcoop XY ===

Log in met je inloggegevens
om toegang te krijgen tot onze Foodsoft.

Alleen leden van de foodcoop XY hebben toegang.

Ben je nog geen lid, dan kun je via
...(weblink)... proeflid worden en zo toegang krijgen.
```

## Het dashboard (startpagina) aanpassen

Maak een wikipagina aan met de titel **Dashboard**. Die wordt als eerste blok op het dashboard getoond.

Om deze wikipagina makkelijker te vinden en te bewerken, kun je bijvoorbeeld de volgende tekst aan het einde van de pagina invoegen (pas de link aan je foodcoop aan):

```
<p style="font-size:8px">
''Deze tekst kan bewerkt worden op de wikipagina
[https://foodsoft.example.org/...(naam van de foodcoop).../wiki/Dashboard Dashboard]''
</p>
```
