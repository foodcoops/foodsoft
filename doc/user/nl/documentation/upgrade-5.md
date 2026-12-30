---
title: Overstappen op Foodsoft 5
description: Wat er met Foodsoft 5 verandert, en wat je voor en na de upgrade moet doen
---

Deze pagina is bedoeld voor foodcoops die tot nu toe Foodsoft 4.9 gebruikt hebben. Hij bestaat uit drie delen:

- [Voor leden](#voor-leden): wat er anders is bij het bestellen en ophalen
- [Voor beheerders](#voor-beheerders): wat je moet voorbereiden en wat je daarna moet omzetten
- [Voor serverbeheerders](#voor-serverbeheerders): waar je bij de installatie van de nieuwe versie op moet letten

# Voor leden

Bestellingen, tegoed, berichten en je login blijven behouden. Je logt in zoals altijd.

- **Nieuw uiterlijk**: Foodsoft ziet er iets anders uit. Maar bijna alle menu-items staan waar ze stonden.
- **Hoeveelheden intypen**: Bij het [bestellen](/nl/documentation/usage/order#bestellingen-bewerken) kun je de hoeveelheid direct in het veld typen, in plaats van vaak op + te klikken.
- **Deelhoeveelheden**: Van sommige artikelen kun je ook hoeveelheden zoals 0,5 kg bestellen.
- **Omrekenen**: Een knop naast de hoeveelheid [rekent eenheden om](/nl/documentation/usage/order#hoeveelheden-omrekenen), bijvoorbeeld van kilogram naar stuks.
- **Tolerantie**: Het veld is er nu alleen nog bij artikelen waarvoor de [tolerantie](/nl/tutorials/toleranz) van belang is.
- **Zelfbediening**: Als je foodcoop dat wil, voer je bij het ophalen zelf in [wat je meegenomen hebt](/nl/documentation/usage/order#zelfbediening).

> Let bij je eerste bestellingen op de kolom *Eenheid*. Als je foodcoop een artikel omgezet heeft, kan een hoeveelheid van 1 iets anders betekenen dan voorheen, bijvoorbeeld 1 kg in plaats van 500 g.
{.is-warning}

# Voor beheerders

## Wat er verandert

| Onderdeel | Voorheen | Foodsoft 5 | Meer informatie |
| --- | --- | --- | --- |
| **Artikelen** | Eenheid als vrije tekst en colligrootte | Aparte eenheden voor leverancier, leden, afrekening en prijs | [Artikeleenheden](/nl/documentation/admin/article-units) |
| **Ontvangen** | Aantal colli | Hoeveelheid in de eenheid waarin afgerekend wordt, bijvoorbeeld flessen of kilogram | [Bestellingen ontvangen](/nl/documentation/admin/orders#bestellingen-ontvangen) |
| **Artikelen wijzigen** | Wijzigingen werken ook door in oude bestellingen | Afgerekende bestellingen blijven zoals ze waren | [Artikelen bijwerken](/nl/documentation/admin/suppliers#artikelen-bijwerken) |
| **Artikelen uploaden** | Spreadsheet met de oude kolommen | Spreadsheet met nieuwe kolommen, oude bestanden passen niet meer | [Artikelen importeren](/nl/documentation/admin/suppliers#artikelen-importeren) |
| **Artikelen samen bijhouden** | apart programma `sharedlists` | Leveranciers direct tussen Foodsofts delen | [Leveranciers delen](/nl/documentation/admin/shared-suppliers) |
| **Verschillen bij het ophalen** | op papier, daarna in Foodsoft overgenomen | desgewenst door de leden zelf | [Zelfbediening](/nl/documentation/usage/order#zelfbediening) |

> Bij het *ontvangen* gaat het het snelst mis: als er 2 kratten met elk 6 flessen aankomen, voer je nu **12** in en niet meer 2. Vertel dit aan iedereen in je foodcoop die bestellingen ontvangt.
{.is-danger}

## Voor de upgrade

1. Spreek met de beheerders van je server een moment af waarop er zo min mogelijk bestellingen lopen.
2. Ontvang geleverde bestellingen en [reken ze af](/nl/documentation/admin/orders#een-bestelling-afrekenen), voor zover mogelijk.
3. Exporteer je artikellijsten, zodat je prijzen en eenheden later kunt vergelijken.
4. Kopieer de inhoud van *Aangepaste CSS* en *Voettekst* uit *Administratie > Instellingen > Layout*, als je daar iets ingevuld hebt.
5. Informeer je leden. Je kunt naar het [deel voor leden](#voor-leden) linken.

## Na de upgrade

### Meteen

1. Open een bestelling en vergelijk een paar artikelen en prijzen met de geëxporteerde lijsten. In de artikellijst geldt de prijs nu voor het hele collo, bijvoorbeeld € 15 voor 10 × 500 g in plaats van € 1,50.
2. Controleer of alle pagina's er goed uitzien als je eigen CSS of JavaScript gebruikt. Door het nieuwe uiterlijk passen die misschien niet meer. Nieuwe versies van de voorbeelden staan op de pagina over [JavaScripts](/nl/documentation/admin/setting-javascripts).
3. Bekijk de nieuwe [instellingen](/nl/documentation/admin/settings) en beslis of je de zelfbediening wilt gebruiken.

### Op je gemak: artikelen omzetten

Oude artikelen blijven werken. Maar om ze door Foodsoft te laten omrekenen, moet je ze omzetten naar de nieuwe eenheden. Dat kan per leverancier, dus je hoeft niet alles in één keer te doen:

1. Begin met een kleine leverancier waarvoor op dat moment geen bestelling loopt. Wijzigingen aan artikelen gelden ook voor lopende bestellingen.
2. Volg de uitleg bij [Oude artikelen omzetten](/nl/documentation/admin/article-units#oude-artikelen-omzetten).
3. Controleer daarna de prijzen.
4. Maak een bestelling aan en bekijk die vanuit het oogpunt van een lid.

> De assistent rekent de prijzen niet om. Als `500 g` de eenheid *kilogram* wordt, klopt de prijs daarna niet meer.
{.is-danger}

### Indien nodig

- **Spreadsheets om te uploaden**: Exporteer de artikelen één keer opnieuw en gebruik dat bestand als sjabloon.
- **`sharedlists`**: Deze koppeling bestaat niet meer, en ook het importeren van artikellijsten per e-mail niet. Je artikelen blijven behouden. Om ze samen te blijven bijhouden, [deel je de leverancier](/nl/documentation/admin/shared-suppliers) in een van de Foodsofts en voer je de link in de andere in.
- **Bankrekening**: Afhankelijk van je bank kan Foodsoft via een betalingsdienst transacties ophalen en facturen betalen, zie [Bankrekening](/nl/documentation/admin/finances/bank-accounts).

# Voor serverbeheerders

## Voor de update

1. **Maak een back-up van de database en de geüploade bestanden.** De update verbouwt de tabellen met artikelen. Deze back-up is de veilige weg terug naar Foodsoft 4.
2. Probeer de update eerst uit met een kopie van de database. Bij veel artikelen en bestellingen kan het langer duren.
3. Controleer `attachment_retention_days` in `config/app_config.yml` (zie hieronder).
4. Laat de foodcoops op je server weten wanneer je de upgrade uitvoert, en wijs ze op het [deel voor beheerders](#voor-beheerders).

> Door een fout in de meegeleverde cronjob werd de instelling `attachment_retention_days` in Foodsoft 4.9 niet toegepast. Nu werkt hij wel. Als hij ingesteld is, worden **alle** oudere bestanden verwijderd: bijlagen van facturen, berichten en gebruikers, en ook de bestanden onder *Foodcoop > Documenten*. Verwijder de instelling als je dat niet wilt.
{.is-danger}

## De update uitvoeren

1. Stop de webserver, workers en cronjobs.
2. Installeer de nieuwe versie. Met [Docker](https://github.com/foodcoops/foodsoft/blob/master/doc/SETUP_PRODUCTION.md) bevat de image alles wat je nodig hebt. Zonder Docker heb je Ruby 3.4 nodig en moet je daarna `bundle install` en `rake assets:precompile` uitvoeren.
3. Werk de database bij met `bundle exec rake db:migrate`. Bij meerdere foodcoops op één server: `bundle exec rake multicoops:run TASK=db:migrate`
4. Werk de cronjobs bij (zie hieronder) en start alles weer.

## Cronjobs

Met Docker worden de cronjobs automatisch aangepast. Maak ze anders opnieuw aan met `bundle exec whenever`. Nieuw zijn:

| Taak | Wanneer | Waarvoor |
| --- | --- | --- |
| `foodsoft:remote_sync_suppliers` | dagelijks | [Leveranciers synchroniseren](/nl/documentation/admin/shared-suppliers#dagelijks-synchroniseren) |
| `foodsoft:prune_bank_gateway_callbacks` | wekelijks | oude gegevens van de bankkoppeling opruimen |

## Configuratie

- `shared_lists`: Deze regel heeft geen effect meer en kan weg. Het programma `sharedlists` is niet meer nodig.
- `shared_supplier_article_sync_limit`: Deze instelling geldt nu voor [gedeelde leveranciers](/nl/documentation/admin/shared-suppliers). Als hij niet ingesteld is, kunnen er maximaal 200 artikelen in één keer geïmporteerd worden.
- `discourse_redirect_hosts`: Alleen nodig als leden via Foodsoft op meerdere Discourse-forums inloggen. Vul daar de adressen van de extra forums in. Zie het [README-bestand van de plugin](https://github.com/foodcoops/foodsoft/blob/master/plugins/discourse/README.md) voor details.

## Eigen programma's en databasequery's

- **Database**: De tabel `article_prices` heet nu `article_versions`. Hij bevat ook de naam, eenheid, categorie en andere velden die eerst in `articles` stonden. Pas eigen query's aan.
- **API**: Versie 1 bestaat nog. De nieuwe eenheden zijn er alleen in [versie 2](/nl/documentation/development/first-steps#api).
- **Eigen plugins**: Test ze met Rails 7.2 en Bootstrap 3.
