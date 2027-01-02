---
title: Foodsoft-rekeningen voor het tegoed van leden
description: >-
  De tegoeden van alle foodcoopleden en hun transacties beheren
  (menu "Financiën" > "Ledenbetalingen")
---

Ieder huishouden heeft in Foodsoft automatisch een virtuele rekening, waarop het tegoed van het huishouden staat. Gebruikers met financiële rechten kunnen het tegoed in Foodsoft handmatig wijzigen (bijvoorbeeld vanwege binnengekomen betalingen die ze bij het internetbankieren van de foodcoop zien), of het kan automatisch gewijzigd worden door Foodsoft aan de bankrekening van de foodcoop te koppelen. Foodsoft kan de kosten van bestellingen en de contributie van dit tegoed aftrekken.

De foodcoop zelf heeft ook een rekening, waarop bijvoorbeeld de bij de huishoudens afgeschreven contributie bijgeschreven kan worden.

# Klassen en typen van financiële transacties

## Inleiding
In het kort:
* **Klassen van financiële transacties:** hoofdcategorieën voor transactietypen
* **Typen van financiële transacties:** maken het mogelijk om transacties (Foodsoft en bank) in te delen en zo aparte rekeningen te hebben (vergelijkbaar met rekeningen in de boekhouding)

Met **transactieklassen** kan het tegoed op de Foodsoft-rekeningen van de huishoudens in meerdere delen opgesplitst worden, bijvoorbeeld voor bestellingen en voor contributie. Die kunnen apart aangevuld worden (zie ook de betalingsreferentie-calculator), en leden zien ook voor ieder deel een apart saldo. In de transactielijsten (Foodsoft-rekeningafschriften) heeft iedere klasse een eigen kolom.

**Transactietypen** vullen de omschrijving ("Notitie") van transacties aan. Terwijl je bij de notitie iedere tekst kunt invoeren, kun je alleen transactietypen kiezen die van tevoren aangemaakt zijn. Zo kun je vergelijkbare transacties groeperen en het saldo ervan apart berekenen, zie de voorbeelden hieronder. Ieder transactietype hoort bij een transactieklasse, dus door het type te kiezen wordt automatisch de klasse gekozen.

Bij de volgende functies in Foodsoft moet je een transactietype kiezen:
- Financiën \> Ledenbetalingen
  - Nieuwe transactie
  - Nieuwe transacties toevoegen
- Financiën \> Bestellingen afrekenen \> Afrekenen
- Financiën \> Bankrekeningen \> Transacties toewijzen (wordt automatisch gekozen op basis van de betalingsreferenties)
- Financiën \> Bankrekeningen \> Link toevoegen \> Financiële transactie toevoegen

Als er een nieuwe foodcoop ingericht wordt, is er standaard een klasse "Other" met een financiële-transactietype "**Foodcoop**". Dat is het minimum dat het systeem nodig heeft voor de basisfuncties (en wordt daarom automatisch aangemaakt). Omdat alle foodcoops heel verschillend georganiseerd zijn en werken, bestaat er geen handleiding voor "de juiste inrichting": werkwijzen, behoeften en daarmee ook instellingen verschillen per foodcoop. Als je een paar extra financiële-transactietypen aanmaakt en de bankrekening van de vereniging koppelt, biedt Foodsoft naast het bestellen ook een vereenvoudigde (dubbele) boekhouding.

## Aanbevolen transactieklassen en -typen

### Transactieklasse "Besteltegoed"
- Transactietype **Tegoed overmaken**, korte naam G, voor tegoed dat leden aanvullen
- Transactietype **Foodsoft** voor bedragen die de foodcoop voor bestellingen afschrijft
- Voorstellen voor andere transactietypen (het is belangrijk dat de eerste letter ervan in het alfabet na de F komt, zodat "Foodsoft" in keuzelijsten bovenaan staat en dus de standaard is):
    - **Gift**: als leden van de foodcoop een bedrag schenken, dat bij het lid afgeschreven en bij de foodcoop bijgeschreven wordt
    - **Goederen geleverd**: als een foodcooplid goederen levert die het zelf betaald heeft en daarvoor met Foodsoft-tegoed betaald wordt
    - **Reiskosten**
    - **Vergoeding van aankopen** (bijvoorbeeld als een lid uit eigen zak gloeilampen voor de opslagruimte koopt en het bedrag in Foodsoft bijgeschreven krijgt)
    - **Teruggebracht statiegeld** (zie ook [Statiegeld](/nl/documentation/admin/finances/deposits))
    - **Tijdelijk tegoed** (voor noodgevallen, als de banktransactie te lang duurt; de transactie moet weer verwijderd worden als de betaling binnenkomt. Voordeel: je kunt in het geëxporteerde rekeningbestand naar deze transacties zoeken en controleren of ze allemaal geannuleerd zijn.)

