---
title: Database - phpMyAdmin
description: Welke verborgen functies de toegang tot de Foodsoft-database biedt
---

# Databasetoegang via phpMyAdmin

> Met het programma phpMyAdmin heb je in de browser makkelijk toegang tot de database van jullie Foodsoft-installatie, en kun je gegevens lezen of wijzigen.
{.is-success}

> Voor sommige verborgen functies waarvoor nog geen menu in de gebruikersinterface van Foodsoft bestaat, is dit de enige manier om ze te activeren.
In andere gevallen kan het gewoon veel praktischer zijn dan bijvoorbeeld veel gegevens met de hand in de gebruikersinterface van Foodsoft te bewerken of op te zoeken.
{.is-info}

> Voor veel doeleinden heb je geen speciale kennis van SQL nodig.
{.is-success}

> Maar wees uiterst voorzichtig, want met dit programma kun je jullie Foodsoft-installatie vernielen of er veel in kapotmaken!
Gebruik phpMyAdmin dus met beleid.
{.is-warning}

> Vraag eerst wie jullie Foodsoft-installatie host om toegang tot jullie Foodsoft-database.
Daarna kun je phpMyAdmin in de browser openen (het adres hangt af van de installatie).
{.is-info}

# Inleiding tot phpMyAdmin
## Navigatie

In de zijbalk links zie je de Foodsoft-installaties waartoe je toegang hebt.

![Databases in de zijbalk](/grafik.png)

Voor iedere Foodsoft-installatie is een aantal tabellen opgeslagen:

![Tabellen van een database](/db-tabellen.png)

Iedere tabel bevat een aantal records, bijvoorbeeld alle artikelen van alle leveranciers.

![Records in een tabel](/db-datensaetze.png)

## Records bewerken

Dubbelklik gewoon op een waarde in een record om die te bewerken:

![Een waarde rechtstreeks in de tabel bewerken](/db-inline.png)

Het kan echter lastig zijn om waarden met meerdere regels "inline" te bewerken. Klik daarvoor links op "Bewerken". Op de volgende pagina kun je de waarden in een groter veld bewerken.

![Een record bewerken](/db-bearbeiten.png)

Daarna moet je de wijzigingen aan het record nog opslaan door onderaan op "Starten" te klikken:

![Een record opslaan](/db-speichern.png)

Of klik gewoon op Terug in de browser of op Verkennen in de balk bovenaan om het bewerken te annuleren.

> Wijzig de `id` van een record niet: andere records verwijzen met deze ID ernaar, en twee records in een tabel mogen niet dezelfde `id` hebben.
{.is-warning}

## Andere functies

Als je de nodige kennis hebt, kun je ook SQL-opdrachten en veel andere functies gebruiken. Voor de volgende instructies heb je die echter niet nodig.

# Aangepaste velden (custom fields)

Met deze functie kun je extra velden aanmaken voor
- Gebruikers
- Huishoudens
- Werkgroepen
- Leveranciers (opslaan werkt niet)
- Facturen

waarin dan in de gebruikersinterface gegevens ingevoerd kunnen worden.

> De aangepaste velden staan niet op de pagina's om te bekijken, maar alleen op de pagina's om te bewerken en aan te maken.
{.is-danger}

Aangepaste velden worden samen met de standaardvelden getoond:

![Aangepast veld van een huishouden](/cf-bestellgruppe.drawio.png)

