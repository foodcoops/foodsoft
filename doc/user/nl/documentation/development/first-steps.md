---
title: Eerste stappen
description: Foodsoft installeren en ontwikkelen
---

Foodsoft is vrij beschikbare software, geschreven in de programmeertaal Ruby en gebaseerd op Rails. De broncode is openbaar beschikbaar op het webplatform GitHub.

# GitHub-repository's

Op dit platform kun je
- Foodsoft downloaden om
  - het lokaal op je computer te installeren, om het daar uit te proberen of om de broncode te wijzigen en je wijzigingen te testen
  - het op een webserver te installeren, om het beschikbaar te maken voor de leden van je foodcoop
- issues aanmaken als je fouten hebt gevonden of nieuwe functies zou willen, en ook issues van anderen bekijken en er een reactie bij schrijven (bijvoorbeeld in de trant van: ja, dit is voor mij ook relevant)
- broncode uploaden die je hebt gewijzigd of geschreven, als voorstel voor wijzigingen en uitbreidingen (pull requests). Hopelijk stemmen de anderen ermee in, zodat ze worden overgenomen ("committed") en officieel deel van Foodsoft worden

De volgende links leiden naar de GitHub-repository's:
- https://github.com/foodcoops/foodsoft – de hoofdversie van Foodsoft. Zodra je je registreert en zelf wijzigingen maakt, maak je voor je wijzigingen het best een fork aan, die dan beschikbaar is op https://github.com/JOUW_GITHUB_GEBRUIKERSNAAM/foodsoft.
   - Documentatie over het ontwikkelen van Foodsoft: https://github.com/foodcoops/foodsoft/tree/master/doc
- https://github.com/bankproxy/bankproxy – zelfstandig programma voor de [koppeling met de bank](/nl/documentation/admin/finances/bank-accounts)

# Foodsoft installeren

## Handleidingen op GitHub