### Transactieklasse "Contributietegoed"
  - Transactietype **Contributie overmaken**, korte naam M, voor tegoed voor contributie dat leden aanvullen
  - Transactietype **Contributie** voor het afschrijven van de contributie door de foodcoop
    - Bij deze klasse moet de optie *Negeren voor rekeningsaldo* aangevinkt zijn, zodat het tegoed voor contributie niet meetelt voor het beschikbare tegoed voor bestellingen.

Op de pagina *Financiën \> Ledenbetalingen* zijn de transactieklassen kolommen. Zo zie je in één oogopslag of er nog betalingen ontbreken (bijvoorbeeld contributie).

## Klassen en typen van financiële transacties aanmaken en bewerken

Je kunt de klassen en typen van financiële transacties in de administratie bekijken, toevoegen, wijzigen of verwijderen:

-> Menu: **Administratie > Financiën**

### Klasse voor financiële transacties

De blauwe knop "Nieuwe klasse voor financiële transacties toevoegen" (rechtsboven) opent een dialoogvenster:

![Een klasse voor financiële transacties aanmaken](/uploads-nl/admin-finances-accounts-transaktionsklasse-erstellen.png){.align-center}

* **Naam:** naam van de transactieklasse
* **Negeren voor rekeningsaldo:** zie hieronder

### Type financiële transactie

Klik op de groene knop "Nieuw type financiële transactie toevoegen" bij de transactieklasse waarin je een nieuw type wilt aanmaken. Het volgende dialoogvenster verschijnt:

![Een type financiële transactie aanmaken](/uploads-nl/admin-finances-accounts-kontotransaktionstyp-erstellen.png){.align-center}

* **Naam (verplicht):** naam van het type financiële transactie
* **Klasse financiële transactie (verplicht):** de klasse waarin het type aangemaakt wordt
* **Korte naam:** afkorting van het type financiële transactie (nodig voor automatische banktransacties)
* **Bankrekening:** doelrekening voor overschrijvingen

## Transactieklassen niet laten meetellen voor het beschikbare tegoed (*Negeren voor rekeningsaldo*)

Het beschikbare tegoed van een lid bepaalt of het nog meer kan bestellen: zou het onder nul komen, dan kan het lid niet meer bestellen. Het beschikbare tegoed van ieder huishouden wordt berekend met de formule `(som van het tegoed in alle transactieklassen) MIN (bestellingen die nog niet afgerekend zijn)`. De optie *Negeren voor rekeningsaldo* zorgt ervoor dat de transactieklasse niet gebruikt wordt om het beschikbare tegoed te berekenen. Dat is bijvoorbeeld handig voor de transactieklasse van de contributie.

# Rekeningafschriften bekijken

*Financiën \> Ledenbetalingen*
- Lijst met huishoudens: Rekeningafschrift \> het rekeningafschrift van het huishouden bekijken
  - verwijderde huishoudens kunnen niet gekozen worden
- **Transactieoverzicht**: toont alle transacties van alle huishoudens, ook van verwijderde (gemarkeerd met †)
  - Zo reconstrueer je het rekeningafschrift van een verwijderd huishouden: zoek een transactie van het huishouden en klik op de link in de kolom "Huishouden". Je ziet dan alle transacties ervan en het eindsaldo.
- **Foodcoop transacties**: de eigen rekening van de foodcoop in Foodsoft, waarop bijvoorbeeld contributie bijgeschreven kan worden, zie *Meerdere transacties tegelijk*.
- **Nieuwe financiële link**: ...

## De som van alle tegoeden achterhalen

> Hier ontbreekt nog een uitgebreide beschrijving.
{.is-info}

# Transacties aanmaken

## Afzonderlijke transacties

Financiën \> Ledenbetalingen
- Zoek het huishouden met het zoekveld, door te bladeren of door het aantal getoonde regels te verhogen
- Klik bij het huishouden op *Nieuwe transactie*
- **Financiële-transactietype**: kies het juiste. Standaard is het alfabetisch eerste gekozen.
- **Bedrag**:
   - Positief bedrag: het tegoed wordt hoger; negatief bedrag: het tegoed wordt lager.
   - Voer centen in met een komma of punt als decimaalteken: zowel 1,25 als 1.25 is mogelijk.
- Notitie: voer een tekst in die de transactie naast het financiële-transactietype omschrijft.