> Aangepaste velden voor leveranciers worden getoond, maar wat je invoert, wordt niet opgeslagen: [Issue 952](https://github.com/foodcoops/foodsoft/issues/952)
{.is-danger}

## Velden configureren

### De tabel settings openen

De configuratie van de aangepaste velden is opgeslagen in één record in de tabel `settings`.

![De tabel settings](/db-settings.png)

### Het record voor aangepaste velden vinden

Zet het aantal rijen op het maximum en voer `.custom` in bij "Rijen filteren". Er zou dan een record met `var` = `foodcoop.<name>.custom_fields` moeten verschijnen. Verschijnt er niets, ga dan naar pagina 2, 3 ... tot het er staat. Bestaat het niet, dan moet je een nieuw record aanmaken.

![De aangepaste velden vinden](/db-customfields.png)

### Bewerken

Klik op **Bewerken** en wijzig de waarde bij value. Voorbeeld:

![De aangepaste velden bewerken](/db-cf-bearbeiten.png)

### Syntaxis: velden voor verschillende objecten

Zo kun je telkens willekeurig veel velden configureren voor gebruikers, huishoudens, werkgroepen, leveranciers en facturen.

```
--- !ruby/hash:ActiveSupport::HashWithIndifferentAccess
user:
  - name: user_field
    label: Gebruikersveld
ordergroup:
  - name: ordergroup_field
    label: Huishoudensveld
workgroup:
  - name: workgroup_field
    label: Werkgroepsveld
supplier:
  - name: supplier_field
    label: Leveranciersveld
invoice:
  - name: invoice_field
    label: Factuurveld
```

### Syntaxis: verdere opties

Er zijn nog andere handige opties voor velden:

```
--- !ruby/hash:ActiveSupport::HashWithIndifferentAccess
user:
  - name: test_field
    label: Testveld
    hint: Een hint die onder het invoerveld getoond wordt.
    placeholder: 'Hint in het invoerveld'
  - name: text_field
    label: Tekstveld
    as: text
  - name: password_field
    label: Wachtwoordveld
    as: password
  - name: float_number_field
    label: Decimaal getal
    as: float
  - name: date_field
    label: Datumveld
    as: date
    html5: true
```

Dat ziet er zo uit:

![Voorbeelden van aangepaste velden](/cf-beispiel.png)

> Een lijst met mogelijke opties vind je [hier](https://github.com/heartcombo/simple_form#available-input-types-and-defaults-for-each-column-type), maar niet al deze gegevenstypen werken zonder extra moeite (wat je invoert, wordt bijvoorbeeld niet opgeslagen).
De gegevenstypen hierboven zijn met succes getest.
{.is-info}

## Het collectief afschrijven van contributie activeren

```
--- !ruby/hash:ActiveSupport::HashWithIndifferentAccess
ordergroup:
  - name: membership_fee
    label: Contributie
    hint: Als negatief getal invoeren (bijv. -4 of -4,5 of -4.5)
    financial_transaction_source: true
```

Door de laatste regel verschijnt op de pagina `Nieuwe transacties toevoegen` de volgende knop:

![Knop om alle huishoudens met hun contributie toe te voegen](/mb-hinzufuegen.png)

> Die voegt de huishoudens toe en vult meteen de waarde die bij ieder huishouden als contributie opgeslagen is, als bedrag in.
{.is-success}

> Omdat een positief bedrag bij het huishouden bijgeschreven wordt, moet je in dit veld een negatief getal invoeren om contributie te innen. Omdat dat niet voor de hand ligt, is het verstandig om daar met een hint op te wijzen.
{.is-warning}

> Zo kun je de contributie per huishouden apart bepalen - bijvoorbeeld afhankelijk van hoeveel mensen er in een huishouden zitten, of van hun inkomen.
{.is-success}

> Je kunt ook meerdere aangepaste velden als financial_transaction_source definiëren. Er verschijnen dan meerdere van deze knoppen ("Alle huishoudens met ... toevoegen") naast elkaar.
{.is-success}

De aanbevolen werkwijze om contributie met Foodsoft te beheren is dus:
1. Configureer het contributieveld
2. Denk na over de hoogte van de contributie of hoe die berekend wordt, en over de periode waarvoor die geldt
3. Voer de contributie voor ieder huishouden in (let op: dit kan alleen in de administratie, dus niet alle huishoudens kunnen dat zelf doen)
4. [Stel een klasse en type van financiële transacties voor de contributie in](/nl/documentation/admin/finances/accounts) (dat kan ook eerder)
5. Huishoudens vullen hun contributie aan (net als besteltegoed), en kunnen dus zo ver vooruitbetalen als ze willen of alleen voor de volgende inning
6. Een lid int de contributie, bijvoorbeeld iedere maand/ieder kwartaal. Het kan gebeuren dat het "contributietegoed" van huishoudens negatief wordt en dat ze eraan herinnerd moeten worden om weer te betalen.

# Voorbeelden van databasebewerkingen
## Facturen zonder bijlage vinden

Foodcoops met een digitale boekhouding (alle facturen zijn dus digitaal in Foodsoft opgeslagen) zochten een manier om erachter te komen welke facturen geen bijlage hebben, bijvoorbeeld omdat iemand vergeten is die bij het aanmaken van de factuur te uploaden. In Foodsoft zou je iedere factuur apart moeten aanklikken, omdat je in de lijst met facturen niet ziet of er een bijlage is.

Met toegang tot de database (phpMyAdmin) kom je er met een SQL-query achter.

Kies daarvoor jullie Foodsoft uit de lijst met databases en klik dan op het tabblad SQL:
![Het tabblad SQL](/sql-reiter.png)

Kopieer de volgende SQL-query en plak die erin:

```
SELECT i.id, i.number, i.date, i.paid_on, i.amount
FROM   `invoices` i LEFT OUTER JOIN `active_storage_attachments` a
       ON i.id = a.record_id AND a.record_type = 'Invoice'
WHERE  a.record_id IS NULL
ORDER  BY i.id DESC;
```

Geef de query een naam om die in phpMyAdmin op te slaan:
![Een SQL-query opslaan](/sql-abfrage-speichern.png)

Klik op de knop **Starten** om de query uit te voeren.

Je ziet dan een lijst met de facturen zonder bijlage (laatst aangemaakte eerst).

Om een factuur in Foodsoft te vinden, open je daar een willekeurige factuur en vervang je het getal na de laatste `/` door de bijbehorende `id`, bijvoorbeeld:
`.../jullie-foodcoop/finance/invoices/123`

## Financiële links van transacties en facturen deactiveren

Idealiter is iedere Foodsoft-transactie aan een andere transactie gekoppeld, bijvoorbeeld het aanvullen van tegoed aan de banktransactie, of een afschrijving voor een bestelling aan een foodcooptransactie. Als dat niet vanaf het begin gedaan is, zijn er veel transacties die niet gekoppeld zijn. In de keuzelijsten om een financiële link aan te maken, staan ze allemaal zolang er niets aan toegewezen is, en dat zijn er vaak heel erg veel. Om de oude niet meer te tonen, kun je de ID van de financiële link van oudere transacties wijzigen van NULL in -1:

```
UPDATE `financial_transactions` 
SET `financial_link_id`=-1 
WHERE `financial_link_id` IS NULL 
AND `note` LIKE 'Bestelling:%';
```

Dit zet bijvoorbeeld bij alle afgerekende bestellingen die nog niet gekoppeld zijn, de ID van de financiële link op -1 - in eerdere versies van Foodsoft werden de transacties voor het afrekenen van bestellingen nog niet met een financiële link gekoppeld. De notities van deze transacties beginnen met `Bestelling:` als Foodsoft bij het afrekenen van de bestellingen in het Nederlands gebruikt werd.

```
UPDATE `invoices` 
SET `financial_link_id`=-1 
WHERE `financial_link_id` IS NULL 
AND `id`<= 1782;
```

Dit zet bij alle facturen zonder financiële link met een ID <= 1782 de ID van de financiële link op -1. Deze facturen verschijnen dan niet meer als je een factuur aan een financiële link toevoegt.

## Financiële transacties verwijderen

Hiermee verwijder je transacties die tijdelijk aangemaakt zijn omdat het automatisch importeren van de bankgegevens vanaf 2025-09-15 een tijdje niet werkte. In het voorbeeld is als notitie van de transacties steeds de tekst `Import momenteel niet mogelijk ...` gebruikt. De `%` staat voor een willekeurige tekst. Vervang om te testen `DELETE` in de eerste regel door `SELECT *`.

```
DELETE FROM `financial_transactions` 
WHERE note LIKE 'Import momenteel niet mogelijk%' 
AND created_on > '2025-09-15' 
AND financial_link_id IS NULL;
```

> Per ongeluk verwijderde transacties kun je niet makkelijk herstellen - maak het beste van tevoren een back-up van de tabel (exporteren). Het is veiliger om de transacties afzonderlijk in Foodsoft te verwijderen, want dan worden ze niet echt verwijderd: er wordt alleen een tegengestelde transactie aangemaakt.
{.is-warning}

> Het tegoed van de betreffende huishoudens (en daarmee hun beschikbare tegoed) wordt hierdoor niet automatisch bijgewerkt, omdat het als berekende waarde in `groups/account_balance` opgeslagen is en alleen bijgewerkt wordt als er een nieuwe transactie aangemaakt wordt. Een eenvoudige oplossing is dus om voor alle huishoudens (of alle betreffende) in één keer transacties met het bedrag 0 aan te maken. De tegoeden worden dan opnieuw berekend uit alle transacties die er ooit geweest zijn. Daarna kun je deze transacties van € 0 weer verwijderen.
{.is-warning}

## Ongebruikte voorraadartikelen verwijderen
Alle voorraadartikelen "verwijderen" waarvan er 0 op voorraad zijn:

```
UPDATE `articles` 
SET `deleted_at` = '2025-08-12 11:00:00' 
WHERE type="StockArticle"  
AND quantity=0 
AND deleted_at IS NULL;
```
De artikelen worden niet verwijderd. Er wordt alleen een datum ingevoerd in het veld *deleted_at*, zodat de artikelen niet meer in Foodsoft verschijnen. Voer je in plaats van de datum weer NULL in, dan is het artikel weer zichtbaar. Hetzelfde gebeurt als je een artikel in Foodsoft verwijdert: het staat nog steeds in de database.

## De status van bestellingen wijzigen

Betekenis van het veld *state* in de tabel *orders*:
- `open`: er kan besteld worden
- `finished`: er kan niet meer besteld worden, maar de bestelling is nog niet afgerekend
- `received`: hetzelfde, maar de bestelling is ontvangen
- `closed`: de bestelling is afgerekend

> Let op: de namen in de database verschillen van die in de gebruikersinterface van Foodsoft: een bestelling die in Foodsoft *gesloten* is, is in de database `finished`, en een bestelling die in Foodsoft *afgerekend* is, is in de database `closed`.
{.is-warning}

> Als je de status van een bestelling in de database wijzigt, worden de acties die in Foodsoft bij die wijziging plaatsvinden, niet uitgevoerd of ongedaan gemaakt. Bijvoorbeeld: als een bestelling die al gesloten en naar de leverancier gestuurd is, weer geopend en daarna weer gesloten wordt, bevat die ook wat al bij de leverancier besteld is; als de status in de database van `open` in `finished` gewijzigd wordt, wordt de bestelling niet automatisch verstuurd; als een bestelling al afgerekend is, worden de bijbehorende financiële transacties niet automatisch ongedaan gemaakt als de status van `closed` in `finished` gewijzigd wordt (dat moet je met de hand doen als je dat wilt); als de status van een bestelling van `finished` in `closed` gewijzigd wordt, worden de bijbehorende financiële transacties niet uitgevoerd, anders dan bij het afrekenen in Foodsoft.
{.is-warning}

Voorbeeld: de status van de bestellingen tot en met ID 999 van *gesloten* in *afgerekend* wijzigen (zonder de bijbehorende transacties uit te voeren):
```
UPDATE `orders` 
SET state = 'closed' 
WHERE id <= 999; 
```

Voorbeeld: de status van de bestellingen met bepaalde ID's van *afgerekend* weer in *gesloten* wijzigen (zonder de bijbehorende transacties ongedaan te maken):
```
UPDATE `orders` 
SET state = 'finished' 
WHERE id IN (1775, 1781, 1801, 1811, 1805, 1816, 1821, 1828, 1825, 1832); 
```