> De installatie met [Docker](https://nl.wikipedia.org/wiki/Docker_(software)) vraagt minder stappen en minder voorkennis en is daarom eenvoudiger dan de handmatige installatie.
{.is-info}

- [Foodsoft handmatig installeren](https://github.com/foodcoops/foodsoft/blob/master/doc/SETUP_DEVELOPMENT.md)
- [Foodsoft installeren met Docker](https://github.com/foodcoops/foodsoft/blob/master/doc/SETUP_DEVELOPMENT_DOCKER.md)
{.links-list}

## Aanvullende opmerkingen over de installatie

- Als een stap niet werkt, probeer dan de computer opnieuw op te starten, bijvoorbeeld na het installeren van de Docker-software.
- Voer voor het downloaden van je Foodsoft-branch *Fetch Upstream > Fetch and Merge* uit om alle bestanden van je branch bij te werken. Verouderde bestanden kunnen tot fouten bij de installatie leiden.
- Download je branch van Foodsoft met `git clone https://github.com/JOUW_GEBRUIKERSNAAM/foodsoft.git`. In de huidige map wordt dan een map `foodsoft` aangemaakt met alle benodigde bestanden.
- Als het met je branch niet lukt, kun je ook de Foodsoft-master als ZIP-bestand downloaden en uitpakken. Je kunt lokale wijzigingen in de code dan alleen niet meer zo eenvoudig naar GitHub uploaden.
- Ga na het downloaden en voor het installeren van Foodsoft (handmatig of met Docker) naar de map: `cd foodsoft` of `cd foodsoft-master`
- De database van een foodcoop laden in plaats van de testdatabase, voordat je Foodsoft start:
  - Handmatige installatie: *... graag aanvullen ...*
  - Docker: `docker-compose -f docker-compose-dev.yml run mariadb  mariadb --host=mariadb --password=secret --execute="DROP DATABASE development; CREATE DATABASE development" development < foodsoft_fcname.sql` (nog niet getest, zie hieronder voor meer informatie over het importeren van de database)
- Foodsoft starten:
  - handmatige installatie:  `bundle exec rails s`
  - Docker: `docker-compose -f docker-compose-dev.yml up`
  - Webbrowser: open in beide gevallen de URL `http://localhost:3000/`, gebruiker: admin, wachtwoord: secret

## Een database importeren

Als je een kopie van jullie Foodsoft-database hebt als bestand `database.sql`, kun je die in je lokale installatie importeren:

### Handmatige Foodsoft-installatie
Nadat je Foodsoft handmatig hebt geïnstalleerd, en als je een MySQL-database gebruikt:
`mysql -u root -p foodsoft_development < database.sql`

### Foodsoft-installatie met Docker
Zowel phpMyAdmin als het rechtstreeks aanroepen van mysql heeft moeite met het rechtstreeks importeren van de Foodsoft-database als die vrij groot is (en dat is ze al snel; voorbeeld waarbij het niet lukte: de volledige export is een SQL-bestand van 510 MB).

> Een mogelijkheid zou zijn om de limieten in de Docker-omgeving te verhogen, maar daarvoor is vrij veel kennis nodig. Het invoegen van zulke regels in `docker-compose-dev.yml` (regel 7 en 8 in het voorbeeld hieronder) leidt tot een foutmelding bij het herstarten van de Docker-omgeving, en kan ertoe leiden dat de hele Docker-omgeving niet meer werkt!
{.is-warning}

```
  phpmyadmin:
  image: phpmyadmin/phpmyadmin
  environment:
    - PMA_HOST=mariadb
    - PMA_USER=root
    - PMA_PASSWORD=secret
    - UPLOAD_LIMIT=900M
    - MEMORY_LIMIT=1G
```

We raden daarom aan om alleen de tabellen te exporteren die je echt nodig hebt, zoals hieronder beschreven, en vooral grote tabellen weg te laten. In het voorbeeld werd het SQL-bestand daardoor verkleind van 510 naar ongeveer 50 MB.

- De MySQL-database van Foodsoft exporteren: ga in phpMyAdmin naar de [database van de foodcoop](/nl/documentation/admin/datenbank) *foodcoop_...* en exporteer die met de opties:
  - Exportmethode: Aangepast
  - Export in een transactie plaatsen
  - Controle van vreemde sleutels uitschakelen (?)
  - Tabellen: haal bij grote tabellen het vinkje bij *Data* weg; hier staan ze met hun aandeel in de gegevens in de installatie van een voorbeeldfoodcoop (de cursieve zijn essentieel voor het bestellen, dus die kun je beter niet weglaten). De benodigde ruimte kan bij het exporteren nog veranderen, omdat binaire gegevens als ASCII-tekens worden gecodeerd:
    - documents : 50 %
    - messages : 9 %
    - message_recipients : 6 %
    - *order_articles* : 6 %
    - *group_order_articles* : 6 %
    - action_text_rich_texts : 4 %
    - page_versions : 3 %
    - *financial_transactions* : 3 %
    - *group_order_article_quantities* : 3 %
    - *group_orders* : 2 %
    - *stock_changes* : 1 %
    - mail_delivery_status : 1 %
    - *articles* : 1 %
    - oauth_access_grants : 1 %
    - *article_versions* : 1 % (vóór Foodsoft 5: *article_prices*)
    - *orders* : 1 %
    - pages : 1 %
  - Je kunt ook tabellen uitvinken die je niet nodig hebt, bijvoorbeeld als ze problemen geven bij het importeren. Je kunt losse tabellen ook later nog laden. In het voorbeeld lukte het door de gegevens van de tabellen *documents, messages en message_recipients* weg te laten: documents vanwege de grote hoeveelheid gegevens, messages omdat er problemen waren met de geïmporteerde gegevens.

  - Bestandsnaam bijvoorbeeld `foodsoft_fcname.sql`
- Start de lokale Foodsoft-installatie en kopieer uit de regel
  `Starting 018f6f520723_foodsoft_mariadb_1         ... done`
  de naam van de MariaDB-Docker-instantie, hier: `018f6f520723_foodsoft_mariadb_1`
- Open phpMyAdmin van de lokale installatie in de webbrowser met de URL [localhost:2080](http://localhost:2080)
  - Hernoem de database *development* naar *development_original*
  - Maak een nieuwe lege database aan met de naam *development*
- Voer het volgende in een tweede terminal in (stop de draaiende Docker-instantie in de eerste terminal niet), met na `-i` de naam van de Docker-instantie van zojuist:
  `docker exec -i 018f6f520723_foodsoft_mariadb_1 mysql -uroot -psecret development < foodsoft_fcname.sql`

### De instellingen aanpassen
De Foodsoft-instellingen in de tabel *settings* worden bij het importeren niet overgenomen, omdat de namen van de instellingen (settings > var) de naam van de foodcoop bevatten, terwijl de lokale installatie "f" als naam van de foodcoop gebruikt. In de lokale database kun je dit in phpMyAdmin aanpassen met het volgende SQL-commando, hier voor de voorbeeldfoodcoop *example*:

```
UPDATE settings
SET var = REPLACE(var, 'foodcoop.example.', 'foodcoop.f.')
WHERE var LIKE 'foodcoop.example.%';
```

> De naam van de foodcoop komt twee keer voor (regel 2 en 3) en moet op beide plaatsen door de juiste naam worden vervangen!
{.is-warning}

# Ruby on Rails
Algemene inleidingen tot het Ruby-framework voor webapplicaties (Engels):
- https://www.tutorialspoint.com/ruby-on-rails/rails-introduction.htm
- Ruby in 20 minuten: https://www.ruby-lang.org/en/documentation/quickstart/

# Gebruikte hulpmiddelen

- Met **Ransack** kun je zowel eenvoudige als uitgebreide zoekformulieren voor je Ruby on Rails-applicatie maken: https://github.com/activerecord-hackery/ransack/blob/master/README.md
- **Simple Form** wil zo flexibel mogelijk zijn en helpt je met krachtige onderdelen om je formulieren te maken: https://github.com/heartcombo/simple_form

# Gegevensstructuur van Foodsoft

https://github.com/foodcoop-adam/foodcoop-adam.github.io/blob/developer-docs/design_diagrams/201404-generated_erd_v3.pdf

> Foodsoft is gebaseerd op een database met > 50 tabellen. De structuur van deze database is grotendeels niet in de programmacode vastgelegd. Je moet de code en de database dus altijd samen lezen om alle beschikbare gegevens en hun namen te kennen.
{.is-info}

# Bestandsstructuur van Foodsoft

https://github.com/foodcoops/foodsoft/

Waar vind je wat in de code?

## app/models/
Voorschriften voor de database: app/models/...
- Limieten voor het aantal tekens in invoervelden
- Validatie van invoer: bijvoorbeeld uniek (een naam mag maar één keer voorkomen, bijvoorbeeld bij artikelnamen)

## app/views/
Hier worden de afzonderlijke webpagina's van Foodsoft gedefinieerd in .haml-bestanden. Zo vind je de Foodsoft-pagina `https://foodsoft.example.org/fc-name/finance/balancing` in app/views/finance/balancing. Om de inhoud van de pagina's op te bouwen, gebruiken deze bestanden gegevens uit de database en Foodsoft-methoden (functies). Vaak is dit een goed beginpunt om code te vinden.

## app/controllers/
Hier worden gegevens verwerkt. Zo bevat /app/controllers/orders_controller.rb methoden voor het sluiten van bestellingen (finish) en het versturen naar de leverancier (send_result_to_supplier).

## config/
Teksten van de Nederlandse versie van Foodsoft: te bewerken in `config/locales/nl.yml`

> Dit is maar een deel, vul het gerust aan!
{.is-danger}

# API

Via de API kunnen externe programma's verbinding maken met Foodsoft om gegevens uit te wisselen of handelingen in Foodsoft uit te voeren.

Er zijn twee versies: gebruik voor nieuwe programma's **versie 2**, want alleen die kent de [eenheden](/nl/documentation/admin/article-units) van Foodsoft 5. Versie 1 blijft beschikbaar voor bestaande programma's.

Een beschrijving van alle functies van beide versies vind je in elke Foodsoft-installatie onder `/api-docs`:
- `https://foodsoft.example.org/api-docs`
- http://localhost:3000/api-docs (voer eerst eenmalig `RAILS_ENV=test bundle exec rails rswag` uit om de beschrijving te genereren)

Beschrijving van de zoekparameters (query strings):
https://github.com/activerecord-hackery/ransack

OAuth2-toegang tot Foodsoft instellen:
- `https://foodsoft.example.org/...foodcoop.../oauth/applications`
- http://localhost:3000/f/oauth/applications

## Voorbeeldcode

> Volgt zodra die beschikbaar is ...
{.is-danger}
