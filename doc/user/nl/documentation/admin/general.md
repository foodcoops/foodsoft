---
title: Overzicht
description: Overzicht van de functies en gebruiksmogelijkheden van Foodsoft
---

# Inleiding
Dit deel van de documentatie beschrijft de functies van Foodsoft die je nodig hebt om Foodsoft in te richten en te beheren. Deze functies zijn alleen beschikbaar voor Foodsoft-gebruikers met de juiste rechten (zie [Gebruikers beheren](/nl/documentation/admin/users)).

De functies van Foodsoft worden voortdurend uitgebreid, dus een nieuwe functie is hier misschien nog niet beschreven. Draag dan zelf iets bij door een beschrijving toe te voegen, of in ieder geval een kop op de juiste plaats.

# Overzicht van de functies - wat Foodsoft allemaal kan

## Typische processen in een foodcoop en hoe Foodsoft daarbij helpt

Zo zou een typische week eruit kunnen zien in een foodcoop die wekelijks bestelt:

1. Zaterdag:
   Een lid maakt **bestellingen aan in Foodsoft**, open van zaterdag tot woensdag, en **stuurt met Foodsoft een bericht aan iedereen** om dat te laten weten.
2. Zaterdag tot woensdag:
   De leden bestellen of wijzigen hun **bestellingen in Foodsoft**. Daarvoor moeten ze van tevoren hun tegoed aangevuld hebben, en ze kunnen maar bestellen tot het op is. Het tegoed wordt eerst nog niet aangeroerd, maar alleen "gereserveerd". Foodsoft toont dit als "beschikbaar tegoed".
3. Woensdag:
   De bestellingen worden bevroren, de leden kunnen ze niet meer wijzigen, en **Foodsoft stuurt lijsten van de bestellingen** (waarop alleen het totale aantal per artikel voor de hele foodcoop staat) **naar de leveranciers**.
4. Donderdag:
   Een lid maakt **met de functie "Ophaaldagen" bestellijsten in Foodsoft**, één per huishouden en één per artikel, print ze en legt ze in de opslagruimte.
5. Donderdag tot vrijdag:
   De leveranciers leveren de bestelde artikelen in de opslagruimte. Een lid neemt de bestellingen **in Foodsoft** in ontvangst en noteert **verschillen tussen bestelling en levering**.
