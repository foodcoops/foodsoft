---
title: Facturen
description: >-
  Facturen van leveranciers digitaal opslaan, aan bestellingen koppelen en
  als betaald markeren
---

Met de functie "Factuur" kun je facturen van producenten in Foodsoft overnemen (je maakt als het ware een digitale kopie van de factuur) en aan de bijbehorende leveringen en bestellingen koppelen. Zo kun je
- de factuurgegevens digitaal in Foodsoft verzamelen en altijd nakijken (in plaats van of naast een map met papieren facturen)
- vergelijken of het bedrag dat van de rekeningen van de huishoudens afgetrokken is, gelijk is aan het bedrag van de factuur - alleen zo klopt de balans precies;
- het verwerken van facturen over verschillende mensen verdelen, in de stappen *factuurgegevens invoeren* en *de factuur betalen*.

De facturen van de producenten kunnen op papier of digitaal zijn, als pdf of jpg. In Foodsoft staan facturen eerst in de lijst met *onbetaalde facturen*. Ze worden als betaald gemarkeerd zodra er een bijbehorende uitgaande betaling op de bankrekening van de foodcoop is, als de [bankrekening aan Foodsoft gekoppeld is](/nl/documentation/admin/finances/bank-accounts). Zo kunnen meerdere mensen in de foodcoop facturen voorbereiden, zodat bijvoorbeeld iemand met toegang tot de bankrekening minder werk heeft met het betalen. Tegelijk kan iedereen die erbij betrokken is (recht *Financiën*) in Foodsoft altijd zien welke facturen nog betaald moeten worden.