Voorbeelden:
- Besteltegoed: € 100, handmatige transactie vanwege een verkeerde betalingsreferentie
- Reiskosten: € 10, appelhof 3 mei
- Besteltegoed: -€ 10, besteltegoed omzetten in contributie
- Contributietegoed: € 10, besteltegoed omzetten in contributie

## Automatische transacties

Hoe je het tegoed van een huishouden aanvult als er een betaling op de bankrekening van de foodcoop binnenkomt, lees je onder [Een bankrekening aan Foodsoft koppelen](/nl/documentation/admin/finances/bank-accounts).

Als op jullie server de plug-in voor de betaaldienst [Mollie](https://www.mollie.com/) ingesteld is, kunnen leden hun tegoed ook aanvullen met een online betaling. Die wordt dan automatisch bijgeschreven.

## Meerdere transacties tegelijk

Gebruik dit als je bij meerdere huishoudens verschillende bedragen wilt bijschrijven of afschrijven, maar met dezelfde tekst en hetzelfde transactietype. Zie voor het afschrijven van contributie het aparte hoofdstuk hieronder.

*Financiën \> Ledenbetalingen \> Nieuwe transacties toevoegen*
- **Centen: gebruik een punt, geen komma**, als decimaalteken! Bijvoorbeeld **1.25** voor € 1,25 = 1 euro 25 cent. Anders worden de centen afgekapt: 1,25 wordt dan € 1,00.
- Een foodcooptransactie aanmaken: de som van alle ingevoerde bedragen wordt met omgekeerd teken op de Foodsoft-rekening "Foodcoop" geboekt (zie [Rekeningafschriften bekijken](#rekeningafschriften-bekijken)).
- Een financiële link aanmaken: ...

## Bestellingen in rekening brengen

Hoe je het tegoed voor bestellingen bij de leden afschrijft, lees je onder [Een bestelling afrekenen](/nl/documentation/admin/orders#een-bestelling-afrekenen).

## Contributie afschrijven

Aanbevolen werkwijze:
- Administratie \> Financiën: maak transactieklassen aan zoals hierboven beschreven:
  - Leden kunnen hun tegoed voor contributie en bestellingen zelf met betalingsreferenties aanvullen.
  - Iedere maand wordt de contributie in één keer van het "contributietegoed" van alle huishoudens afgeschreven, zoals hieronder beschreven.
  - Het saldo van alle transactieklassen beïnvloedt het beschikbare tegoed voor bestellingen, tenzij bij een transactieklasse de optie *Negeren voor rekeningsaldo* aangevinkt is. Vink deze optie dus aan voor de transactieklasse van de contributie (nieuw in maart 2021).

### Activering en voorbereiding

> Er is op dit moment (2022-03) nog geen beheerinterface om de functie *Alle huishoudens met Contributie toevoegen* (zie hieronder) te activeren. Dat kan alleen door [de database rechtstreeks te wijzigen](/nl/documentation/admin/datenbank#het-collectief-afschrijven-van-contributie-activeren).
{.is-danger}

Voeg in de databasetabel `settings` bij `foodcoop.(naam van de foodcoop).custom_fields` het volgende toe:
```
ordergroup:
  - name: membership_fee
    label: Contributie
    financial_transaction_source: true
    hint: Als negatief getal invoeren, bijv. -10, geen spatie tussen het minteken en het getal!
    placeholder: '-10'
```

- Administratie \> Instellingen \> ...*(aan te vullen als de interface er is)*
- Eenmalig nodig: bewerk ieder huishouden onder *Administratie \> Huishoudens* en voer de contributie met een minteken in, bijvoorbeeld `-10` voor een contributie van € 10
- Als je nieuwe huishoudens aanmaakt: voer de contributie in!

> Spaties tussen het minteken en het bedrag, zoals `- 10`, zijn niet toegestaan: het bedrag wordt dan als 0 gelezen.
{.is-warning}

### De contributie afschrijven

- Financiën \> Ledenbetalingen \> Nieuwe transacties toevoegen
- Financiële-transactietype: we raden aan om een type "Contributie" aan te maken en te kiezen, zoals hierboven beschreven
- Notitie: we raden aan om de periode in te voeren waarvoor de contributie afgeschreven wordt, bijvoorbeeld "juli 2020"
- *Alle huishoudens met Contributie toevoegen*
- Een foodcooptransactie aanmaken: de som van alle geïnde contributie wordt op de Foodsoft-rekening "Foodcoop" bijgeschreven. Zo zie je hoeveel contributie de foodcoop ontvangt.