6. Vrijdag = **ophaaldag**:
   De leden halen hun artikelen op in de opslagruimte. De geprinte bestellijsten helpen hen om hun artikelen bij elkaar te zoeken. In de opslagruimte liggen papieren lijsten waarop de leden het statiegeld van teruggebrachte lege verpakkingen noteren, verschillen tussen wat ze besteld en gekregen hebben, en het werkelijke gewicht of de werkelijke prijs van artikelen met een wisselend gewicht. In plaats van op papieren lijsten kunnen de leden dit ook met [zelfbediening](/nl/documentation/usage/order#zelfbediening) rechtstreeks in Foodsoft invoeren, als dat in de [configuratie](/nl/documentation/admin/settings) geactiveerd is.

Tegelijkertijd gebeurt ook het volgende:

1. **Leden vullen hun Foodsoft-tegoed aan** door geld over te maken naar de bankrekening van de foodcoop, met een betalingsreferentie die ze in Foodsoft gemaakt hebben.
2. Een lid met online toegang tot de bankrekening importeert regelmatig de **transacties van de bankrekening in Foodsoft**, bijvoorbeeld één keer per dag op doordeweekse ochtenden en/of als de bankapp een nieuwe betaling meldt. Dankzij de betalingsreferenties worden de overschrijvingen van de leden automatisch bij hun Foodsoft-tegoed bijgeschreven.
3. Een lid neemt de papieren lijsten uit de opslagruimte over in Foodsoft (niet nodig bij zelfbediening): statiegeld bij de leden bijschrijven, bestellingen aanpassen aan de werkelijk ontvangen hoeveelheden, en verschillen bij artikelen met variabele kosten bijschrijven of afschrijven.
4. Leveranciers sturen de foodcoop facturen bij hun leveringen, per post of per e-mail. Leden voeren deze **facturen in Foodsoft** in, controleren of de bedragen die voor de bestellingen van het tegoed van de leden afgetrokken zijn, overeenkomen met de facturen, en geven ze in Foodsoft vrij voor betaling (mits ook punt 2 gedaan is).
5. Een lid met toegang tot het internetbankieren van de foodcoop **betaalt vrijgegeven facturen** door ze in Foodsoft te kiezen uit de lijst met onbetaalde facturen en de transacties in de bankapp goed te keuren.
6. Een lid **rekent in Foodsoft gesloten bestellingen af** waarvoor al een factuur ingevoerd en betaald is. Het tegoed dat tot dan toe alleen voor de bestellingen gereserveerd was, wordt nu definitief bij de leden afgeschreven en verschijnt in hun **rekeningafschrift in Foodsoft**.
7. Eén keer per maand schrijft een lid met **Foodsoft** de **contributie** af van het tegoed van de leden.
8. Leden kunnen met elkaar communiceren via **berichten in Foodsoft**, die ze per e-mail ontvangen. Ze kunnen besluiten nemen met **peilingen**. **Taken** worden in Foodsoft aangekondigd, en leden melden zich ervoor aan.

## Manieren om Foodsoft te gebruiken

Er zijn veel manieren om Foodsoft te gebruiken, afhankelijk van welke functies je wel en niet gebruikt. Om je te helpen Foodsoft in ieder geval goed in te richten en te gebruiken, hebben we hieronder geprobeerd om typische manieren op een rij te zetten.

|                     |   |   |   |   |
| ------------------- | - | - | - | - |
| Functie / optie     | 1 | 2 | 3 | 4 |
| Bestellen           | x | x | x | x |
| Tegoed              |   | x | x | x |
| Facturen            |   |   | x | x |
| Bankkoppeling       |   |   |   | x |

### Optie 1: alleen bestellen

Ook als je Foodsoft alleen gebruikt om te bestellen, moet je je bestellingen beslist ook afrekenen (zie [Een bestelling afrekenen](/nl/documentation/admin/orders#een-bestelling-afrekenen)). Zo weet Foodsoft dat de bestelling voortaan alleen nog historisch van belang is. Anders blijft die zowel onder "Ophaaldagen" als in het beheer van bestellingen staan. Op een gegeven moment worden die pagina's dan zo lang dat het eeuwen duurt om ze te laden.

Gebruik je Foodsoft niet voor je financiën, dan kun je het beste

- onder *Administratie \> Instellingen \> Financiën* de optie *Leden handmatig afrekenen* activeren. Er zijn dan geen transacties op de rekeningen als je bestellingen afrekent.
- Als je daarnaast *Minimum tegoed* op bijvoorbeeld *-1000* zet, hoef je niemand "starttegoed" te geven.

### Optie 2: bestellingen en tegoed, geen facturen

Bij het afrekenen van bestellingen wordt het bijbehorende tegoed van de Foodsoft-rekeningen van de leden afgetrokken. Daarvoor moet je ook een factuur aanmaken. Het idee is om in Foodsoft een digitale kopie van de factuur van de leverancier te maken. Dat klinkt misschien als wat extra werk, maar het geeft je foodcoop een beter overzicht en maakt het makkelijker om het werk te verdelen. Wil je toch geen "echte" facturen aanmaken, dan moet je in ieder geval een pseudofactuur aanmaken om bestellingen te kunnen afrekenen. Die moet:

- aan de bestelling toegewezen zijn
- het bedrag van de bestelling als factuurbedrag hebben
- als betaald gemarkeerd zijn door een datum in het bijbehorende veld in te voeren

### Optie 3: geen bankkoppeling

- Neem tegoed handmatig over van het internetbankieren in Foodsoft
- Markeer facturen met de hand als betaald

### Optie 4: alles gebruiken

Zoals beschreven onder *Overzicht van de functies*.

### Optionele functies

Sommige van de volgende functies kun je ook uitschakelen als je ze niet nodig hebt, zodat ze helemaal niet te zien zijn:

* Berichten
* Taken en appelpuntensysteem
* Peilingen
* Zelfbediening bij het ophalen
* Wiki
* Documenten

# Menu's voor het beheer

Met beheerrechten heeft het Foodsoft-menu meer onderdelen dan met de standaardrechten (zie [Gebruikers beheren](/nl/documentation/admin/users)):

![Menu's voor het beheer](/uploads-nl/admin-general-menues-admin.png)

| Menu                | Submenu   | [Recht(en)](/nl/documentation/admin/users) |
| ------------------- | --------- | --------------- |
| Bestellingen | [Beheer bestellingen](/nl/documentation/admin/orders) | Bestellingen |
| Producten | [Leveranciers/producten](/nl/documentation/admin/suppliers) | Leveranciers, Artikelen |
| Producten | [Voorraad](/nl/documentation/admin/storage) | Leveranciers, Artikelen |
| Producten | [Categoriën](/nl/documentation/admin/suppliers) | Artikelen |
| Producten | [Artikeleenheden](/nl/documentation/admin/article-units) | Artikelen |
| Financiën | Overzicht | Financiën |
| Financiën | [Bankrekeningen](/nl/documentation/admin/finances/bank-accounts) | Financiën |
| Financiën | [Ledenbetalingen](/nl/documentation/admin/finances/accounts)| Financiën |
| Financiën | [Bestellingen afrekenen](/nl/documentation/admin/orders) | Financiën |
| Financiën | [Facturen](/nl/documentation/admin/finances) | Financiën |
| Administratie | [Gebruikers, Huishoudens, Werkgroepen, Berichtengroepen](/nl/documentation/admin/users) | Admin |
| Administratie | [Instellingen](/nl/documentation/admin/settings) | Admin |

# Foodsoft inrichten

Begin je net met een nieuwe foodcoop, dan kun je Foodsoft eerst uitproberen in de [demo-installatie](/nl/documentation/admin/foodsoft-demo). Weet je zeker dat je Foodsoft wilt gebruiken, dan zijn de volgende stappen nodig of aan te raden:

## Noodzakelijke stappen

1. Een Foodsoft-installatie op een webserver installeren of activeren
     - [Een bestaande server gebruiken](/nl/documentation/admin/request-foodsoftinstance) waarop Foodsoft al geïnstalleerd is
     - Op je eigen webserver: [Foodsoft installeren/inrichten](/nl/documentation/development/first-steps)
1. [Algemene instellingen](/nl/documentation/admin/settings)
1. [Gebruikers beheren](/nl/documentation/admin/users): gebruikers en huishoudens aanmaken, werkgroepen en rechten inrichten
1. [Leveranciers, artikelen en categorieën aanmaken](/nl/documentation/admin/suppliers)

## Optionele stappen

- [Documenten, informatie en handleidingen voor foodcoopleden maken](/nl/documentation/usage/sharedocuments)
- [Een bankrekening aan Foodsoft koppelen](/nl/documentation/admin/finances/bank-accounts)
- ...

# Foodsoft gebruiken

- [Gebruikers en huishoudens aanmaken](/nl/documentation/admin/users)
- [Leveranciers en artikelen aanmaken](/nl/documentation/admin/suppliers)
- [Artikeleenheden](/nl/documentation/admin/article-units)
- [Leveranciers delen met andere foodcoops](/nl/documentation/admin/shared-suppliers)
- [Een voorraad inrichten](/nl/documentation/admin/storage)
- [Bestellingen aanmaken](/nl/documentation/admin/orders)
- [Ledenrekeningen voor tegoed](/nl/documentation/admin/finances/accounts)
- [Facturen aanmaken](/nl/documentation/admin/finances/invoices)
{.links-list}

## Algemene tips

- [Foodsoft-demo-installaties](/nl/documentation/admin/foodsoft-demo) Hier kun je Foodsoft testen en dingen uitproberen zonder iets kapot te maken in je eigen Foodsoft
- [Begrippenlijst](/nl/documentation/admin/terms-definitions) Sommige begrippen hebben in Foodsoft een speciale of zelfs meerdere betekenissen
- [Bruto, netto en btw](/nl/documentation/admin/finances/value-added-tax) Hoe een foodcoop met btw om moet gaan, en hoe je btw in Foodsoft verwerkt
- [Foodsoft-lijsten](/nl/documentation/admin/lists) Algemene informatie over lijsten in Foodsoft (artikelen, bestellingen, facturen, ...), die snel wat onoverzichtelijk kunnen worden
- [Databasetoegang via phpMyAdmin](/nl/documentation/admin/datenbank) Wijzigingen doorvoeren waarvoor nog geen gebruikersinterface bestaat, of veel wijzigingen tegelijk
{.links-list}