> Met een geschikte [bankkoppeling](/nl/documentation/admin/finances/bank-accounts) kun je facturen ook rechtstreeks vanuit Foodsoft betalen, zie [Facturen betalen](#facturen-betalen).
{.is-info}

# Benodigde rechten

Met het recht **Facturen** kunnen gebruikers
- facturen aanmaken en
- alle facturen zien, maar
- alleen de facturen bewerken die ze zelf aangemaakt hebben, zolang de factuur nog niet betaald is

Met het recht **Financiën** kunnen gebruikers
- alle facturen bewerken, ongeacht wie ze aangemaakt heeft
- facturen ook bewerken als ze al betaald zijn.

# Een factuur aanmaken

Je kunt een nieuwe factuur aanmaken onder
- *Financiën \> Facturen \> Nieuwe factuur toevoegen*
- *Financiën \> Bestellingen afrekenen \> kies de bestelling \> factuur toevoegen*
- *Beheer bestellingen \> kies een gesloten bestelling \> Rekening toevoegen*
- *Producten \> leverancier \> bestelling \> Rekening toevoegen*
- *Producten \> leverancier \> Laatste leveringen \> Factuur toevoegen*
- *Producten \> Voorraad \> Nieuwe levering ... > Factuur toevoegen*

> Aanbeveling: papieren facturen kun je makkelijker invoeren met een smartphone of tablet met camera. Als je eenmaal een factuurdatum ingevoerd hebt, kun je op ieder moment stoppen, de onvolledige factuur opslaan en op een ander apparaat verdergaan. Het is belangrijk dat je voor het opslaan bij **Factuurdatum** de datum van de factuur (of in ieder geval de huidige datum) invoert, want anders is de factuur moeilijk terug te vinden.
{.is-info}

Hier is een voorbeeld van een factuur in Foodsoft. De velden worden hieronder in detail beschreven.

![Voorbeeld van een factuur in Foodsoft](/uploads-nl/admin-finances-invoices-rechnung-beispiel-fs.png)

Voer in de nieuwe factuur het volgende in:

## Leverancier

Kies de leverancier.

> Als de lijst met leveranciers vrij lang is, kun je de eerste letter van de leverancier typen om die sneller te vinden.
{.is-info}

## Bestellingen en leveringen aan de factuur koppelen

Kies in de velden **Voorraadlevering** en **Bestelling** de voorraadleveringen en/of bestellingen waarvoor de factuur opgesteld is. Zo is duidelijk of de leverancier voor een levering/bestelling een factuur opgesteld heeft, en kan het factuurbedrag vergeleken worden met het tegoed dat bij de leden afgeschreven is (of met de waarde van de goederen die aan de voorraad toegevoegd zijn). Dit is de enige echte manier om te controleren dat de foodcoop geen verlies, maar ook geen ongewenste winst maakt - deze stap is dus heel belangrijk.

![Bestellingen en leveringen kiezen](/uploads-nl/admin-finances-invoices-rechnung-bestellung-lieferung.png){width=400}

- **[Voorraadlevering](/nl/documentation/admin/storage)**: **laat dit leeg bij een factuur voor een bestelling**. Als er met de functie *Producten > Voorraad > Nieuwe levering* [voorraadartikelen](/nl/documentation/admin/storage) van deze producent toegevoegd zijn die nog niet aan een factuur toegewezen zijn, kun je die hier kiezen. Je kunt meerdere leveringen kiezen voor één gezamenlijke factuur.
- **[Bestelling](/nl/documentation/admin/orders)**: als er gesloten bestellingen bij deze producent zijn die nog niet afgerekend en nog niet aan een factuur toegewezen zijn, kun je die hier kiezen. Je kunt meerdere bestellingen kiezen voor één gezamenlijke factuur.

> Het **bedrag** dat bij bestellingen en leveringen getoond wordt, is het brutobedrag (inclusief btw en statiegeld)
{.is-info}

> De **datum** die bij bestellingen en voorraadleveringen getoond wordt, is die waarop de bestelling gesloten is (niet de lever- of ophaaldag\!)
{.is-info}

> Je kunt meerdere bestellingen en/of voorraadleveringen kiezen als de leverancier daar één gezamenlijke factuur voor opgesteld heeft.
{.is-info}

> Er worden **hoogstens 25** nog niet toegewezen **bestellingen** of voorraadleveringen(?) getoond **om uit te kiezen**. Zie je oudere bestellingen niet in de lijst, begin dan met facturen voor nieuwere bestellingen. Als die toegewezen zijn, is er weer plaats in de lijst en "schuiven" de oudere door.
{.is-warning}

> Een bestelling of voorraadlevering kan **maar aan één factuur toegewezen worden**: als een bestelling of levering eenmaal aan een factuur toegewezen is, kan die niet meer voor andere facturen gekozen worden. Is er dus al een factuur aangemaakt en zijn daar bestellingen en/of voorraadleveringen aan toegewezen, zoek die dan beslist op (zie Factuurdatum) en bewerk die, in plaats van de factuur nog een keer aan te maken. Als een bestelling of levering per ongeluk aan de verkeerde factuur toegewezen is, kun je die factuur bewerken en de bestelling of levering daar verwijderen. Daarna zou je die bij de juiste factuur moeten kunnen kiezen.
{.is-warning}

> Ook een bestelling die al **afgerekend** is, kan aan een factuur toegewezen worden. Maar we raden aan om eerst de factuur aan te maken, die met de bestelling te vergelijken, en dan pas de bestelling af te rekenen.
{.is-success}

> Als een bestelling naast de bestellingen van de foodcoopleden een **aanvulbestelling** bevat, en deze voorraadartikelen daarna met een levering aan de voorraad toegevoegd worden, en zowel de bestelling als de levering correct aan de factuur toegewezen zijn, zouden ze in de factuurbalans dubbel meetellen - zie [Voorraad](/nl/documentation/admin/storage). Dit wijzigingsvoorstel voor Foodsoft zou dat moeten oplossen: https://github.com/foodcoops/foodsoft/pull/1075
{.is-danger}

## Nummer

Neem het factuurnummer over van de factuur. Foodsoft (of de persoon in de foodcoop die de facturen handmatig bij het internetbankieren betaalt) voert het factuurnummer in als betalingsreferentie van de overschrijving. Zowel Foodsoft als de leverancier herkent de factuur daaraan.

> Het veld *Nummer* is een tekstveld en kan naast cijfers ook letters en spaties bevatten.
{.is-success}

> In het veld voor de *betalingsreferentie* bij overschrijvingen, dat bij automatische overschrijvingen met het factuurnummer gevuld wordt, zijn alleen hoofdletters en kleine letters, de tekens `, & - / + * $ %`, `ÄÖÜß` en de cijfers `0-9` toegestaan, maar geen andere speciale tekens (zoals `# ; _ €`). Als het factuurnummer tekens bevat die niet toegestaan zijn, kan de app van de bank de overschrijving weigeren als je de factuur betaalt.
{.is-warning}

> Staat er geen factuurnummer op de factuur, verzin er dan een dat voor deze leverancier uniek is, bijvoorbeeld op basis van de datum: `20210527`, `2021-05-27`, `270521` of `27.5.2021`. Anders dan bij het veld *Factuurdatum* maakt de notatie van de datum hier niet uit, omdat het factuurnummer gewoon een tekstveld is en Foodsoft het niet als datum opvat.
{.is-info}

> Als de leverancier een bepaalde **betalingsreferentie** nodig heeft, bijvoorbeeld bij **vooruitbetaling**, voer die dan in als factuurnummer.
{.is-info}

> Als de factuur via een **automatische incasso** betaald wordt, voer dan de betalingsreferentie van de transactie in als factuurnummer nadat het bedrag van de bankrekening van de foodcoop afgeschreven is (zo nodig achteraf), zodat de transactie aan de factuur toegewezen en de factuur als betaald gemarkeerd wordt.
{.is-info}

## Factuurdatum

Neem de datum over van de factuur. Weet je die niet, voer dan de datum van de levering in (die vind je bijvoorbeeld bij de gekozen bestelling) of de huidige datum.

Je kunt de datum op twee manieren invoeren:

![De factuurdatum invoeren](/uploads-nl/admin-finances-invoices-date.png)

1. Met de **kalender**: klik in het veld. Er verschijnt een kalender waarin de huidige datum geel gemarkeerd is. Klik op de gewenste datum, die dan blauw wordt en in het veld verschijnt. Op mobiele apparaten is dat vaak lastig vanwege het kleine scherm.
1. **Door de datum in het tekstveld te typen, precies in deze notatie**: `2021-09-30` (dus eerst het jaar met 4 cijfers, streepje, dan de maand met twee cijfers en zo nodig een nul ervoor, streepje, en ten slotte de dag met twee cijfers en zo nodig een nul ervoor).

> Als je de datum in de verkeerde notatie invoert, leest Foodsoft de datum en vooral het jaar verkeerd. De factuur lijkt dan verdwenen te zijn, omdat de facturen op datum gesorteerd zijn (nieuwste eerst). Voer je bijvoorbeeld `30.9.2021` in, dan wordt dat `36-03-13`, dus 13 maart van het jaar 36 na Christus, en staat de factuur helemaal aan het einde van de lijst.
{.is-warning}

> Laat je dit veld leeg, dan staat de factuur ook helemaal aan het einde van de lijst met facturen, in plaats van aan het begin, waar nieuwe facturen meestal staan.
{.is-warning}

## Betaald op

### Factuur nog niet betaald

**Laat dit leeg** als de factuur nog niet betaald is. De factuur staat in Foodsoft in de lijst "Onbetaalde facturen". De persoon in jullie foodcoop die toegang tot de bankrekening heeft en de facturen betaalt, weet dan dat deze factuur betaald moet worden. Als de bankrekening van de foodcoop aan Foodsoft gekoppeld is, vult Foodsoft hier automatisch de datum van de uitgaande betaling in, en wordt de factuur zo als betaald gemarkeerd.

### Factuur al betaald

Als de factuur al betaald is, voer dan de datum in waarop dat gebeurd is. De factuur staat dan **niet** onder "Onbetaalde facturen". De persoon in jullie foodcoop die toegang tot de bankrekening heeft en de facturen betaalt, weet dan dat deze factuur niet meer betaald hoeft te worden.

## Bedrag

Neem het factuurbedrag (inclusief [btw](/nl/documentation/admin/finances/value-added-tax)) over van de factuur. Je kunt een komma of een punt als decimaalteken gebruiken, dus `1257,87` of `1257.87` voor een factuurbedrag van € 1.257,87. Daarna wordt het bedrag met een punt als decimaalteken getoond.

## Statiegeld in rekening gebracht

Laat dit leeg als er in Foodsoft al statiegeld bij de artikelen inbegrepen is, omdat bestellingen en leveringen niet voor statiegeld gecorrigeerd worden. Als het statiegeld in Foodsoft en op de factuur van de producent verschillen, kun je hier het verschil invoeren:
- `totaal statiegeld producent` - `totaal statiegeld Foodsoft`.

### Voorbeelden

Bij 3 flessen en 50 cent statiegeld per fles:
- Foodsoft-artikel bevat 50 cent statiegeld per fles, producent rekent ook 50 cent per fles, verschil = 3 \* 0,50 - 3 \* 0,50 = **€ 0**
- Foodsoft-artikel bevat 50 cent statiegeld per fles, producent rekent maar 10 cent per fles, verschil = 3 \* 0,10 - 3 \* 0,50 = 3 \* (0,10-0,50) = **-€ 1,20**
- Foodsoft-artikel bevat 50 cent statiegeld per fles, producent rekent geen statiegeld, verschil = 0 - 3 \* 0,50 = **-€ 1,50**
- Foodsoft-artikel bevat geen statiegeld, producent rekent 50 cent per fles, verschil = 3 \* 0,50 - 0 = **+€ 1,50**

> Algemene informatie over statiegeld vind je onder [Statiegeld](/nl/documentation/admin/finances/deposits)
{.is-info}

## Statiegeld teruggekregen

Voer het brutobedrag van het door de producent vergoede statiegeld (inclusief btw) **als positieve waarde** in, zoals het op de factuur staat, als het in het eindbedrag van de factuur verwerkt is.

> Sommige leveranciers vermelden het nettobedrag van het vergoede statiegeld. In dat geval moet je de btw er nog bij optellen.
{.is-warning}

> Je kunt dit ook gebruiken voor andere vergoedingen (bijvoorbeeld betalingskorting) die niet in de Foodsoft-bestellingen verwerkt zijn.
{.is-info}

## Bijlage

Upload een foto van de papieren factuur (JPEG of PNG) of een pdf-bestand. Je kunt meerdere bestanden kiezen, bijvoorbeeld als de factuur uit meerdere pagina's bestaat.

Als je de factuur bewerkt, zie je de bestaande bijlagen. Je kunt er meer toevoegen of er afzonderlijke verwijderen.

> Op smartphones of tablets kun je vaak rechtstreeks de camera van het apparaat kiezen, een foto van de factuur maken en die uploaden.
{.is-info}

## Notitie

Hier kun je een willekeurige tekst invoeren als opmerking bij de factuur. Deze tekst wordt (tussen haakjes) getoond in de lijst met onbetaalde facturen.

We raden aan om hier de status van de factuur te vermelden (*"kan betaald worden"*, of *"wacht nog tot de bestelling aan de levering aangepast is"*), en eventuele verschillen tussen bestelling en factuur te documenteren en uit te leggen (voorstel: *"Verschil van X,XX euro in het voordeel/nadeel van de foodcoop vanwege ..."*).

> Je kunt het veld eerst leeg laten en later bewerken.
{.is-info}

## De factuur aanmaken

Nadat je op *Factuur toevoegen* geklikt hebt, zie je een samenvatting van alles wat je ingevoerd hebt. Controleer de factuurdatum nog een keer: dit is je laatste kans om die te corrigeren voordat de factuur door een verkeerde datum in de lijst met facturen "verdwijnt". De betekenis van de andere getoonde gegevens wordt hieronder uitgelegd bij *Een factuur controleren*.

# Bijzondere gevallen

## Vervoerskosten

Als de vervoerskosten apart op de factuur staan, kunnen ze aan de bestelling toegevoegd worden, zodat ieder huishouden ook zijn aandeel in de vervoerskosten betaalt. Zie [Bestellingen > vervoerskosten](/nl/documentation/admin/orders#vervoerskosten-toevoegen).

## Afwijkend bedrag
Als het te betalen bedrag afwijkt van dat op de factuur, voer dan bij *Bedrag* dit afwijkende bedrag in. Dat kan bijvoorbeeld gebeuren als de leverancier een fout in de factuur gemaakt heeft en er naast de factuur een creditnota is. In dat geval moeten zowel de factuur als de creditnota als bijlage bij de factuur geüpload worden.

## Meerdere facturen voor één bestelling
Als er voor één bestelling meerdere facturen opgesteld zijn, is het handig om in Foodsoft maar één gezamenlijke factuur aan te maken.
- Voer bij *Nummer* alle nummers van de afzonderlijke facturen in (bijvoorbeeld `20210045, 20210046`),
- bij *Bedrag* de som van de facturen,
- bij *Bijlage* de bestanden van alle afzonderlijke facturen

## Betaling via automatische incasso (SEPA)

Sommige leveranciers schrijven hun factuurbedragen zelf via een automatische incasso van de bankrekening van de foodcoop af. Maak ook voor deze betalingen facturen in Foodsoft aan. In de *Notitie* kun je vermelden dat deze facturen niet overgemaakt moeten worden, omdat ze automatisch betaald worden. Het *Nummer* moet in Foodsoft aan de betalingsreferentie van de automatische incasso aangepast worden, zodat er een financiële link tussen de transactie en de factuur aangemaakt wordt en de factuur als betaald gemarkeerd wordt (zie [Een bankrekening aan Foodsoft koppelen](/nl/documentation/admin/finances/bank-accounts)).

> Je kunt de factuur in Foodsoft aanmaken voordat of nadat het bedrag van de bankrekening afgeschreven is. Vaak zijn factuurgegevens zoals het bedrag en het factuurnummer pas daarna bekend. Je kunt de factuur toch al van tevoren met voorlopige gegevens aanmaken en na de afschrijving aanpassen. Na de eerste afschrijving moet je misschien het IBAN van de leverancier in Foodsoft aanpassen aan het IBAN van de transactie.
{.is-info}

# Een factuur bekijken en bewerken

## Een factuur bekijken
Zo bekijk je een factuur die al aangemaakt is:
- *Financiën \> Facturen*: de facturen zijn op factuurdatum gesorteerd, te beginnen met de meest recente. Je zou de factuur hier ook moeten vinden als die al als betaald gemarkeerd is (= datum ingevoerd bij "Betaald op").

> Als er een verkeerde datum in het verleden ingevoerd is, kan de factuur heel ver achteraan in de lijst staan. In het volgende hoofdstuk lees je hoe je die in dat geval terugvindt om de datum te corrigeren.
{.is-warning}

- *Financiën \> Overzicht \> Onbetaalde facturen*: de factuur staat hier alleen als er bij "Betaald op" geen datum ingevoerd is, ongeacht of de factuur werkelijk betaald is\!

De details van een factuur bekijk je via de link in de eerste kolom met het factuurnummer ("factuurweergave").

## Een kwijtgeraakte factuur terugvinden en herstellen

Als een factuur die al aangemaakt is, niet in de lijst met facturen staat waar die zou moeten staan, kun je die op de volgende manieren terugvinden:

1. Ga met de knop `>>` naar de laatste pagina van de lijst met facturen. Daar zou je de factuur moeten vinden als er geen datum ingevoerd is, of een verkeerde datum met een jaar vóór de eerste correct aangemaakte factuur.
1. Ga naar *Financiën \> Overzicht \> Onbetaalde facturen*, waar je de factuur vindt als die nog niet betaald is (dus als er bij *Betaald op* geen datum ingevoerd is). Soms voeren mensen de factuurdatum per ongeluk bij "Betaald op" in en laten ze de factuurdatum leeg. Dan staat de factuur ook niet bij de onbetaalde, hoewel die helemaal niet betaald is.
1. Als de factuur al aan een bestelling gekoppeld is: ga onder *Financiën > Bestellingen afrekenen* naar de bestelling (hiervoor heb je het juiste recht nodig) en klik op *Factuur > Factuur bewerken*.
1. [Exporteer de lijst met facturen met de knop *CSV* naar een bestand](/nl/documentation/admin/lists), en zoek de factuur in dat bestand. Je kunt bijvoorbeeld in een spreadsheetprogramma een filter gebruiken, zoals onder de link beschreven, om alleen de facturen van één leverancier te tonen.

> Als je de factuur gevonden hebt, voer dan de juiste datum in, en let op de juiste notatie van de datum, zoals hierboven beschreven bij *Een factuur aanmaken*.
{.is-info}

## Een factuur bewerken

Om een factuur te bewerken die al aangemaakt is, bekijk je die zoals hierboven beschreven en kies je dan "Bewerk". Je kunt ook naar *Financiën \> Bestellingen afrekenen \> kies de bestelling \> Factuur bewerken* gaan.

> Gebruikers zonder het recht *Financiën* kunnen alleen facturen bewerken die ze zelf aangemaakt hebben en die nog niet betaald zijn.
{.is-warning}

# Een factuur controleren

## Detailweergave van een factuur

![Detailweergave van een factuur](/uploads-nl/admin-finances-invoices-anzeigen.png)

In de detailweergave, meteen na het aanmaken van de factuur of via *Financiën > Facturen > klik op het nummer of de factuurdatum*, zie je de volgende gegevens:
- **Bedrag gecorrigeerd voor statiegeld** = factuurbedrag - in rekening gebracht statiegeld + teruggekregen statiegeld
- **Totaal** = brutosom van de bestellingen en voorraadleveringen (inclusief statiegeld en btw, dus niet gecorrigeerd voor statiegeld\!). Nieuw sinds 2021-01: inclusief vervoerskosten (wordt bij de bestelling getoond als extra plusbedrag; hoe je vervoerskosten toevoegt, lees je onder [Bestellingen](/nl/documentation/admin/orders#vervoerskosten-toevoegen); een voorbeeld van hoe ze getoond worden, vind je hieronder).

> **Bedrag gecorrigeerd voor statiegeld** en **Totaal** zouden overeen moeten komen.
{.is-warning}

Als dat niet zo is, betekent dat:
- **Bedrag gecorrigeerd voor statiegeld** hoger dan **Totaal**: de leverancier rekent meer dan er van het tegoed van de foodcoopleden afgetrokken wordt. De foodcoop maakt verlies.
- **Bedrag gecorrigeerd voor statiegeld** lager dan **Totaal**: de leverancier rekent minder dan er van het tegoed van de foodcoopleden afgetrokken wordt. De foodcoop maakt "winst".

> Voorraadleveringen worden correct in **Totaal** verwerkt. In oudere versies van Foodsoft was dat niet zo.
{.is-info}

> Als de bestellingen aanvulbestellingen voor de [voorraad](/nl/documentation/admin/storage) bevatten, worden die ook bij **Totaal** opgeteld. Maak je dan voor deze artikelen een bijbehorende voorraadlevering aan en voer je die in de factuur in, dan tellen de voorraadartikelen dubbel mee in **Totaal**. Dit wijzigingsvoorstel voor Foodsoft zou dat moeten oplossen: https://github.com/foodcoops/foodsoft/pull/1075
{.is-danger}

## Onbetaalde facturen
De pagina *Onbetaalde rekeningen* open je via *Financiën > Overzicht > Onbetaalde facturen* of *Financiën > Facturen > Toon onbetaalde facturen*. Daar staan alle onbetaalde facturen (geen datum ingevoerd bij *Betaald op*), gegroepeerd per producent:

![Onbetaalde facturen](/uploads-nl/admin-finances-order-transportkosten-unbezahlte-rechnungen.png)

* Factuurdatum, factuurnummer, factuurbedrag, winst voor de foodcoop
* IBAN, als dat bij de [leverancier](/nl/documentation/admin/suppliers) opgeslagen is
* Betalingsreferentie: het factuurnummer, of een lijst met de factuurnummers gescheiden door komma's als er meerdere onbetaalde facturen van dezelfde leverancier staan
* Totale som: het factuurbedrag, of de som van de factuurbedragen als er meerdere onbetaalde facturen van dezelfde leverancier staan.

> **Betalingsreferentie en totale som** zijn bedoeld om meerdere facturen samen met één overschrijving te betalen, zie *Facturen betalen*.
{.is-info}

> De **winst voor de foodcoop** is het verschil tussen de inkomsten van de leden voor hun bestellingen en de uitgaven voor de factuur. Plusbedragen betekenen winst voor de foodcoop en zijn groen, minbedragen betekenen verlies en zijn rood. Als er geen verschil getoond wordt, komen de bedragen precies overeen (het verschil is nul).
{.is-info}

> Als de bestellingen aanvulbestellingen voor de [voorraad](/nl/documentation/admin/storage) bevatten, worden die ook opgeteld bij de inkomsten van de leden voor hun bestellingen, hoewel de foodcoop die zelf moet betalen. Voorraadleveringen worden niet meegeteld (anders dan in de factuurweergave). Dit wijzigingsvoorstel voor Foodsoft zou dat moeten oplossen: https://github.com/foodcoops/foodsoft/pull/1075
{.is-danger}

## Factuurbalans bij het afrekenen van een bestelling

Ook onder *Financiën > Bestellingen afrekenen* vind je een vergelijking van bestelling en factuur. Die is echter alleen zinvol als er precies één bestelling aan de factuur toegewezen is. Zijn er meerdere bestellingen toegewezen, dan wordt alleen de huidige bestelling met de hele factuur vergeleken.

## Oorzaken van verschillen

Foodcoops zouden in principe geen winst of verlies moeten maken. Het is aan de foodcoop vanaf welk verschil het zinvol is om op onderzoek uit te gaan. Urenlang naar een fout zoeken vanwege een verschil van een paar euro staat al snel in geen enkele verhouding. Toevallige eenmalige fouten zijn beter te accepteren dan systematische fouten die steeds weer voorkomen, bijvoorbeeld omdat artikelprijzen in Foodsoft niet kloppen.

Mogelijke oorzaken van verschillen zijn:
- **Afrondingsverschillen**: verschillende manieren om [btw te berekenen](/nl/documentation/admin/finances/value-added-tax) in combinatie met afronden kunnen tot kleine verschillen van ongeveer 1 cent per artikel leiden. Oplossing: verhoog de artikelprijzen met 1 cent als de foodcoop regelmatig verlies maakt.
- **Fouten in de factuur van de leverancier**. Oplossing: controleer de factuur en reclameer bij de leverancier.
- Verschillende **artikelprijs** in bestelling en factuur. Oplossing: corrigeer de prijs in Foodsoft, of reclameer bij de leverancier
- Verschillende **hoeveelheden artikelen** in bestelling en factuur. Oplossing: [pas de bestelling in Foodsoft aan](/nl/documentation/admin/orders#bestellingen-aanpassen-aan-de-levering) aan de hoeveelheden die geleverd zijn, of reclameer bij de leverancier. Artikelen kunnen bij het ophalen of verdelen ook "kwijtraken" of per ongeluk bij de verkeerde leden terechtkomen. Dat uitzoeken kost meestal veel tijd en lukt zelden. Ook al moet de vereniging de kosten van de ontbrekende artikelen noodgedwongen zelf dragen als dit niet opgehelderd wordt, het is zeker de manier die meer tijd bespaart.
- **Wisselend gewicht** van artikelen die per stuk besteld worden, terwijl de leverancier het werkelijk geleverde gewicht rekent. Oplossing: [pas de bestelling in Foodsoft aan](/nl/documentation/admin/orders#bestellingen-aanpassen-aan-de-levering) aan de hoeveelheden die geleverd zijn, en verhoog eventueel de basisprijs van artikelen met een wisselend gewicht in Foodsoft, zodat die bij een hoger artikelgewicht hoort.
- De leverancier rekent **extra kosten**, zoals vervoerskosten of retourverpakkingen. Oplossing: voer vervoerskosten en statiegeld in Foodsoft in zoals beschreven, zodat ze in de balans verwerkt worden.
- **Verkeerde balansberekening door Foodsoft** in verband met aanvulbestellingen en voorraadleveringen, zie hierboven bij *Een factuur controleren* en *Onbetaalde facturen*.

## Vervoerskosten in facturen
Voorbeeld:
- 44,76 euro bedrag van de bestelling
- 10 euro vervoerskosten
- 55,36 euro factuurbedrag (inclusief vervoerskosten)

> Als je bij het aanmaken of bewerken van de factuur een bestelling kiest, zijn de vervoerskosten niet inbegrepen in het bedrag dat daar getoond wordt, ook als ze al [aan de bestelling toegevoegd zijn](/nl/documentation/admin/orders#vervoerskosten-toevoegen).
{.is-warning}

> Onder *Financiën > Bestellingen afrekenen* staan de vervoerskosten wel in de lijst, maar ze zijn niet verwerkt in de winst in de samenvatting:
>
> ![Vervoerskosten bij het afrekenen van een bestelling](/uploads-nl/admin-finances-order-transportkosten-bestellung-abrechnen.png)
{.is-warning}

> In het bedrag van de bestelling in de factuurbalans onder *Detailweergave van een factuur* en *Onbetaalde facturen* zijn de vervoerskosten verwerkt:
>
> ![Vervoerskosten in een factuur](/uploads-nl/admin-finances-order-transportkosten-rechnung.png)
> ![Vervoerskosten in de onbetaalde facturen](/uploads-nl/admin-finances-order-transportkosten-unbezahlte-rechnungen.png)
{.is-success}

> Als er vervoerskosten aangemaakt, maar niet over de huishoudens verdeeld worden, moet de foodcoop ze betalen. Dat is op dit moment niet te zien in de balansen: het ziet eruit alsof de huishoudens ze betalen. Ook als de vervoerskosten wel over de huishoudens verdeeld worden, maar de bestelling een aanvulbestelling bevat, moet de foodcoop de vervoerskosten van de aanvulbestelling betalen. Dit wijzigingsvoorstel voor Foodsoft zou dat correct moeten verwerken: https://github.com/foodcoops/foodsoft/pull/1075
{.is-danger}

## De factuur vrijgeven voor betaling

> Aanbeveling: schrijf "betalen" in het notitieveld als andere mensen verantwoordelijk zijn voor het betalen van facturen.
{.is-info}

# Facturen betalen

Er zijn de volgende manieren om facturen te betalen:
- **Handmatige overschrijving bij het internetbankieren** door een foodcooplid met toegang tot de bankrekening. Je kunt de gegevens voor de overschrijving (ontvanger, IBAN, bedrag, betalingsreferentie: factuurnummer(s)) kopiëren uit Foodsoft, uit het overzicht *Financiën > Facturen > Toon onbetaalde facturen* of *Financiën > Overzicht > Onbetaalde facturen > alle tonen*.
- **Overschrijving vanuit Foodsoft met de bankkoppeling**: vink onder *Onbetaalde rekeningen* de facturen aan die je wilt betalen, en klik op *Geselecteerde facturen betalen*. Bevestig daarna de overschrijvingen bij de bank. Hiervoor is een bankrekening met een [betalingsdienst](/nl/documentation/admin/finances/bank-accounts) nodig die aan de categorie van de leverancier toegewezen is, en het IBAN van de leverancier.
- **Via automatische incasso**: sommige leveranciers schrijven de factuurbedragen zelf van de bankrekening van de foodcoop af.

Zodra een factuur werkelijk betaald is (bijvoorbeeld met een overschrijving bij het internetbankieren), moet die ook in Foodsoft als betaald gemarkeerd worden door bij *Betaald op* de datum van de betaling in te voeren. Als Foodsoft [aan de bankrekening gekoppeld is](/nl/documentation/admin/finances/bank-accounts), gebeurt dat automatisch als de bankgegevens de volgende keer geïmporteerd worden.

> Betaalde facturen staan niet meer onder *Financiën > Facturen > Toon onbetaalde facturen* en *Financiën > Overzicht > Onbetaalde facturen*.
{.is-success}

# Facturen exporteren

*Financiën > Facturen: [CSV](/nl/documentation/admin/lists)*

De volgende gegevens worden geëxporteerd voor alle facturen die tot nu toe aangemaakt zijn (nieuwste eerst), met één rij per factuur:

| Aangemaakt op|Aangemaakt door|Factuurdatum|Leverancier|Nummer|Bedrag|Totaal|Statiegeld in rekening gebracht|Statiegeld teruggekregen|Betaald op|Notitie |
| -----|-----|-----|-----|-----|-----|-----|-----|-----|-----|----- |
| 2021-11-19 15:48:00 +0100|Anna |44517|Groentehof|21551|74.01|103.2|0|0||Let op de pakbon |
| 2021-11-16 16:38:22 +0100|Franz |44516|Kaasmakerij|K-20212460|520|520|0|0|44516|graag betalen |
| 2021-11-17 15:37:02 +0100|Susi |44515|Bakkerij|178380|82.39|82.67|0|0||Graag betalen, is gecontroleerd! Bedankt :-) |

> Als de tabel rechts afgekapt is, kun je in je browser het zoomniveau verkleinen, vaak met Ctrl en min.
{.is-info}
