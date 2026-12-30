---
title: Bestellingen
description: >-
  Bestellingen en facturen beheren (Foodsoft-menu: "Bestellingen" > "Beheer bestellingen"
  en "Ophaaldagen"; "Financiën" > "Bestellingen afrekenen")
---

# Inleiding

## Levenscyclus van bestellingen

Een bestelling is altijd aan precies één [leverancier](/nl/documentation/admin/suppliers) toegewezen. Er kunnen willekeurig veel bestellingen tegelijk actief zijn, bij verschillende leveranciers, maar ook bij dezelfde. Dat laatste is bijvoorbeeld handig als je bij één leverancier artikelen met verschillende leverdata bestelt: je kunt dan voor iedere ophaaldag een aparte bestelling met de bijbehorende artikelen aanmaken, maar ze tegelijk open laten staan, zodat leden in al die bestellingen tegelijk kunnen bestellen.

Bestellingen doorlopen meestal de volgende stadia, en kunnen in principe alleen vooruit:

1. De bestelling is nog niet open, omdat die in de toekomst begint (optioneel). In dit stadium kunnen alleen beheerders de bestelling zien.
2. De bestelling is **open**: huishoudens ([wat is een huishouden](/nl/documentation/usage/profile-ordergroup), [beheer](/nl/documentation/admin/users)) kunnen hun bestellingen aanmaken en bewerken.
3. De bestelling is **gesloten**: huishoudens kunnen hun bestellingen niet meer bewerken, en bestellingen worden naar leveranciers gestuurd. De bestelling kan niet opnieuw geopend worden om door de huishoudens bewerkt te worden. Na de levering kan de bestelling in principe alleen met speciale rechten aangepast worden (bijvoorbeeld als niet alles wat besteld was ook geleverd is).
3. De bestelling is **ontvangen**: de bestelde hoeveelheden zijn aangepast aan de werkelijk geleverde hoeveelheden. Dat kan meerdere keren gebeuren, zolang de bestelling nog niet afgerekend is.
4. De bestelling is **afgerekend**: de bestelling kan niet meer gewijzigd worden, en de bedragen zijn definitief van de Foodsoft-rekeningen van de huishoudens afgetrokken.

De volgende schets laat deze levenscyclus zien. De blauwe pijl in het midden is de tijdas:

![Levenscyclus van een bestelling](/uploads-nl/admin-orders-bestellung.png){width=400}

De volgende tabel laat zien wat er in welk stadium van de bestelling gebeurt of mogelijk is.

Status van de bestelling: | open  | gesloten | afgerekend
--------------|----------|---------|------------
Leden kunnen hun bestelling bewerken | ja | -- | -- |
Beheerders kunnen de sluitingstijd van de bestelling wijzigen  | ja | -- | -- |
Beheerders kunnen de ophaaldag wijzigen | ja | (ja) | -- |
Beheerders kunnen de bestellingen van leden aanpassen | --  | ja | --
Beschikbaar tegoed van leden wordt verlaagd | ja | ja | --
Tegoed van leden wordt verlaagd | -- | -- | ja

## Bestellingen afrekenen en facturen aanmaken

Als huishoudens bestellen, worden de bedragen nog niet van hun rekeningen afgetrokken. Eerst wordt alleen hun beschikbare tegoed verlaagd. Pas als een bestelling afgerekend wordt, worden de bedragen voor deze bestelling van de Foodsoft-rekeningen van de huishoudens afgetrokken. Alleen daarvoor kun je nog aanpassingen doen, bijvoorbeeld als de levering van de bestelling afwijkt. Ook moet je de factuur van de producent aanmaken en aan de bestelling koppelen, zodat je kunt vergelijken of de bedragen van factuur en bestelling overeenkomen.

> Houd je aan de juiste volgorde: als een bestelling eenmaal afgerekend is, kan die niet meer aangepast worden.
{.is-warning}

Volg daarom strikt deze volgorde:

1. De bestelling aanpassen aan de werkelijk geleverde artikelen
2. In Foodsoft een factuur voor de bestelling aanmaken (zie hieronder voor details). Sturen de producenten één factuur voor meerdere bestellingen, wacht dan tot de factuur er is en maak in Foodsoft één gezamenlijke factuur voor deze bestellingen aan.
3. De gegevens van de factuur van de producent in Foodsoft invoeren en controleren: komen de bedragen van de bestelling/levering ("Totaal") en van de factuur gecorrigeerd voor statiegeld overeen?
4. De factuur via een overschrijving vanaf de bankrekening van de foodcoop betalen
5. De bankgegevens importeren en toewijzen: de factuur wordt in Foodsoft als betaald gemarkeerd
6. De bestelling afrekenen

## Benodigde rechten voor het beheren van bestellingen

- Bestellingen aanmaken, bewerken, sluiten en aanpassen, leveringen ontvangen, facturen aanmaken: **Bestellingen**. Gebruikers die alleen dit recht hebben, kunnen alleen bestellingen en facturen bewerken die ze zelf aangemaakt hebben.
- Voorraadbestellingen aanmaken: **Leveranciers** of **Artikelen**
- Bestellingen afrekenen: **Financiën**

Onder [Gebruikers beheren](/nl/documentation/admin/users) lees je hoe je rechten geeft.

# Bestellingen aanmaken

Er zijn twee soorten bestellingen, die op verschillende plaatsen aangemaakt worden:

- De foodcoopleden (huishoudens) bestellen bij een leverancier: "bestelling"
   - optioneel: (naast de huishoudens) bestelt de foodcoop bij de leverancier artikelen voor de voorraad: "aanvulbestelling"
- De foodcoopleden (huishoudens) bestellen uit de voorraad: "voorraadbestelling"

![Soorten bestellingen](/uploads-nl/admin-orders-lagerbestellung3.png){width=400}

> In Foodsoft heet ook de knop voor een aanvulbestelling "Voorraadbestelling". In deze documentatie gebruiken we "aanvulbestelling", zodat duidelijk is wat er bedoeld wordt.
{.is-info}

## Bestelling bij een leverancier

Zo maak je een bestelling bij een leverancier aan: **Bestellingen > Beheer bestellingen > Nieuwe bestelling openen** > kies de leverancier (hiervoor heb je het recht Bestellingen nodig)

![Een bestelling aanmaken](/uploads-nl/admin-orders-bestellung-anlegen1.png)

> *Kopieer* bespaart je werk bij regelmatige bestellingen. In het begin zijn dan echter alleen de artikelen van de gekopieerde bestelling opgenomen.
{.is-info}

> Foodsoft kan bestellingen nog niet automatisch aanmaken. Ook als een bestelling bijvoorbeeld iedere week precies hetzelfde is, moet je die toch iedere week opnieuw aanmaken.
{.is-info}

## Bestelling uit de voorraad

Zo maak je een bestelling voor foodcoopleden uit de [voorraad](/nl/documentation/admin/storage) van de foodcoop aan:
**Producten > Voorraad > Voorraadbestelling openen** (hiervoor heb je het recht Leveranciers of Artikelen nodig)

![Een voorraadbestelling aanmaken](/uploads-nl/admin-orders-lagerbestellung.png)

## Details van de bestelling

![Details van een nieuwe bestelling](/uploads-nl/admin-orders-neu-details.png)

### Bestelperiode: "Start op", "Sluit op"

Tijdens deze periode is een bestelling "open", dat wil zeggen dat huishoudens kunnen bestellen of hun bestelling kunnen wijzigen.
- Startdatum en -tijd ("Start op"): huidige datum en tijd, kan aangepast worden
- Sluitingsdatum en -tijd ("Sluit op"): leeg, of de datum en tijd van de eerstvolgende weekdag die onder *Administratie > Instellingen > Financiën* als standaard sluitingsmoment ingesteld is.

Als een bestelling gesloten is,

- kunnen de huishoudens hun bestelling niet meer wijzigen. Dat is meestal nodig omdat de bestellingen dan naar de leveranciers gestuurd worden, zodat er met wijzigingen geen rekening meer gehouden kan worden.
- kan de ophaaldag niet meer gewijzigd worden

### Ophaaldag

De ophaaldag is belangrijk als je ophaallijsten maakt met de functie *Bestellingen \> Ophaaldagen*, zodat alle bestellingen van een ophaaldag samen op de lijsten staan. De ophaaldag kan na het sluiten van de bestelling niet meer gewijzigd of ingesteld worden. We raden je daarom aan om pas een sluitingsdatum in te stellen of bestellingen te sluiten als ook de ophaaldag vaststaat.

### Sluitingsactie: opties voor wat er gebeurt als de bestelling sluit

![Sluitingsactie](/uploads-nl/admin-orders-bestellung-anlegen-endaktion.png)

