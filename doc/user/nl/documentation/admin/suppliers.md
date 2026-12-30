---
title: Leveranciers en artikelen
description: Leveranciers en artikelen beheren (Foodsoft-menu "Producten")
---

Producenten en leveranciers heten in Foodsoft in het algemeen "leveranciers", en producten heten "artikelen". Artikelen kunnen aan categorieën toegewezen worden (bijvoorbeeld groente, sap, fruit, ...), die voor alle leveranciers gelden.

# Leveranciers

"Leveranciers" kunnen producenten zijn, maar bijvoorbeeld ook winkels of groothandels.

## Een leverancier toevoegen

Producten \> Leveranciers/producten \> Leverancier toevoegen

Zie "Een leverancier bewerken" voor meer informatie.

> Omdat je een leverancier moeilijk weer kunt verwijderen (zie hieronder), kun je beter alleen leveranciers toevoegen die je echt nodig hebt. Gebruik om dingen uit te proberen het liefst een [demoversie van Foodsoft](/nl/documentation/admin/foodsoft-demo).
{.is-warning}

![Nieuwe leverancier](/uploads-nl/admin-suppliers-lieferantin-neu.png)

## Een leverancier bewerken

Producten \> Leveranciers/producten \> klik op de naam

### Naam

> Aanbeveling: zet de eigennaam vooraan, ongeacht de officiële naam, bijvoorbeeld "Adam biologische boerderij" in plaats van "Biologische boerderij Adam". Zo vind je leveranciers later makkelijker terug in alfabetisch gesorteerde lijsten.
{.is-info}

### Adres

Het postadres van de leverancier: straat, huisnummer, postcode, plaats.

### Telefoon, telefoon 2 en fax