- **Geen automatische actie:** de bestelling blijft open. Dat is handig als er een minimale bestelwaarde gehaald moet worden en je tot die tijd met de bestelling wilt wachten. Of als niet duidelijk is wanneer de levering precies komt (ophaaldag onbekend).
- **Bestelling sluiten**: de bestelling wordt automatisch gesloten en kan daarna niet meer geopend worden.
- **De bestelling sluiten en naar de leverancier verzenden:** Foodsoft stuurt de bestellijst automatisch als pdf-bijlage per e-mail naar de leverancier en naar het Foodsoft-lid.
- **De bestelling sluiten en naar de leverancier verzenden als de minimale bestelwaarde gehaald is**: je kunt voor iedere leverancier een minimale bestelwaarde instellen. Die wordt vergeleken met de brutowaarde van de bestelling, waar btw en statiegeld(!) bij inbegrepen zijn. Bij het bestellen zien de huishoudens dit minimum en hoeveel daarvan al gehaald is. Als de bestelling niet doorgaat, kun je het beste
  - een bericht sturen aan de huishoudens (optie "Verzenden naar leden die besteld hebben", zie [Communicatie](/nl/documentation/usage/communication)). Dat kan ook rechtstreeks met het briefpictogram bij het bewerken van de bestelling.
  - de bestelling op nul zetten onder *Bestellingen \> Beheer bestellingen \> Gesloten \> bestelling (zoek de regel van de betreffende bestelling) … \> Ontvangen* met *Alles op nul zetten* en *Bestelling ontvangen*. Er wordt dan niets in rekening gebracht, en in de bestellijsten (*Bestellingen \> Ophaaldagen*) staat "besteld: x, ontvangen: 0" in grijs in plaats van zwart. Doe dit het liefst zo snel mogelijk nadat de bestelling mislukt is, zodat het in de geprinte bestellijsten verwerkt is (zie hieronder).
  - Voorstel om dit te automatiseren: [*https://github.com/foodcoops/foodsoft/issues/858*](https://github.com/foodcoops/foodsoft/issues/858)

### Notitie

Opmerking bij de bestelling, die de leden bij het bestellen te zien krijgen.

![Notitie bij een nieuwe bestelling](/uploads-nl/admin-orders-neu-details-notiz.png)

### Artikelen voor de bestelling kiezen

Alleen de artikelen van de leverancier die op dit moment beschikbaar zijn, worden in de bestelling opgenomen (voorraad: hoeveelheid op voorraad \> 0).

> Als er later artikelen beschikbaar worden, toegevoegd worden of aan de voorraad geleverd worden, moet je de bestelling bewerken en de extra artikelen selecteren (of: "Alles selecteren" onder aan de lijst).
{.is-warning}

### De bestelling aanmaken

Met "Bestelling toevoegen" sla je de bestelling op. Je kunt die nog bewerken zolang ze niet gesloten is.

# Bestellingen bewerken

Zolang bestellingen niet gesloten zijn, kun je ze op de volgende manieren bewerken:
- *Bestellingen > Beheer bestellingen > bestelling > Bewerk* (bestellingen bij leveranciers en uit de voorraad)
- *Bestellingen > Beheer bestellingen > bestelling > Tonen > Bewerk* (bestellingen bij leveranciers en uit de voorraad)
- *Producten > leverancier > Recente bestellingen > datum van de bestelling > Bewerk* (alleen de laatste 10 bestellingen bij de leverancier)

Je kunt de start en sluiting van de bestelling, de sluitingsactie, de notitie en de beschikbare artikelen bewerken. Wijzig je de prijs of de eenheden van een artikel terwijl de bestelling open is, dan gelden die ook voor de bestelling, zie [Artikelen bijwerken](/nl/documentation/admin/suppliers#artikelen-bijwerken). Wijzigingen worden pas van kracht als je het bewerken afrondt met *Bestelling bijwerken*. Als je artikelen weghaalt die al besteld zijn, verschijnt er een waarschuwing die je moet bevestigen. Artikelen die na het aanmaken van de bestelling toegevoegd of beschikbaar gemaakt zijn, moeten in de bestelling geactiveerd worden; dat gebeurt niet automatisch.

Als bestellingen gesloten zijn, kunnen ze alleen nog aan de levering aangepast worden ("Ontvangen") en voor een nieuwe bestelling gekopieerd worden, maar niet meer bewerkt (hoe het toch kan, lees je onder *Een bestelling sluiten*).

# Bestellingen bekijken

## Overzicht van bestellingen

### Alle bestellingen
Je kunt beide soorten bestellingen (bij leveranciers en uit de voorraad) bekijken onder *Bestellingen > Beheer bestellingen > Tonen*. Ze staan chronologisch op sluitingsdatum, de laatste bestellingen bovenaan, en zijn onderverdeeld in de volgende delen:

- open (ook als de startdatum in de toekomst ligt en de bestelling nog niet algemeen zichtbaar is)
- gesloten
- afgerekend

Met de knop *Tonen* zie je de details van een bestelling.

### Bestellingen bij één leverancier
Je kunt de laatste 10 bestellingen bij een leverancier bekijken onder *Producten > leverancier > Recente bestellingen*. Bij iedere bestelling staan de volgende links:
- De **datum** (start op) opent de details van de bestelling
- De **status** opent de bijbehorende pagina *Financiën > Bestellingen afrekenen* van deze bestelling (hiervoor heb je het recht *Financiën* nodig!), zie *Bestellingen aanpassen* en *Een bestelling afrekenen*

## Details van een bestelling

![Een gesloten bestelling](/uploads-nl/admin-orders-anzeigen.png)

### Standaardweergave: artikeloverzicht
Je ziet de volledige artikellijst van de leverancier. Artikelen die niet besteld zijn, zijn grijs. Bestelde artikelen zijn groen, met de hoeveelheid die de leden in totaal besteld hebben en de volle colli die daardoor bij de leverancier besteld worden.

### Per huishouden
Voor ieder huishouden dat iets besteld heeft, is er een kop, gevolgd door de artikelen die dit huishouden besteld heeft.

### Per artikel
Voor ieder artikel (als er minstens 1 eenheid besteld is) is er een kop, gevolgd door de huishoudens en de eenheden die ieder daarvan besteld heeft.

## Aanvulbestelling bij een leverancier

Naast de bestellingen van de leden kun je aan een bestelling bij een leverancier een aanvulbestelling toevoegen (de foodcoop bestelt bij de leverancier om de voorraad aan te vullen). Dat doe je op de pagina met de details van de bestelling, zolang de bestelling nog open is, met de knop *Voorraadbestelling*. Deze artikelen staan dan ook op de bestellijst voor de leverancier, maar niet bij het afrekenen en bij het ontvangen van de bestelling(?). Als de artikelen geleverd zijn, moet je er ook een aparte levering aan de voorraad voor aanmaken, zodat ze aan de voorraad toegevoegd worden. Bij de factuur moet je dan zowel de bestelling als de (voorraad)levering opgeven.

![Aanvulbestelling](/uploads-nl/admin-orders-lagerbestellung2.png)

# Een bestelling sluiten

Een bestelling
- sluit automatisch als dat van tevoren ingesteld is (zie hierboven),
- moet handmatig gesloten worden als er geen automatische sluiting ingesteld is (zie hierboven),
- kan ook altijd handmatig gesloten worden met "Sluiten" (zowel na de sluitingsdatum, als ze nog open is, als voortijdig).

> De opties voor *wat er gebeurt als de bestelling sluit* (zie hierboven), zoals de bestelling naar de leverancier e-mailen, worden alleen uitgevoerd als de bestelling automatisch sluit. Ze worden niet uitgevoerd als je de bestelling eerder met de hand sluit.
{.is-info}

> "Sluiten" kan niet ongedaan gemaakt worden. De bestelling is dan geblokkeerd en kan niet meer gewijzigd worden (huishoudens kunnen hun bestellingen niet wijzigen). Het is niet mogelijk om het bestellen te hervatten.
{.is-warning}

## Een gesloten bestelling bewerken: de ophaaldag achteraf wijzigen
Je kunt een gesloten bestelling bewerken met de volgende truc:
1. open de betreffende bestelling
2. voeg in de adresbalk van de browser `/edit` toe

Bijvoorbeeld:
- Browser-URL om te bekijken: `https://foodsoft.example.org/example/orders/4014`
- Browser-URL om te bewerken: `https://foodsoft.example.org/example/orders/4014/edit`

Maar dit heeft eigenlijk alleen zin om de **ophaaldag** te wijzigen of toe te voegen.

> Als je *Sluit op* van een al gesloten bestelling op een datum in de toekomst zet, verandert de status van de bestelling niet. Die blijft gesloten, en er kan niets meer besteld worden.
{.is-warning}

> Er is een tijdelijke oplossing die de bijbehorende links toevoegt: [JavaScripts om Foodsoft-pagina's aan te passen](/nl/documentation/admin/setting-javascripts)
{.is-success}

![Links om de ophaaldag te bewerken](/uploads-nl/admin-orders-pickup-links.png)

# Bestellijsten voor leveranciers

- **Automatisch** door Foodsoft (zie hierboven bij het aanmaken van een bestelling: Sluitingsactie ... naar de leverancier verzenden): Foodsoft stuurt een e-mail naar de leverancier met een automatisch gemaakte bestellijst als pdf- en csv-bestand in de bijlage, met een kopie (CC) aan het lid dat de bestelling aangemaakt heeft.
- **Handmatig**:
    - Met de functie Beheer bestellingen > bestelling Tonen > **Verzenden naar leverancier**: ...
    - Bestellijsten downloaden (Bestellingen > Beheer bestellingen > bestelling Tonen > **Downloaden > Fax PDF/tekst/CSV**) en ze bijvoorbeeld per e-mail versturen

> De functie "Downloaden" is alleen beschikbaar bij gesloten bestellingen.
{.is-warning}

> De faxdownloads bevatten alleen artikelen die besteld zijn, en alleen de totale hoeveelheid in de [leverancierseenheid](/nl/documentation/admin/article-units) (bijvoorbeeld 2 kratten), zonder de informatie welk huishouden daarvan hoeveel besteld heeft.
{.is-info}

## De bestelling per e-mail naar de leverancier sturen

> Foodsoft stuurt de e-mail naar de leverancier en naar het e-mailadres van de gebruiker (CC en antwoordadres), en uit naam van de gebruiker die op dat moment ingelogd is. Er is echter ook gezien dat het e-mailadres en de naam gebruikt werden van de gebruiker die de bestelling aangemaakt had (Mirko 2025-05 - moet nog verder getest worden!).
{.is-warning}

> Volgens de broncode van Foodsoft in `app/controllers/orders_controller.rb` zou de gebruiker gebruikt moeten worden die op dat moment ingelogd is (methode `send_result_to_supplier`):
> `order.send_to_supplier!(@current_user)`
{.is-danger}

De e-mail bevat:

- Onderwerp: [*...foodcoop...*] Nieuwe bestelling voor *...leverancier...* (ophaaldag: 25-04-2025)
- Van: `Foodsoft <noreply@foodsoft.example.org>`
- Aan: *...e-mail van de leverancier...*
- cc: *...e-mail van de gebruiker...*
- Antwoordadres: *...e-mail van de gebruiker...*

> Goeiedag,
>
> ...foodcoop... wil graag een bestelling plaatsen.
>
> Een PDF en spreadsheet vindt u in bijlage.
>
> Met vriendelijke groet,
> *...voor- en achternaam van de gebruiker...*
> *...foodcoop...*
>
> \--
> Foodsoft: `https://foodsoft.example.org/...`
> Foodcoop: `http://www...`

## Voorbeeld van de fax-pdf

![Een bestellijst downloaden](/uploads-nl/admin-orders-bestellung-download.png)

De lijst bevat artikelnummer, aantal, eenheid, naam, prijs per eenheid en subtotaal. In dit voorbeeld hebben de artikelen geen artikelnummers, dus de eerste kolom ontbreekt.

> De leverancier print deze lijst en noteert er met de hand op hoeveel er werkelijk geleverd is als er afwijkingen zijn. Zo wordt de bestellijst de pakbon en komt die met de levering terug naar de foodcoop.

![Fax PDF](/uploads-nl/admin-orders-faxpdf.png)

> De artikelen zijn alfabetisch op naam gesorteerd. Anders dan in de lijsten bij het bestellen zijn ze niet op categorie gesorteerd. Pas op bij vergelijkbare producten in verschillende categorieën, bijvoorbeeld sla (categorie groente) en sla (categorie planten).
{.is-warning}

> De opties "Huishoudens/Artikelen/Matrix PDF" bevatten interne informatie van de foodcoop (welk huishouden hoeveel van welk artikel besteld heeft), die normaal gesproken niet van belang is voor de leverancier.
{.is-info}

# Bestellijsten voor de foodcoop

De foodcoop heeft bestellijsten nodig om de leveringen over de huishoudens te verdelen.
- Voor afzonderlijke bestellingen met *Bestellingen > Beheer bestellingen > bestelling Tonen > Downloaden > Huishoudens/Artikelen/Matrix PDF*
- Voor alle bestellingen van een ophaaldag kun je beter Bestellingen > [Ophaaldagen](/nl/documentation/usage/order) gebruiken

> Voor de functie "Ophaaldagen" heb je het bijbehorende recht nodig. Vraag het aan een beheerder van jullie Foodsoft.
{.is-warning}

## Huishoudens PDF

In een Huishoudens PDF zijn de bestelde artikelen per huishouden gegroepeerd. Deze lijst is ideaal voor leden die hun bestelling ophalen.

De hoeveelheden staan in de eenheid [waarin afgerekend wordt](/nl/documentation/admin/article-units#wordt-afgerekend-per). Dat geldt ook voor de Artikelen PDF.

![Huishoudens PDF](/uploads-nl/admin-orders-gruppenpdf.png)

## Artikelen PDF
In een Artikelen PDF zijn de bestellingen per artikel gegroepeerd. Deze lijst is ideaal om de artikelen over de leden te verdelen.

![Artikelen PDF](/uploads-nl/admin-orders-artikelpdf.png)

## Matrix PDF

De matrix combineert de weergave per huishouden en per artikel in één tabel, met een rij voor ieder artikel en een kolom voor ieder huishouden. In de cellen staan de bestelde hoeveelheden. Naast de matrix is er ook een *Artikeloverzicht*.

![Matrix PDF](/uploads-nl/admin-orders-matrixpdf-2.png){.align-center}

## Fax PDF
De Fax PDF is een lijst met de totale bestelde hoeveelheden, zonder te laten zien welke huishoudens wat besteld hebben. Je kunt die gebruiken om de bestelling nog een keer naar de leverancier te sturen (als het origineel kwijtgeraakt is), of om de levering te controleren.

![Fax PDF](/uploads-nl/admin-orders-faxpdf.png)

# Bestellingen aanpassen aan de levering

Wat geleverd wordt, is niet altijd precies wat er besteld is. Soms zijn artikelen niet meer of maar beperkt beschikbaar, en worden ze daarom niet geleverd of door andere vervangen. Of de leverancier maakt een fout. Er kunnen dus zowel meer als minder artikelen geleverd worden dan besteld.

> Gebruik je Foodsoft niet voor je boekhouding, dan kun je deze stap overslaan en de bestelling meteen afrekenen. Afrekenen is belangrijk zodat bestellingen als afgerond gelden en Foodsoft ze ook zo kan behandelen (en niet meer toont). En als jullie later toch besluiten om Foodsoft voor je boekhouding te gebruiken, kun je netjes overstappen. Anders zouden jullie alle eerdere bestellingen achteraf moeten afrekenen.
{.is-info}

Alleen als je Foodsoft ook voor je boekhouding gebruikt, is het belangrijk om de bestellingen aan te passen aan de werkelijke levering, zodat
- de factuur van de leverancier overeenkomt met het totaal van de bestelling in Foodsoft, en
- de bedragen die van het tegoed van de leden afgetrokken worden, overeenkomen met wat ze werkelijk gekregen hebben.

> Als een bestelling gesloten wordt, wordt voor ieder artikel de som van de door de huishoudens bestelde hoeveelheden berekend en als aparte waarde in Foodsoft opgeslagen, zodat die bijvoorbeeld naar de leverancier gestuurd kan worden. Vanaf dat moment wordt deze totale hoeveelheid van een artikel niet meer automatisch aangepast aan de afzonderlijke hoeveelheden van de huishoudens, of omgekeerd!
{.is-warning}

Voor de aanpassingen die hieronder beschreven staan, moet je dus vaak zowel de totale hoeveelheid (*Ontvangen*) als de hoeveelheden van de huishoudens aanpassen, en ervoor zorgen dat het totaal altijd gelijk is aan de som van de afzonderlijke huishoudens, want
- met de **totale hoeveelheid** wordt de waarde van de bestelling berekend, die bijvoorbeeld bij de factuur staat en met het factuurbedrag zou moeten overeenkomen, en
- met de **hoeveelheden van de afzonderlijke huishoudens** wordt berekend hoeveel er bij het afrekenen van de bestelling van de Foodsoft-rekeningen van de huishoudens afgetrokken wordt.

Bij het afrekenen laat een rood vraagteken zien dat het totaal afwijkt van de som van de afzonderlijke bestellingen.

## Bestellingen ontvangen

Klik onder *Bestellingen > Beheer bestellingen* bij de gesloten bestelling op *Ontvangen*. Voer bij artikelen waarvan een andere hoeveelheid geleverd is dan besteld, de geleverde hoeveelheid in bij *Geleverd*.

![Een bestelling ontvangen](/uploads-nl/admin-orders-empfang.png)

> Let op de eenheid rechts van het veld. Dat is de eenheid [waarin afgerekend wordt](/nl/documentation/admin/article-units#wordt-afgerekend-per), en niet altijd de eenheid waarin het artikel besteld is. Op de afbeelding zijn 2 verpakkingen met elk 10 eieren besteld. Als ze allebei geleverd zijn, voer je **20** stuks in, niet 2.
{.is-warning}

- Met de knop naast het veld kun je **eenheden omrekenen**, bijvoorbeeld het aantal zakken naar kilogram.
- Je kunt ook **decimale getallen** invoeren, bijvoorbeeld 4,3 kg kool.
- Is de geleverde hoeveelheid gelijk aan de bestelde hoeveelheid, dan kun je het **veld leeg laten**. We raden je toch aan om alle velden in te vullen, omdat je dan goed kunt zien of alle hoeveelheden gecontroleerd zijn.
- Als de hele bestelling niet doorgegaan is (bijvoorbeeld omdat de minimale bestelwaarde niet gehaald is), kun je de functie *Alles op nul zetten* gebruiken.
- Is er iets geleverd wat niemand besteld heeft, dan kun je dat toevoegen met *Artikel toevoegen*.

Is er meer geleverd dan besteld, dan krijgen huishoudens met een tolerantie er meer van. Wil je dat niet, haal dan onder de lijst het vinkje weg bij *verdelen over tolerantie van leden*.

Klik daarna op *Bestelling ontvangen*.

> Artikelen die besteld, maar niet geleverd zijn, staan daarna alleen nog in de Huishoudens PDF.
{.is-info}

## Aanvulbestelling

Als er in een bestelling ook iets voor de voorraad besteld is (zie hierboven: *Aanvulbestelling bij een leverancier*):
1. Maak een [voorraadlevering](/nl/documentation/admin/storage) aan voor de bijbehorende artikelen
1. Haal de artikelen die aan de voorraad geleverd zijn uit de bestelling: zowel de totale hoeveelheid met *Bestelling ontvangen* als de *aanvulbestelling* (zie *Bestellingen van leden aanpassen*).

> Anders zou de voorraadlevering twee keer meetellen in de factuurbalans: één keer in de waarde van de bestelling (hoewel de aanvulbestelling bij het afrekenen van de bestelling bij niemand in rekening gebracht wordt), en één keer in de voorraadlevering. Dit zou niet nodig zijn als Foodsoft de waarde van de aanvulbestelling niet zou meetellen bij het berekenen van het totaal van de bestelling. **Maak een issue aan op GitHub of, nog beter, een Foodsoft-pull request!**
{.is-danger}

## Bestellingen van leden aanpassen

> Voor deze functie heb je het recht *Financiën* nodig!
{.is-warning}

Onder *Beheer bestellingen > Gesloten > Tonen > Per huishouden/Per artikel* of onder *Financiën > Bestellingen afrekenen* kun je aanpassen hoe de geleverde artikelen over de huishoudens verdeeld worden.

In het beheer van bestellingen:

![Bestellingen van leden aanpassen](/uploads-nl/admin-orders-bestellung-anpassen.png)

In het voorbeeld hierboven hebben 3 huishoudens samen 5 kg appels besteld. Er is 5,4 kg geleverd. Het huishouden "Woongroep" neemt de extra hoeveelheid, dus voer je daar bij *Ontvangen* **1,4** in plaats van 1 in.

> Accepteert je browser geen komma als decimaalteken, gebruik dan een punt.
{.is-info}

> De wijzigingen worden meteen opgeslagen.
{.is-info}

Bij het afrekenen ziet het er zo uit:

![Een bestelling afrekenen](/uploads-nl/abrechnung.png)

Het rode vraagteken laat zien dat de geleverde hoeveelheid nog niet overeenkomt met de som van de huishoudens. Het verdwijnt zodra alles verdeeld is.

In de bestellijsten zijn de gewijzigde hoeveelheden verwerkt (Besteld => *Ontvangen*, *Prijs* hoort bij de hoeveelheid *Ontvangen*) als je ze na de aanpassing maakt of print:

![Artikelen PDF na de aanpassing](/uploads-nl/admin-orders-bestellung-anpassen-pdf.png)

Bij het afrekenen van de bestelling wordt dan bij de huishoudens de hoeveelheid in rekening gebracht die ze werkelijk gekregen hebben.

Je kunt hier hoeveelheden alleen herverdelen, dus moet je deze volgorde aanhouden:
1. *Bestelling ontvangen*: voer voor ieder artikel de totale ontvangen hoeveelheid in
2. Pas de verdeling over de huishoudens aan. De eerder ingevoerde totale hoeveelheid moet gelijk blijven.

> De functie *Ontvangen* overschrijft een eerder ingevoerde herverdeling van artikelen over de huishoudens met de oorspronkelijk bestelde hoeveelheden. Nadat je hoeveelheden over de huishoudens herverdeeld hebt, kun je de totale ontvangen hoeveelheid alleen nog wijzigen met *Financiën > Bestellingen afrekenen > Artikel bewerken*.
{.is-warning}

> In het beheer van bestellingen kun je alleen de hoeveelheden wijzigen van huishoudens die iets besteld hebben. Huishoudens die niets besteld hebben, staan er niet bij. Is er bijvoorbeeld te veel geleverd en wil een huishouden dat niets besteld heeft er iets van overnemen, dan kun je dit huishouden toevoegen onder *Financiën > Bestellingen afrekenen*.
{.is-info}

## Artikelgegevens aanpassen

Soms veranderen bijvoorbeeld artikelprijzen tussen bestelling en levering, en moeten ze in een gesloten, maar nog niet afgerekende bestelling gecorrigeerd worden, zodat ze overeenkomen met de factuur. Onder *Financiën > Bestellingen afrekenen* kun je ieder artikel met *Bewerk* wijzigen:

![Een artikel bewerken bij het afrekenen](/uploads-nl/admin-orders-artikel-abrechnen.png)

- In eerste instantie gelden prijs, btw, statiegeld en eenheden **alleen voor deze bestelling**.
- Vink je *Huidige prijs overal bijwerken* aan, dan worden ze ook gewijzigd in de artikellijst van de leverancier en in lopende bestellingen.
- De naam kun je hier niet wijzigen, maar alleen [bij het artikel zelf](/nl/documentation/admin/suppliers#artikelen-bijwerken).

Andere gesloten en afgerekende bestellingen blijven altijd ongewijzigd. Ze behouden de namen, eenheden en prijzen die golden toen ze gesloten werden.

## Vervoerskosten toevoegen

> Voor deze functie heb je het recht *Financiën* nodig!
{.is-warning}

Sommige producenten berekenen vervoerskosten per levering, soms ook afhankelijk van het totaal van de bestelling. Je kunt de werkelijke vervoerskosten van iedere bestelling achteraf eerlijk over alle huishoudens verdelen:

1. *Financiën > Bestellingen afrekenen*
2. Kies de bestelling
3. Rechtsboven *Artikel toevoegen > Vervoerskosten bewerken*

![Menu-onderdeel voor de vervoerskosten](/uploads-nl/admin-finances-order-transportkosten-bearbeiten1.png)

4. Voer de totale vervoerskosten voor de bestelling in, inclusief btw (producenten vermelden op hun facturen vaak het nettobedrag en tellen de btw pas bij het eindbedrag op). Een negatief bedrag kan ook, bijvoorbeeld om vervoerskosten af te trekken als er al te veel in de artikelprijzen inbegrepen was.

![De vervoerskosten invoeren](/uploads-nl/admin-finances-order-transportkosten-bearbeiten2.png)

5. Kies hoe de vervoerskosten verdeeld worden:
   1. **De kosten niet verdelen**: de foodcoop betaalt de vervoerskosten
   2. **Ieder huishouden betaalt hetzelfde bedrag**: geldt voor ieder huishouden dat iets besteld heeft; bij andere huishoudens wordt niets in rekening gebracht
   3. **De kosten over het orderbedrag verdelen**: hoe duurder de bestelling van een huishouden, hoe meer het betaalt; bij andere huishoudens wordt niets in rekening gebracht
   4. **De kosten over het aantal ontvangen artikelen verdelen**: hoe meer artikelen een huishouden gekregen heeft, hoe meer het betaalt; bij andere huishoudens wordt niets in rekening gebracht
6. Opslaan
7. *Weergaveopties > Overzicht per huishouden*: laat het aandeel van ieder huishouden in de vervoerskosten zien
8. Zolang de bestelling nog niet afgerekend is, kun je dit vanaf stap 3 herhalen om correcties te maken, nadat je de weergaveoptie teruggezet hebt op *Bestelling bewerken*.

> Als je de bestelling onder *Financiën > Bestellingen afrekenen* wijzigt, moet je de vervoerskosten opnieuw berekenen, omdat ze niet automatisch aangepast worden.
{.is-info}

> Onder [Facturen](/nl/documentation/admin/finances/invoices) lees je hoe de vervoerskosten verwerkt worden als je facturen bekijkt.
{.is-info}

> Sinds maart 2021 was er een fout waardoor vervoerskosten bij het afrekenen van bestellingen niet van de rekeningen van de leden afgetrokken werden (zie https://github.com/foodcoops/foodsoft/issues/861). Die is op 20 oktober 2021 verholpen. Vervoerskosten die in deze periode aangemaakt zijn, moeten vóór het afrekenen van de bestelling opnieuw bewerkt worden, zodat ze goed verwerkt worden. De vervoerskosten van al afgerekende bestellingen kunnen achteraf alleen met handmatige rekeningtransacties toegevoegd worden.
{.is-success}

# Een bestelling afrekenen

Als huishoudens bestellen, worden de bedragen nog niet van hun rekeningen afgetrokken. Eerst wordt alleen hun beschikbare tegoed verlaagd. Pas als een bestelling afgerekend wordt, worden de bedragen voor deze bestelling van de Foodsoft-rekeningen van de huishoudens afgetrokken. Alleen daarvoor kun je nog aanpassingen doen, bijvoorbeeld als de levering van de bestelling afwijkt. Ook moet je de factuur van de producent aanmaken en aan de bestelling koppelen, zodat je kunt vergelijken of de bedragen van factuur en bestelling overeenkomen.

De bestelling mag pas afgerekend worden als ook de [factuur](/nl/documentation/admin/finances/invoices) aangemaakt is en het liefst al betaald, of in ieder geval voor betaling vrijgegeven is.

> Als een bestelling afgerekend is, kun je er geen factuur meer voor aanmaken. Je kunt wel een factuur aanmaken, maar je kunt de afgerekende bestelling niet meer selecteren om die aan de factuur te koppelen.
{.is-warning}

> In een testinstallatie was het mogelijk om ook na het afrekenen van de bestelling nog een factuur aan te maken (2 oktober 2021, Mirko)
{.is-success}

Een bestelling afrekenen bestaat in Foodsoft uit twee stappen, die een beetje verwarrend dezelfde naam hebben:

1. **Het afrekenen van de bestelling voorbereiden**: de bestelling aanpassen (werkelijk ontvangen artikelen, een verdeling over de huishoudens die van de bestelling afwijkt, gewijzigde artikelprijzen, vervoerskosten toevoegen, ...)
2. **De bestelling definitief afrekenen**: op de pagina van stap 1 staat nog een knop *Afrekenen*, waarmee de bestelling definitief afgerekend wordt. De bijbehorende bedragen worden dan definitief van het tegoed van de huishoudens afgetrokken, en de bestelling kan niet meer gewijzigd worden.

## Het afrekenen van de bestelling voorbereiden

Klik in de lijst *Financiën > Bestellingen afrekenen* bij de betreffende bestelling op *afrekenen* of op de datumlink. In deze stap bereid je het afrekenen van de bestelling voor en kun je er nog wijzigingen in aanbrengen. Alle wijzigingen aan de bestelling worden automatisch opgeslagen (er is geen functie *Annuleren*!), maar er wordt nog niets van het tegoed van de huishoudens afgetrokken. Je kunt ook meerdere keren terugkomen en verdere wijzigingen aanbrengen, zolang je stap 2, *Afrekenen* (definitief), niet uitgevoerd hebt.

In het begin zie je alleen een lijst met alle bestelde artikelen en hun totale kosten. Klik je op de naam van een artikel, dan verschijnt of verdwijnt er een lijst met de huishoudens die dit artikel besteld hebben, met de hoeveelheid die ieder daarvan *Ontvangen* heeft. In de eerste regel staat een knop *Huishouden toevoegen*, voor het geval een huishouden iets gekregen heeft zonder iets besteld te hebben.

Je kunt de hoeveelheid *Ontvangen* wijzigen met de knoppen +/- of door een getal in te voeren. Je kunt ook **decimale getallen** invoeren. De hoeveelheden staan in de eenheid [waarin afgerekend wordt](/nl/documentation/admin/article-units#wordt-afgerekend-per). Met de knop naast het veld kun je andere eenheden omrekenen. Bovenaan in de kolommen *Netto* en *Bruto* staat de prijs voor een hele leverancierseenheid, bijvoorbeeld voor de krat.

Artikelen met een wisselend gewicht zijn het makkelijkst te verwerken als ze per gram of kilogram afgerekend worden:

> **Voorbeeld: werkelijk gewicht bekend**
>
> Twee huishoudens hebben ieder 1 kool besteld. In Foodsoft kost die € 3,00 voor 2 kg en wordt die per kilogram afgerekend. De weegschaal geeft 1,8 kg en 2,5 kg aan.
> - Bij *Ontvangen* voer je 4,3 kg in.
> - Bij de huishoudens voer je 1,8 en 2,5 in.
> - Foodsoft rekent 4,3 kg \* € 1,50 = € 6,45.

> **Voorbeeld: werkelijke kosten bekend**
>
> Er zijn 2 stukken kaas besteld, die in Foodsoft € 10,00 voor 500 g kosten, dus € 20 per kg. Ze worden per kilogram afgerekend. Volgens de etiketten kosten de stukken kaas € 9,50 en € 9,10.
> - Omrekenen naar kilogram: € 9,50 / € 20 = 0,475 kg en € 9,10 / € 20 = 0,455 kg
> - Foodsoft rekent 0,93 kg \* € 20 = € 18,60.

> Als het totaal van een artikel verandert doordat je de verdeling aanpast, moet je ook de totale hoeveelheid aanpassen zodat alles klopt: ofwel vóór de aanpassingen met *Bestellingen > Beheer bestellingen > Bestelling ontvangen*, ofwel daarna met *Artikel bewerken* bij het afrekenen.
{.is-warning}

## De bestelling definitief afrekenen

1. Menu *Financiën > Bestellingen afrekenen*
1. Zoek de bestelling in de lijst en klik in deze regel op de link van de leverancier of op "afrekenen"
1. *Afrekenen*
1. Bevestigen (er is geen weg terug!)

# Een bestelling verwijderen

Verwijder een bestelling alleen als die per ongeluk aangemaakt is en er het liefst nog niets besteld is.

> Is het mogelijk om een lopende bestelling te verwijderen waarin al iets besteld is?
{.is-danger}

> Verwijder nooit bestellingen die met succes uitgevoerd zijn. Bewaar ze voor de boekhouding en zodat je later dingen kunt nakijken.
{.is-warning}

> Als een bestelling al gesloten is, maar de levering niet doorgaat (bijvoorbeeld omdat de minimale bestelwaarde niet gehaald is), kun je beter met de functie "Ontvangen" alle ontvangen hoeveelheden op nul zetten (één klik) dan de bestelling verwijderen. Er wordt dan niets van het tegoed van de leden afgetrokken, maar in de bestellijsten staat "besteld: X, ontvangen: 0". De bestelling "verdwijnt" dus niet zomaar, maar het is duidelijk dat die niet doorgegaan is.
{.is-info}