Telefoonnummer(s) van de leverancier en, als dat er is, het [fax](https://nl.wikipedia.org/wiki/Fax)nummer

### Homepage

URL (link) van de homepage van de leverancier, beginnend met `http://` of `https://`. Die is alleen zichtbaar met het juiste recht en dus niet geschikt als algemene informatie voor de leden.

### Leverancierscategorie

- **Consumptie**: leveranciers van wie de facturen uit het besteltegoed van de leden betaald worden, bijvoorbeeld groenteteler, kaasmakerij, …
- **Bedrijfskosten**: leveranciers van wie de facturen door de vereniging of uit de contributie betaald worden, bijvoorbeeld huur voor de opslagruimte, stroom, …
- **Overig**: aankopen van de vereniging, zoals schoonmaakmiddelen, inrichting van de opslagruimte, …

De categorie heeft alleen invloed op hoe de balans in de boekhouding weergegeven wordt (Financiën \> Overzicht \> Overzicht maken).

### IBAN

Je moet het IBAN van de bankrekening van de leverancier invoeren als de [bankrekening van de foodcoop aan Foodsoft gekoppeld is](/nl/documentation/admin/finances/bank-accounts) en je facturen vanuit Foodsoft wilt betalen of automatisch als betaald wilt laten markeren.

- Het IBAN-veld moet eenmalig geactiveerd worden onder Administratie \> Instellingen \> Financiën \> IBAN gebruiken
- Leverancier: het IBAN moet zonder spaties ingevoerd worden
- Het IBAN wordt niet gecontroleerd, dus je kunt ook een ongeldig IBAN invoeren. We raden je daarom aan om het IBAN te controleren, bijvoorbeeld op [*https://www.iban-bic-rechner.at/iban-validator.php*](https://www.iban-bic-rechner.at/iban-validator.php) (kopiëren en plakken; in het Duits)

### Minimale bestelwaarde

Dit veld kun je op twee manieren gebruiken:
- als tekst die bij het bestellen getoond wordt
- als getal voor het bedrag dat de minimale bestelwaarde is. Bij het bestellen worden dan deze waarde en de huidige bestelwaarde van alle huishoudens getoond. Bij het aanmaken van de bestelling kun je de optie kiezen dat die alleen naar de leverancier gestuurd wordt als de minimale bestelwaarde gehaald is.

> Als je een getal invoert, kun je er een valuta of valutasymbool achter zetten, bijvoorbeeld `40 €`. Decimalen moeten door een punt gescheiden zijn: `39.90`. Gebruik je een komma als decimaalteken, dan wordt alles vanaf de komma genegeerd, dus `39,90` => 39.
{.is-success}

> Een minimumhoeveelheid voor een afzonderlijk artikel kun je [bij het artikel](/nl/documentation/admin/article-units#minimale-bestelhoeveelheid) instellen.
{.is-info}

### Synchronisatie

Met *Synchronisatiebron*, *Synchronisatiemethode* en *Synchronisatie automatisch uitvoeren (dagelijks)* kun je de artikelen uit een andere Foodsoft overnemen. Zie [Leveranciers delen met andere foodcoops](/nl/documentation/admin/shared-suppliers).

### Bestelmethode

Hoe Foodsoft de bestelling naar de leverancier stuurt. Normaal gesproken kun je alleen *E-mail* kiezen.

## Een leverancier verwijderen

> Wees extra voorzichtig met de functie "Verwijder"! Het is beter om leveranciers te hernoemen dan om nieuwe toe te voegen en oude te verwijderen.
{.is-warning}

Omdat er bestellingen en facturen aan een leverancier gekoppeld kunnen zijn, wordt een leverancier niet echt verwijderd. De leverancier blijft in de database staan en verdwijnt alleen uit de leverancierslijsten, behalve uit de lijst onder Financiën \> Nieuwe factuur toevoegen, waar de leverancier met een † zichtbaar blijft. Je kunt de leverancier niet meer bewerken, en je kunt geen nieuwe leverancier met dezelfde naam of hetzelfde IBAN toevoegen.

> Leveranciers bij wie je op dit moment niet (of niet meer) bestelt, kun je hernoemen, bijvoorbeeld met "ZZ" aan het begin. Dan staan ze helemaal aan het einde van de lijsten en is duidelijk dat ze niet actief zijn. Zo zitten ze minder in de weg, en kun je ze nog bewerken of weer activeren.
{.is-info}

> [*https://github.com/foodcoops/foodsoft/issues/832*](https://github.com/foodcoops/foodsoft/issues/832)
{.is-danger}

# Artikelen

## Artikelvelden (stamgegevens)

Ieder artikel in Foodsoft heeft de volgende velden. De verplichte zijn gemarkeerd met \*:

* \***Artikel is beschikbaar?** (Ja/Nee)
* \***Naam** (vrije tekst)
* \***Eenheden**: Te bestellen bij leverancier in, Inhoud, Minimale bestelhoeveelheid, Wordt afgerekend per, Te bestellen voor leden in
* **Notitie** (vrije tekst)
* \***Categorie** (naam van een bestaande categorie)
* \***Nettoprijs** (decimaal getal) met de eenheid waarop die betrekking heeft, en **BTW** (procent)
* **Statiegeld** (decimaal getal)
* **Foodcoop-prijs** (wordt berekend)
* **Herkomst** (tekst)
* **Producent** (tekst)
* **Artikelnummer** (tekst; heet in het formulier *Bestelnummer*)

In de volgende hoofdstukken worden de velden in detail uitgelegd, met tips voor het gebruik en huidige technische beperkingen.

### Artikel is beschikbaar?

Haal het vinkje weg als het artikel niet beschikbaar is, bijvoorbeeld omdat het er buiten het seizoen niet is. Het artikel is dan grijs in de artikellijst en wordt niet in bestellingen opgenomen.

### Naam

De naam van het artikel moet 4 tot 60 tekens lang zijn.

> Een leverancier kan geen **twee artikelen met dezelfde naam** hebben. Bestaat hetzelfde artikel bijvoorbeeld in verschillende maten, dan moet ieder artikel een andere naam hebben, bijvoorbeeld "Rogge klein" voor 1 kg en "Rogge groot" voor 5 kg. Dit geldt niet voor leveranciers van wie alle artikelen [uit een andere Foodsoft overgenomen worden](/nl/documentation/admin/shared-suppliers).
{.is-warning}

### Eenheden

Je bepaalt apart in welke hoeveelheden je bij de leverancier bestelt, in welke hoeveelheden de leden bestellen en waarmee afgerekend wordt. Je bestelt bijvoorbeeld cider in kratten, maar de leden bestellen losse flessen.

De velden en voorbeelden staan op de pagina [Artikeleenheden](/nl/documentation/admin/article-units).

### Notitie

Wordt bij het bestellen getoond ... (screenshot)

### Categorie

Hier kun je een van de bestaande artikelcategorieën kiezen (zie het aparte hoofdstuk hieronder). Is er geen passende categorie, kies dan een willekeurige, sla het artikel op, maak de categorie aan, bewerk het artikel en kies de nieuwe categorie.

### Nettoprijs en btw

Er zijn in principe twee manieren om prijzen in te voeren:
1. als brutoprijs: nettoprijs = prijs inclusief btw, gecombineerd met 0% btw
2. als nettoprijs: nettoprijs = prijs exclusief btw, gecombineerd met een btw-tarief > 0

Rechts van de nettoprijs kies je op welke eenheid die betrekking heeft, bijvoorbeeld een krat of een fles.

Welke van de twee je kiest, mag je zelf weten. Het makkelijkst is om je aan de prijslijst van de leverancier te houden:
- staan daar nettoprijzen in, gebruik die dan en voer het btw-percentage in. Foodsoft berekent automatisch de brutoprijs en toont het resultaat meteen bij "Foodcoop-prijs".
- staan daar brutoprijzen in, gebruik die dan en voer 0 in voor de btw. De "Foodcoop-prijs" is dan gelijk aan de nettoprijs.

> Zie ook de basisinformatie over [btw](/nl/documentation/admin/finances/value-added-tax).
{.is-info}

> Als de foodcoopleden in Foodsoft bestellen, zien ze de brutoprijs. In de bestellijsten voor de leveranciers staan echter de nettoprijzen.
{.is-warning}

> Je kunt het btw-tarief ook "misbruiken" om een procentuele opslag of korting op de nettoprijs toe te passen. Zo geeft `-50`% btw bij een nettoprijs van € 3,00 een brutoprijs van € 1,50. Maar in de bestellijsten voor de leveranciers staat de nettoprijs van € 3,00!
{.is-info}

> Het standaard btw-tarief dat bij nieuwe artikelen ingevuld wordt, kun je in de configuratie wijzigen.
{.is-info}

### Statiegeld

Het [statiegeld](/nl/documentation/admin/finances/deposits) is bij de bestelprijs inbegrepen, en leden kunnen het bij het bestellen niet apart zien. We raden je daarom aan om het in de artikelnaam te vermelden, bijvoorbeeld: **Yoghurt in een pot (incl. 50 ct statiegeld)**.

> Onder [Statiegeld](/nl/documentation/admin/finances/deposits) lees je meer over hoe een foodcoop met statiegeld kan omgaan.
{.is-info}

> In de bestellijsten die Foodsoft voor de producenten maakt, is het statiegeld niet bij de prijzen inbegrepen. Sommige producenten schrijven geen eigen facturen, maar gebruiken deze bestellijsten als factuur. Als de producenten jullie het statiegeld voor teruggebrachte lege verpakkingen vergoeden, moet het statiegeld in de bestellijsten inbegrepen zijn: tel het statiegeld dan bij de nettoprijs van de artikelen op en zet het statiegeld op 0.
{.is-warning}

> Er is een ontwerp voor hoe het statiegeld ook bij het bestellen getoond zou kunnen worden: https://github.com/foodcoops/foodsoft/pull/1076
{.is-danger}

> Voer het statiegeld altijd voor een hele leverancierseenheid in, bijvoorbeeld voor de krat en niet voor de losse fles, ook als de nettoprijs betrekking heeft op de fles.
{.is-warning}

### Foodcoop-prijs

De foodcoop-prijs wordt bij het bestellen in Foodsoft getoond en bij het afrekenen van de bestellingen van de Foodsoft-rekeningen afgetrokken.

**Foodcoop-prijs = (nettoprijs + statiegeld) \* (100% + btw)**

> Als je dus een nettoprijs en btw \> 0 invoert, moet je ook het statiegeld als nettobedrag invoeren, omdat daar ook btw bij opgeteld wordt. Ken je alleen het brutostatiegeld, dan kun je het nettobedrag zo berekenen:
>
> Nettostatiegeld = brutostatiegeld / (100% + btw)
{.is-warning}

### Herkomst

Herkomst van het artikel. Hoe nauwkeuriger, hoe beter de leden kunnen zien hoe regionaal het artikel is.

### Producent

Als de leverancier producten van verschillende producenten aanbiedt, anders leeg laten.

### Artikelnummer

Je kunt het nummer van de leverancier gebruiken, er zelf een kiezen of het leeg laten. In het formulier heet dit veld *Bestelnummer*. Het is een tekstveld, dus je kunt niet alleen cijfers gebruiken, maar ook hoofdletters en kleine letters en andere tekens zoals `-` of ` ` (spatie).

> Tip: als je de artikelnummers zelf kiest, kun je het beste niet bij 1 beginnen, maar bijvoorbeeld bij 1000. Zo is de kans kleiner dat ze in de bestellijsten voor de leverancier met het aantal stuks verward worden. Of je kiest een unieke afkorting, zoals `Ug` voor gele uien en `Ur` voor rode uien.
{.is-info}

> Als je de artikellijsten van een leverancier herhaaldelijk importeert, herkent Foodsoft bestaande artikelen aan hun artikelnummer. Zonder artikelnummers werkt dat alleen met een lijst die uit dezelfde Foodsoft [geëxporteerd](#artikelen-exporteren) is. Ook voor het [delen met andere foodcoops](/nl/documentation/admin/shared-suppliers) heb je artikelnummers nodig.
{.is-warning}

## Artikelen toevoegen

1. Kies de leverancier onder "Producten > Leveranciers/producten"
1. Klik op de naam van de leverancier en dan op "artikelen", of rechtstreeks op "artikelen" in de bijbehorende regel
1. Klik op "Nieuw artikel"
1. Zie "Artikelen bewerken" voor meer informatie

![Nieuw artikel](/uploads-nl/admin-suppliers-neuer-artikel.png)

Als het venster niet hoog genoeg is, scrol dan naar beneden naar de andere velden.

> Klik je op het donkere gebied buiten het formulier, dan heeft dat hetzelfde effect als klikken op "Sluiten", en gaan alle wijzigingen verloren.
{.is-warning}

> Wil je een vergelijkbaar artikel toevoegen, klik dan bij een bestaand artikel op *Kopiëren*. Alle gegevens, inclusief de eenheden, worden overgenomen, en je hoeft alleen de naam te wijzigen.
{.is-success}

## Artikelen bewerken

1. Kies de leverancier onder "Producten > Leveranciers/producten"
1. Klik op de naam van de leverancier en dan op "artikelen", of rechtstreeks op "artikelen" in de bijbehorende regel
1. Klik in de regel van het artikel op "Bewerk"

![Een artikel bewerken](/uploads-nl/admin-suppliers-prod-artikel-bearbeiten.png)

In de lijst is *Eenheid* wat de leden bestellen, en *Lev.-eenh.* wat je bij de leverancier bestelt. De nettoprijs geldt voor de leverancierseenheid, in dit geval dus voor de krat.

Met *Alles bewerken* kun je alle artikelen van de leverancier tegelijk wijzigen.

## Artikelen bijwerken

Gegevens van artikelen, zoals prijs, naam of hoeveelheid, kunnen in de loop van de tijd veranderen. Dit hoofdstuk beschrijft hoe je deze wijzigingen doorvoert, en welke invloed ze hebben op bestellingen die al gesloten of nog open zijn.

| Bestelling | Wat er gebeurt als je een artikel wijzigt |
| --- | --- |
| **open** | De naam, de eenheden, de prijs en alle andere gegevens veranderen ook in de bestelling. |
| **gesloten of afgerekend** | Niets. De bestelling houdt de gegevens die het artikel had toen de bestelling gesloten werd. |

> Laat het de leden weten als je eenheden of prijzen wijzigt terwijl een bestelling open is. Misschien hebben ze hun hoeveelheden al ingevoerd.
{.is-warning}

Klopt een prijs in een gesloten bestelling niet meer, dan kun je die [bij het afrekenen van de bestelling](/nl/documentation/admin/orders#artikelgegevens-aanpassen) wijzigen.

Zo ga je te werk:

- **Artikelen bewerken**: afzonderlijk met *Bewerk*, of allemaal met *Alles bewerken*.

- **Een bestaand artikel uit een lopende bestelling halen (niet meer beschikbaar)**: *ofwel*
     1. bewerk eerst de lopende bestelling onder *Bestellingen > Beheer bestellingen > bestelling ... Bewerk*, haal daar het vinkje bij het artikel weg en klik dan op *Bestelling bijwerken*. Is het artikel al besteld, dan verschijnt er een waarschuwing. Kies *Waarschuwingen negeren* en klik nog een keer op *Bestelling bijwerken*. Daarmee worden de bestellingen van de huishoudens voor dit artikel verwijderd! Bewerk pas daarna het artikel onder *Producten > Leveranciers/producten > leverancier > artikelen* en markeer het als niet beschikbaar. Doe je dit in omgekeerde volgorde, dan verschijnt het artikel niet meer als je de lopende bestelling bewerkt. Je kunt het er dan niet meer uit halen, hoewel het er bij het bestellen nog wel staat. *Of:*
     2. bekijk eerst de lopende bestelling onder *Bestellingen > Beheer bestellingen > bestelling ... Tonen* om te zien of het artikel al besteld is en door wie, voor het geval je de betreffende huishoudens wilt informeren. Bewerk dan het artikel onder *Producten > Leveranciers/producten > leverancier > artikelen* en markeer het als niet beschikbaar. Bewerk de lopende bestelling onder *Bestellingen > Beheer bestellingen > bestelling ... Bewerk* en klik dan op *Bestelling bijwerken*. Is het artikel al besteld, dan verschijnt er een waarschuwing. Kies *Waarschuwingen negeren* en klik nog een keer op *Bestelling bijwerken*. Daarmee worden de bestellingen van de huishoudens voor dit artikel verwijderd!

- **Een nieuw artikel aan een lopende bestelling toevoegen:** maak het nieuwe artikel aan onder *Producten > Leveranciers/producten > leverancier > artikelen*. Bewerk dan de lopende bestelling onder *Bestellingen > Beheer bestellingen > bestelling ... Bewerk*, vink het nieuwe artikel aan en klik ten slotte op *Bestelling bijwerken*.

- **Een bijgewerkte lijst uploaden**: zie [Artikelen importeren](#artikelen-importeren).

- **Artikelen synchroniseren** die in een andere Foodsoft bijgehouden worden: zie [Leveranciers delen met andere foodcoops](/nl/documentation/admin/shared-suppliers).

## Artikelen importeren

*Producten \> Leveranciers/producten \> artikelen \> Artikelen uploaden*

Je kunt spreadsheets in het formaat .xlsx, .xls, .ods of .csv uploaden. Alleen het eerste blad wordt geïmporteerd, en de kolommen moeten in de juiste volgorde staan.

> Spreadsheets uit Foodsoft 4 hebben andere kolommen en kunnen niet meer geüpload worden. [Exporteer](#artikelen-exporteren) de artikelen opnieuw.
{.is-warning}

![Pagina om artikelen te uploaden](/uploads-nl/admin-suppliers-artikel-hochladen.png)

### De spreadsheet voorbereiden

Het makkelijkst is om eerst in Foodsoft één artikel met de juiste eenheden aan te maken, de lijst te [exporteren](#artikelen-exporteren) en dat bestand als sjabloon te gebruiken. De regel van dit artikel laat je zien hoe je de andere invult.

Je kunt ook de prijslijst van de leverancier ombouwen:

1. Open de prijslijst in een spreadsheetprogramma (Excel, LibreOffice of OpenOffice)
2. Selecteer de eerste rij (klik op rijnummer 1 aan de linkerrand) en voeg een rij in met Ctrl+Plus
3. Kopieer op de uploadpagina de kopregel van de voorbeeldtabel en plak die in de lege eerste rij als onopgemaakte tekst met Ctrl+Alt+V (Excel) of Ctrl+Shift+V (LibreOffice/OpenOffice)
4. Zet de kolommen van de prijslijst in de volgorde van de kopregel. Selecteer daarvoor de inhoud van een kolom vanaf de tweede rij en sleep die met Ctrl+Alt naar de juiste plaats.
5. Voer de eenheden in (zie hieronder)
6. Sla de spreadsheet op en upload die in Foodsoft

De eerste rij wordt bij het uploaden altijd overgeslagen.

### Kolommen

| Kolom | Inhoud |
| --- | --- |
| **A: leverb.** | `Ja` als het artikel beschikbaar is. Geldt alleen voor nieuwe artikelen; bij bestaande blijft de beschikbaarheid gelijk. |
| **B: Artikelnummer** | Hieraan herkent Foodsoft bestaande artikelen. |
| **C: Naam** | Rijen zonder naam worden overgeslagen. |
| **D: Te bestellen bij leverancier in (eenheid)** | Naam van de [eenheid](/nl/documentation/admin/article-units), bijvoorbeeld `krat` |
| **E: Aangepaste eenheid** | je eigen tekst in plaats van kolom D. Vul maar één van de twee kolommen in. |
| **F: Inhoud** | bijvoorbeeld `6 fles, 1 liter` voor 6 flessen van elk 1 liter |
| **G: Minimale bestelhoeveelheid** | mag leeg blijven |
| **H: Wordt afgerekend per (eenheid)** | Naam van de eenheid, mag leeg blijven |
| **I: Te bestellen voor leden in (hoeveelheid)** | de stap waarin de leden bestellen, bijvoorbeeld `1` of `0.5`. Mag niet leeg zijn. |
| **J: Te bestellen voor leden in (eenheid)** | Naam van de eenheid, mag leeg blijven |
| **K: Nettoprijs** | |
| **L: per (prijseenheid)** | Naam van de eenheid waarop de prijs betrekking heeft. Mag alleen bij aangepaste eenheden leeg zijn. |
| **M: BTW** | Percentage zonder `%`. Als dit leeg is, geldt de waarde uit de configuratie. |
| **N: Statiegeld** | |
| **O: Notitie** | |
| **P: Categorie** | wordt vergeleken met de namen en trefwoorden van je [categorieën](#namen-importeren) |
| **Q: Herkomst** | |
| **R: Producent** | |
| **S** | Intern nummer van het artikel. Staat alleen in geëxporteerde bestanden. Laat het ongewijzigd. |

> Je moet **eenheden** precies zo schrijven als ze in Foodsoft heten, en in de taal die je in je profiel ingesteld hebt: `kilogram`, niet `kg`. Kent Foodsoft een eenheid niet, dan verschijnt er een melding met de eenheid en het artikel, en wordt er niets geïmporteerd.
{.is-warning}

> **Decimale getallen:** Gebruik in de kolommen F, G en I een punt, dus `0.5` en niet `0,5`. Bij prijzen en statiegeld werkt allebei.
{.is-warning}

Artikelnummers die je zelf toekent, kunnen bijvoorbeeld 1001, 1002 … zijn. Op de lijst voor de leverancier staan ze naast de hoeveelheid, en grote getallen worden daar minder snel mee verward.

### Uploaden en controleren

Nadat je het bestand geüpload hebt, laat Foodsoft nieuwe en gewijzigde artikelen zien. Bij gewijzigde artikelen zie je ook de oude waarden. Je kunt hier alles nog aanpassen. Er wordt pas iets opgeslagen als je op *Alles synchroniseren* klikt.

Bij het uploaden kun je deze opties aanvinken:

- **Niet-beschikbare artikelen verwijderen.**: verwijdert bestaande artikelen waarbij in kolom A geen `Ja` staat.
- **Artikelen die niet in het bestand voorkomen, verwijderen.**: voor volledige nieuwe prijslijsten. Artikelen zonder artikelnummer blijven behouden.
- **Omzetten van artikeleenheden opnieuw mogelijk maken.**: zie [Oude artikelen omzetten](/nl/documentation/admin/article-units#oude-artikelen-omzetten).

> Is alleen de categorie van een artikel veranderd, dan merkt Foodsoft dat niet. Wijzig die bij het artikel zelf.
{.is-info}

## Artikelen exporteren

*Producten \> Leveranciers/producten \> artikelen \> Artikelen downloaden*

Alle artikelen van de leverancier worden opgeslagen in een [tekstbestand in CSV-formaat](/nl/documentation/admin/lists). Je kunt het met een spreadsheetprogramma zoals Excel of Calc (LibreOffice) bewerken en weer importeren. Dat kan ook bij een andere leverancier of in de Foodsoft van een andere foodcoop. Daar worden de artikelen echter alleen aan hun artikelnummer herkend.

> Als meerdere foodcoops dezelfde artikelen gebruiken, kun je ze ook blijvend [delen](/nl/documentation/admin/shared-suppliers).
{.is-success}

## Artikelen verwijderen

> Je kunt artikelen die buiten het seizoen of een tijdje niet beschikbaar zijn, beter als niet beschikbaar markeren dan verwijderen. Zo kun je ze altijd weer beschikbaar maken.
{.is-info}

> Artikelen kunnen niet verwijderd worden zolang ze in een lopende bestelling voorkomen.
{.is-warning}

Gesloten of afgerekende bestellingen behouden de getoonde gegevens van het artikel, zoals naam, eenheid en prijs, ook als het artikel verwijderd wordt.

### Alle artikelen van een leverancier verwijderen

Verhoog het aantal getoonde artikelen zodat ze allemaal getoond worden, kies aan het einde van de lijst "Alles selecteren", en dan rechts daarvan "Artikel verwijderen".

> Alleen de artikelen die in de huidige weergave zichtbaar zijn, worden geselecteerd en verwijderd.
{.is-warning}

# Categorieën

Met categorieën kun je artikelen groeperen. Bij het bestellen staat er voor iedere categorie een kop, gevolgd door de artikelen van die categorie. Categorieën zijn globaal: iedere categorie is geldig en beschikbaar voor alle leveranciers.

In het begin heeft een nieuwe Foodsoft-installatie alleen de categorie "other". Je kunt die hernoemen, bijvoorbeeld naar "Overig". Andere categorieën voor je foodcoop moeten jullie zelf aanmaken.

## Voorbeelden

### Voorbeeld: groenteleverancier

Categorieën
- Groente
- Sappen
- Olie
- Azijn
- Ingemaakt
- Planten
- Fruit

De bestellijst ziet er dan bijvoorbeeld zo uit (getoonde categorieën: ingemaakt, azijn en groente):

![Bestelling met categorieën](/uploads-nl/admin-suppliers-bestellung-kategorien.png)

### Voorbeeld: wijnleverancier
- Rode wijn
- Witte wijn
- Mousserende wijn en prosecco

Omdat je aan de namen van de wijnen vaak niet kunt zien of ze wit of rood zijn, maakt de categorie dat duidelijk:

- **Rode wijn**
   - Zweigelt
   - St. Laurent
- **Witte wijn**
   - Gemischter Satz
   - Muskaat
- **Mousserende wijn en prosecco**
   - Riesling
   - Zweigelt rosé

## Categorieën bekijken

Producten > Categoriën

## Een nieuwe categorie aanmaken

Producten > Categoriën > Nieuwe categorie

### Naam
Een korte naam voor de categorie die zoveel mogelijk voor zichzelf spreekt.

> Bij het bestellen worden de artikelen per categorie gegroepeerd en binnen iedere categorie alfabetisch gesorteerd.
>
> Ook de categorieën zijn alfabetisch gesorteerd.
{.is-info}

> Tip: om de categorieën bij het bestellen in een bepaalde volgorde te tonen, bijvoorbeeld met verse producten bovenaan, kun je een voorvoegsel aan de categorienamen toevoegen.
>
> Voorbeeld:
>
> (a) Vruchtgroente
>
> (a) Wortelgroente
>
> (c) Eieren
>
> (m) Graanproducten
>
> enzovoort.
{.is-info}

### Namen importeren

Dit optionele veld kun je gebruiken om de categorie te beschrijven (dat wordt alleen in de lijst met categorieën getoond, niet bij het bestellen), of als lijst met trefwoorden, gescheiden door komma's, voor het [importeren uit CSV-/Excel-lijsten](/nl/documentation/admin/suppliers#artikelen-importeren), zodat nieuwe artikelen automatisch aan bepaalde categorieën toegewezen worden.

> De inhoud van de kolom "Categorie" in het CSV-bestand wordt zowel met de categorienamen als met de trefwoorden uit dit veld vergeleken. Is de categorie in het CSV-bestand een deel van een categorienaam of precies gelijk aan een trefwoord (ongeacht hoofdletters en kleine letters), dan wordt de categorie die het beste past vooraf geselecteerd.
>
> Op de pagina die daarna komt, kun je de categorie van het artikel nog handmatig wijzigen, of moet je er een kiezen als er niets passends gevonden is.
{.is-info}

> Voorbeeld:
>
> Categorie "(a) Vruchtgroente"
>
> Namen importeren "Courgettes, Tomaten, Paprika"
>
> -> Artikelen met de categorie "Paprika" of "Vrucht" in het CSV-bestand worden aan de categorie "(a) Vruchtgroente" toegewezen, maar artikelen met de categorie "Paprika groen" of "Diverse vruchtgroente" niet.
>
> Namen importeren "Courgettes, Tomaten, Paprika groen"
>
> -> Artikelen met de categorie "Paprika groen" in het CSV-bestand worden aan de categorie "(a) Vruchtgroente" toegewezen, maar artikelen met de categorie "Paprika" niet.
{.is-info}

> Dit veld kan hoogstens 255 tekens bevatten.
{.is-warning}

## Een categorie bewerken

Hier kun je de naam en de trefwoorden (*Namen importeren*) van een categorie wijzigen. Intern zijn artikelen en categorieën via een ID gekoppeld (een uniek nummer dat Foodsoft automatisch aan iedere nieuwe categorie toekent), dus de koppelingen blijven bestaan, ook als je de naam van de categorie wijzigt.

## Een categorie verwijderen

> Je kunt een categorie niet verwijderen zolang er artikelen aan toegewezen zijn. In dat geval verschijnt er een foutmelding.
>
> Je moet dan eerst de betreffende artikelen opzoeken en ze verwijderen of aan andere categorieën toewijzen. Daarna kun je de categorie verwijderen.
{.is-warning}
