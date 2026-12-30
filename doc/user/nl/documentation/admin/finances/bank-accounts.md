---
title: Een bankrekening aan Foodsoft koppelen
description: >-
  Nieuwe en bestaande overschrijvingen automatisch registreren (menu:
  "Financiën" > "Bankrekeningen")
---

# Inleiding

## Wat maakt de bankkoppeling mogelijk?

Foodsoft kan optioneel met een bank verbonden worden. Als dat ingesteld is, kan Foodsoft de transacties van de bankrekeningen van de vereniging importeren, facturen betalen en ze als betaald markeren.

Dat heeft de volgende voordelen:
- Foodsoft kan **overschrijvingen van leden** naar de bankrekening van de vereniging automatisch aan hun betalingsreferenties herkennen en aan de huishoudens toewijzen. Je hoeft bijvoorbeeld besteltegoed of contributie dus niet meer met de hand in Foodsoft bij de huishoudens bij te schrijven.
- Je kunt **facturen** rechtstreeks vanuit Foodsoft betalen. Foodsoft herkent overschrijvingen die je bij het internetbankieren doet, wijst ze aan de factuur toe en markeert die als betaald.
- Interne kruisverwijzingen, **financiële links** genoemd, worden (gedeeltelijk) automatisch aangemaakt. Ze koppelen transacties aan elkaar, zodat je die altijd kunt herleiden. Als alle banktransacties, financiële transacties en facturen met een financiële link gekoppeld zijn, heb je een controleerbare (eenvoudige) dubbele boekhouding.
    - Dat bespaart je externe boekhoudsoftware of alles dubbel opschrijven.
    - Samen met aparte financiële-transactietypen, zoals derdengelden en vereniging, is zo een nette boekhouding mogelijk met maar één bankrekening.
- Ook **meerdere bankrekeningen** worden ondersteund.

> Foodsoft wordt met de bank verbonden door aparte software buiten Foodsoft. Die heet **Bankproxy**, en je kunt die hier bekijken en eraan meewerken:
> https://github.com/bankproxy/bankproxy
{.is-info}

## Ondersteunde banken

Afhankelijk van de bank en van hoe goed de bankkoppeling die ondersteunt, worden de banktransacties handmatig/halfautomatisch of automatisch geïmporteerd.

> Omdat er nog altijd geen gemeenschappelijke standaard bestaat voor de communicatie met systemen voor internetbankieren, en die communicatie op een paar uitzonderingen na niet gedocumenteerd of openbaar is, moet de bankkoppeling voor iedere bank aangepast worden. Dat gebeurt meestal door de communicatie tussen de webbrowser en de server van de bank "af te luisteren" en vraagt behoorlijk wat vakkennis.
{.is-info}

De [documentatie van Bankproxy](https://bankproxy.github.io/connectors/) geeft een overzicht van de ondersteunde banken. Tot nu toe zijn dat vooral Oostenrijkse. Staat jullie bank er niet bij, dan [moet er eerst een koppeling voor gemaakt worden](#hoe-kan-er-een-koppeling-voor-een-nieuwe-bank-gemaakt-worden).

Afhankelijk van de bank werkt het importeren op een van de volgende twee manieren:

- **Volautomatisch**: Foodsoft importeert de transacties regelmatig op de achtergrond. De verbinding met de bank moet af en toe [opnieuw bevestigd](#automatische-import) worden.
- **Halfautomatisch**: een lid met financiële rechten start de import via *Financiën > Bankrekeningen > Importeren*. Meestal is daarvoor tweestapsverificatie nodig.

### Implementatie met Bankproxy

Foodsoft wordt met banken verbonden door onafhankelijke software die *Bankproxy* heet, en die in principe ook door andere systemen gebruikt kan worden (bijvoorbeeld andere bestelsoftware dan Foodsoft).

De aanpassingen voor iedere bank staan in de submap `tasks` van Bankproxy:

https://github.com/bankproxy/bankproxy/tree/main/src/tasks

### Hoe kan er een koppeling voor een nieuwe bank gemaakt worden?
Bankproxy bootst de communicatie tussen het internetbankieren en de server van de bank na. Als iemand toegang heeft tot het internetbankieren, kan die persoon deze communicatie (HTTPS GET-/POST-verzoeken) volgen en analyseren met de netwerkanalyse in de ontwikkelaarstools van de browser. Daaruit kan een TypeScript-script gemaakt worden dat de stappen uitvoert die voor de bankkoppeling nodig zijn (authenticatie, nieuwe transacties ophalen, overschrijvingen doen). Het helpt om Foodsoft en Bankproxy daarvoor lokaal te installeren.

## Financiële links

Banktransacties kunnen gekoppeld worden aan
- [Foodsoft-rekeningtransacties](/nl/documentation/admin/finances/accounts)
- [Facturen](/nl/documentation/admin/finances/invoices)
- andere banktransacties

Foodsoft maakt de meeste van deze links automatisch aan. In sommige gevallen kan het handig of nodig zijn om ze met de hand aan te maken of te bewerken.

## Betalingsreferenties

Als er in het veld *betalingskenmerk* of *omschrijving* van een overschrijving een betalingsreferentie staat, kan Foodsoft de binnengekomen betalingen na het importeren van de banktransacties automatisch aan de rekeningen van de leden toewijzen en de bijbehorende transacties aanmaken.

> Betalingsreferenties gebruiken bespaart je foodcoop veel werk!
{.is-success}

Ieder lid vindt de eigen betalingsreferentie-calculator in het [uitklapmenu van de profielnaam](/nl/documentation/usage/profile-ordergroup).

> Het menu-onderdeel *Betalingsreferentie-calculator* wordt pas getoond als er [*klassen en typen van financiële transacties*](/nl/documentation/admin/finances/accounts) met minstens één korte naam van een transactietype aangemaakt zijn, er minstens één bankrekening toegevoegd is, en je daarna bij Foodsoft uitgelogd en weer ingelogd bent.
{.is-info}

Meer informatie over betalingsreferenties:
- [Betalingsreferentie-calculator](/nl/documentation/usage/profile-ordergroup#betalingsreferentie-calculator) Hoe leden hun betalingsreferenties kunnen maken, voorbeelden, veelgemaakte fouten
- [Transactieklassen](/nl/documentation/admin/finances/accounts) Wat er ingesteld moet worden om betalingsreferenties te kunnen gebruiken
- [De naam van de rekeninghouder en een QR-code toevoegen](/nl/documentation/admin/setting-javascripts) Sinds 2025 moet bij overschrijvingen de naam van de ontvanger gecontroleerd worden. Met deze uitbreiding kun je die naam toevoegen. Je kunt ook een QR-code tonen om met de bankapp te scannen, zodat de gegevens van de overschrijving (ontvanger, IBAN, bedrag, betalingsreferentie) automatisch ingevuld worden.
{.links-list}

# Een bankrekening in Foodsoft instellen

Om een bankrekening in Foodsoft in te stellen, zijn de volgende stappen nodig:
1. Een bankproxy aanmaken
1. Een betalingsdienst aanmaken
1. Een bankrekening aanmaken

Deze stappen moeten voor iedere bankrekening uitgevoerd worden, zoals hieronder beschreven.

> Je kunt ook meerdere bankrekeningen instellen.
{.is-info}

> Als het IBAN van een bankrekening verandert, moet je een nieuwe bankproxy instellen!
{.is-warning}

## Een bankproxy aanmaken

1. Open de beheerpagina van jullie Bankproxy, bijvoorbeeld `https://bankproxy.example.org/admin`. Als jullie die niet zelf beheren, kun je het adres krijgen van wie jullie Foodsoft-server beheert.
1. Klik op *Authorize*
1. Voer onder *Create* een naam in (bijvoorbeeld Foodcoop XY betaalrekening) en kies het type dat bij jullie bank past.
1. Afhankelijk van het type moet je dan de extra velden invullen. Die zijn gedocumenteerd op https://bankproxy.github.io/connectors/.
1. Nadat je op *Create* geklikt hebt, worden de toegangsgegevens getoond. In Foodsoft heb je het deel naast *Authorization:* nodig. Het begint met *Basic*, gevolgd door een spatie en een reeks letters en cijfers met een = aan het einde. Je kunt het meteen naar het klembord kopiëren.

## Een betalingsdienst aanmaken
Nu moet je in Foodsoft onder *Administratie > Financiën* een nieuwe betalingsdienst aanmaken.
- Kies een willekeurige *Naam* (bijvoorbeeld betaalrekening).
- Voer als *URL* het adres van jullie Bankproxy in, bijvoorbeeld `https://bankproxy.example.org`, en
- plak bij *Autorisatiekoptekst* de tekst die je in de vorige stap naar het klembord gekopieerd hebt.
- Als een automatische import mogelijk is (dat hangt af van de bank), kun je bij *Gebruiker voor de automatische import* de gebruiker invoeren die de toegang configureert. Die krijgt ook een e-mail als een automatische import mislukt. Anders kun je het veld leeg laten.

## Een bankrekening aanmaken

Om een bankrekening aan te maken, heb je beheerrechten nodig. Kies *Administratie > Financiën > Nieuwe bankrekening toevoegen*. Er verschijnt een dialoogvenster met de volgende velden, die voor zichzelf spreken:
- Naam\*,
- IBAN\*,
- Omschrijving
- Tegoed: voer hier eenmalig het huidige saldo van de bankrekening in. Foodsoft heeft dat nodig om met toekomstige transacties het actuele saldo te berekenen en te tonen.
- Bank gateway: kies de betalingsdienst die je eerder aangemaakt hebt.
- Startdatum voor import: vanaf wanneer de bank transacties moet leveren. Als je het veld leeg laat, zijn dat de laatste 12 maanden. Het heeft alleen effect zolang er nog niets geïmporteerd is.

![Een bankrekening aanmaken](/uploads-nl/admin-finances-bank-accounts-konto-anlegen.png)

Met *Bankrekening toevoegen* maak je de bankrekening in Foodsoft aan.

> De inloggegevens voor het internetbankieren van de bankrekening hoef je pas in te voeren als je de bankgegevens importeert, zie hieronder.
{.is-info}

> Als je dat nog niet gedaan hebt, kun je ook het beste [transactieklassen en -typen](/nl/documentation/admin/finances/accounts) instellen, zodat je betalingsreferenties kunt gebruiken.
{.is-info}

## Het betalen van facturen instellen

Om [facturen vanuit Foodsoft te kunnen betalen](#facturen-betalen), moet Foodsoft weten vanaf welke bankrekening ze betaald worden:

1. Bewerk onder *Administratie > Financiën* bij de leverancierscategorieën de categorie, bijvoorbeeld *Consumptie*, en kies de bankrekening.
2. Voer bij iedere [leverancier](/nl/documentation/admin/suppliers#iban) de categorie en het IBAN in.

## Bijzondere gevallen

### Een andere Foodsoft-installatie koppelen

Je kunt ook een dummy-bankkoppeling aanmaken om een andere Foodsoft-installatie te koppelen, bijvoorbeeld die van een overkoepelende organisatie waarbij jullie foodcoop tegoed heeft:

#### 1. De OAuth-gegevens ophalen van de Foodsoft die gekoppeld moet worden

> Hiervoor heb je beheerrechten nodig voor de Foodsoft die je wilt koppelen.
{.is-warning}

Klik in de Foodsoft die je wilt koppelen op Administratie -> Instellingen -> Apps (rechtsboven). Maak een nieuwe applicatie\* aan of open een bestaande Foodsoft-applicatie, als die er is (klik op de naam). Voor de volgende stap heb je de **applicatie-ID** en het **geheim** (secret) nodig.

\* Voorbeeldgegevens voor een nieuwe applicatie:
- Naam: `Foodsoft`
- Redirect-URI:
  `https://foodsoft.example.org/`
  `https://bankproxy.example.org/callback`
- Vertrouwelijk (confidential): false (niet aangevinkt)
- Scopes: leeg laten

#### 2. Bankproxy configureren

Open de beheerinterface van Bankproxy (bijvoorbeeld `https://bankproxy.example.org/admin`) en klik op `Authorize`. Voer onder *Create* een willekeurige naam in en kies `net.foodcoops.foodsoft` als *Type*. Er verschijnen dan extra velden, die je als volgt invult:
- IBAN: een dummy-IBAN, bijvoorbeeld `ZZ75FOODSOFT`
- InstanceURL: bijvoorbeeld `https://foodsoft.example.org/umbrella`
- OAuthClientId: applicatie-ID uit de stap hierboven
- OAuthClientSecret: geheim uit de stap hierboven

Nadat je op Create geklikt hebt, verschijnen onderaan de toegangsgegevens van Bankproxy. Kopieer de tekst naast *Authorization*, want die heb je in Foodsoft nodig.

#### 3. Een betalingsdienst in je eigen Foodsoft aanmaken

Open je eigen Foodsoft en klik op Administratie → Financiën. Klik rechtsboven op *Nieuwe betalingsdienst toevoegen* en voer de volgende gegevens in:
- Naam: bijvoorbeeld overkoepelende organisatie
- URL: bijvoorbeeld `https://bankproxy.example.org`
- Autorisatiekoptekst: de hierboven gekopieerde tekst, vanaf (en inclusief) *Basic*
- Gebruiker voor de automatische import: de persoon die later op "Importeren" zal klikken (meestal jijzelf).

#### 4. Een dummy-bankrekening in je eigen Foodsoft aanmaken

Ook onder Administratie → Financiën: klik rechtsboven op *Nieuwe bankrekening toevoegen*.
- Naam: bijvoorbeeld overkoepelende organisatie tegoed/contributie
- IBAN: `ZZ75FOODSOFT` (of iets dergelijks, dummy)
- Bank gateway: kies de betalingsdienst die je zojuist aangemaakt hebt.

#### 5. Transacties en saldo importeren

Onder Financiën → Bankrekeningen zou je nu meerdere bankrekeningen moeten zien, als jullie ook je eigen bankrekening aan Foodsoft gekoppeld hebben. Kies de nieuwe en klik rechtsboven op Importeren. Bevestig met *Get Access*. Nu zouden de transacties en het saldo geïmporteerd moeten worden.

> Als er in de gekoppelde Foodsoft meerdere klassen van financiële transacties zijn (bijvoorbeeld besteltegoed en contributietegoed), worden de "saldi" van deze klassen bij het importeren opgeteld, ook als de contributie eigenlijk niet als tegoed zou moeten gelden.
{.is-warning}

> Waarschijnlijk wordt de import niet iedere dag automatisch uitgevoerd, dus moet je met de hand op Importeren klikken.
{.is-info}

#### 6. Gebruiken

Nu kun je bijvoorbeeld de uitgaande overschrijvingen van de contributie van jullie bankrekening koppelen aan de bijbehorende binnenkomende betaling op jullie rekening bij de overkoepelende organisatie, en hetzelfde doen voor overschrijvingen van tegoed.

Jullie tegoed bij de overkoepelende organisatie staat nu ook in het financiële overzicht, dat je kunt maken onder Financiën → Overzicht → Overzicht maken (rechtsboven).

# Banktransacties importeren en verwerken

## Import

![Banktransacties van een bankrekening](/uploads-nl/admin-finances-bank-accounts-bankkonto.png)

Bij de meeste bankkoppelingen worden de transacties niet automatisch geïmporteerd. Je moet dat in Foodsoft doen, iedere keer dat er nieuwe banktransacties zijn. Alleen de transacties die sinds de laatste import erbij gekomen zijn, worden geïmporteerd.

1. *Financiën \> Bankrekeningen \> kies de bankrekening \> Importeren*: voer de inloggegevens voor het internetbankieren in (welke dat zijn, hangt af van de bank). Met de optie "Onthouden" bewaart de browser je inloggegevens, en hoef je ze de volgende keer niet opnieuw in te voeren.
2. In de app van je bank op je smartphone zou nu een verzoek om goedkeuring moeten verschijnen, afhankelijk van de bank met een code die ook in Foodsoft getoond wordt. Geef deze goedkeuring in de app van de bank met je pincode, vingerafdruk of iets dergelijks.
3. Nieuwe transacties worden in Foodsoft geïmporteerd, en je ziet het aantal transacties. De transacties worden nog niet verwerkt: bij het importeren worden er geen Foodsoft-transacties voor leden aangemaakt, geen facturen als betaald gemarkeerd en geen financiële links aangemaakt. Je herkent dat aan de groene knoppen *Link toevoegen* in de kolom Financiële link.
4. *Financiën > Bankrekeningen > Transacties toewijzen*: deze functie maakt op basis van de betalingsreferenties in de overschrijvingen Foodsoft-transacties aan, markeert facturen als betaald, en wijst de zojuist geïmporteerde transacties met financiële links toe aan de bijbehorende transacties en facturen, zoals hieronder beschreven.

### Automatische import

Als jullie bank dat ondersteunt en er bij de betalingsdienst een *Gebruiker voor de automatische import* ingesteld is, importeert Foodsoft de transacties zelf. Als dat mislukt, bijvoorbeeld omdat de goedkeuring van de bank verlopen is, krijgt deze gebruiker een e-mail. Die klikt dan bij de bankrekening op de pijl naast *Importeren* en op *Nieuw configureren en importeren*, en keurt de koppeling opnieuw goed. Ook beheerders kunnen dat doen.

## Facturen betalen

1. Open *Financiën > Facturen > Toon onbetaalde facturen*
2. Vink de facturen aan die je wilt betalen. Het vakje is er alleen als het [betalen ingesteld is](#het-betalen-van-facturen-instellen).
3. Klik op *Geselecteerde facturen betalen*
4. Keur de overschrijvingen bij de bank goed

Betaal facturen apart als ze via verschillende betalingsdiensten betaald worden. Ze worden als betaald gemarkeerd zodra de overschrijving geïmporteerd is en met *Transacties toewijzen* aan de factuur toegewezen is.

## Transacties toewijzen

De functie *Financiën \> Bankrekeningen \> Transacties toewijzen* doet het volgende:

- Maakt automatisch financiële links aan
- Vult tegoeden aan
- Markeert facturen als betaald

In de volgende gevallen maakt de functie "Transacties toewijzen" een financiële link voor banktransacties aan:
- De transactie bevat een **betalingsreferentie**: er wordt een bijbehorende Foodsoft-rekeningtransactie aangemaakt, die het bedrag of de bedragen bij het huishouden bijschrijft
- De transactie kan aan een factuur toegewezen worden: de **factuur wordt als betaald gemarkeerd**, zie hieronder.

Als een transactie niet herkend wordt (bijvoorbeeld omdat de betalingsreferentie verkeerd is of de factuurgegevens niet overeenkomen), gebeurt er niets, en blijft de groene knop *Link toevoegen* bij Financiële link staan. Maak in dat geval met de hand een financiële link aan, zie hieronder.

> Betalingsreferenties kunnen *niet* voor terugbetalingen gebruikt worden. Als een lid bijvoorbeeld een per ongeluk overgemaakte contributie van 10 euro terug moet krijgen, en `FS123.456M-10` als betalingsreferentie gebruikt wordt (het lid heeft bij de overschrijving de code `FS123.456M10` gebruikt), wordt deze transactie helaas **niet** toegewezen, en wordt er geen 10 euro van het tegoed van het lid afgetrokken. Maar met de hand toewijzen, zoals hieronder beschreven, gaat vrij snel.
{.is-warning}

## Foodsoft-facturen

Automatisch via *Financiën > Bankrekeningen > Importeren > Transacties toewijzen*:
- De banktransactie wordt met een financiële link aan de [factuur](/nl/documentation/admin/finances/invoices) gekoppeld.
- De factuur wordt met de bijbehorende datum als betaald gemarkeerd en verdwijnt zo uit de lijst *Financiën > Overzicht > Onbetaalde facturen*.

### Criteria voor de toewijzing

Wat er precies gecontroleerd wordt en identiek moet zijn om de overschrijving aan een Foodsoft-factuur toe te wijzen:

1. Met het **IBAN** van de leverancier wordt naar openstaande facturen gezocht. Het IBAN moet in Foodsoft onder [*Producten > Leveranciers*](/nl/documentation/admin/suppliers) met *Bewerk* in het veld *IBAN* van de leverancier ingevoerd zijn.
2. Voor ieder **factuurnummer** van de [facturen](/nl/documentation/admin/finances/invoices) controleert Foodsoft of het in de betalingsreferentie voorkomt.
3. De som van de facturen die in stap 2 op hun factuurnummer "passen", moet gelijk zijn aan het **overgemaakte bedrag**.

Als aan alle drie de criteria voldaan is, wordt er een financiële link aangemaakt en wordt de factuur (of worden de facturen) als betaald gemarkeerd.

> **Spaties** in het factuurnummer zouden geen probleem moeten zijn, bijvoorbeeld factuurnummer "2020-1 tot 3" in Foodsoft en een overschrijving met de betalingsreferentie "Facturen 2020-1 tot 3" is OK.
{.is-info}

> Als er **meerdere onbetaalde facturen van dezelfde producent** zijn, wordt de som van de facturen getoond. Je kunt die som met één overschrijving betalen en alle factuurnummers in de betalingsreferentie vermelden. De facturen worden als betaald gemarkeerd en allemaal aan de gezamenlijke overschrijving toegewezen.
{.is-info}

### Voorbeelden van het automatisch herkennen van factuurnummers

Stel dat er facturen met de volgende factuurnummers zijn:

+ a. "1"
+ b. "3"
+ c. "2020-10"
+ d. "#789"

De volgende facturen zouden aan deze betalingsreferenties toegewezen worden:

- "1" (a)
- "Factuur 1" (a)
- "Fact. nr. \#1" (a)
- "Iets 123" (a) en (b)
- "FactNr: 1, 3" (a) en (b)
- "Nr. 333" (b)
- "2020-10" (a) en (c)
- "#789" (d)
- "789" niets

### Facturen met de hand toewijzen

Als de automatische toewijzing niet gelukt is omdat aan een of meer van de criteria hierboven niet voldaan was, wijs je de factuur het beste met de hand toe:

1. *Financiën \> Bankrekeningen \> transactie van de factuur \> Link toevoegen \> Factuur toevoegen* \> kies de bijbehorende factuur uit de lijst (misschien moet je het venster vergroten of met F11 naar volledig scherm gaan om de knop "Opslaan" te zien). Herhaal deze stap als je meerdere facturen wilt koppelen.
2. *Financiële link tonen \> kies de factuur \> Bewerk, Betaald op*: voer de huidige datum in
3. *Financiën \> Overzicht \> Onbetaalde facturen*: controleer of de factuur die je met de hand als betaald gemarkeerd hebt, daar niet meer staat

## Financiële links met de hand aanmaken of bewerken

Als een transactie geen of een [verkeerde betalingsreferentie](/nl/documentation/usage/profile-ordergroup) heeft (bijvoorbeeld typefout, code door het lid op een ongeldige manier gewijzigd, overschrijving met een papieren formulier, nieuw lid nog zonder Foodsoft-login, ...), moet je met de hand een financiële link en een Foodsoft-rekeningtransactie (het bedrag bijschrijven op de Foodsoft-rekening van het huishouden) aanmaken.

Ook bij facturen kan de toewijzing mislukken, bijvoorbeeld door een afwijkend factuurbedrag, IBAN of een afwijkende betalingsreferentie, zodat je met de hand een financiële link moet aanmaken en de factuur als betaald moet markeren.

Je kunt ook een bestaande financiële link uitbreiden om meerdere banktransacties aan een factuur toe te wijzen, bijvoorbeeld
- als een factuur met meerdere overschrijvingen betaald is
- als de leverancier achteraf een terugbetaling overgemaakt heeft

De volgende functies zijn beschikbaar onder *Financiën > Bankrekeningen* in de kolom *Financiële link* met de knop *Link toevoegen* (of, als er al een link aangemaakt is, met de link *Tonen*):

![Functies van een financiële link](/uploads-nl/admin-finances-bank-accounts-neue-kontotransaktion0.png)

### Banktransactie toevoegen

Koppelt nog een banktransactie, bijvoorbeeld als een factuur in meerdere termijnen betaald is.

### Financiële transactie toevoegen

Kies er een uit de lijst met financiële transacties. Het kan iets langer duren voordat de lijst geladen is als de foodcoop al veel transacties heeft.

### Een nieuwe financiële transactie met een financiële link aanmaken

*Nieuwe financiële transactie* (onderdeel van *Financiële transactie toevoegen*): maakt een Foodsoft-rekeningtransactie en de bijbehorende financiële link aan. Dat is veel handiger dan eerst een financiële transactie aanmaken en die dan aan de financiële link toevoegen. Je kunt dit bijvoorbeeld gebruiken als er een overschrijving voor tegoed is zonder betalingsreferentie of met een verkeerde.

![Een nieuwe financiële transactie aanmaken, stap 1](/uploads-nl/admin-finances-bank-accounts-neue-kontotransaktion1.png)

![Een nieuwe financiële transactie aanmaken, stap 2](/uploads-nl/admin-finances-bank-accounts-neue-kontotransaktion2.png)

Als dat mogelijk is, wordt het huishouden op basis van het IBAN vooraf geselecteerd, als er al eerder een toewijzing geweest is. Je kunt ook meerdere transacties na elkaar aanmaken, bijvoorbeeld voor verschillende transactieklassen voor besteltegoed/contributie. Bij iedere volgende transactie verschijnt automatisch de rest van het overgemaakte bedrag die nog niet geboekt is.

### Factuur toevoegen

Kies er een uit de lijst met facturen.

## Onvolledige financiële links tonen

De Foodsoft-link `.../finance/links/incomplete` toont een lijst met onvolledige financiële links, dus links waarvan het saldo niet nul is. Je kunt deze pagina niet via een menu-onderdeel of een link op een andere pagina bereiken.

## Andere banktransacties

Naast de tot nu toe genoemde banktransacties zijn er ook die geen aanvulling van tegoed en geen factuur van een producent zijn, bijvoorbeeld:

- Bankkosten
- Opslagruimte: huur, stroom, verwarming, internet, verzekering, …
- Aankopen: inrichting, verbruiksartikelen zoals gloeilampen, enzovoort.
- …

Vaak zijn dat automatische incasso's: iedere maand, ieder kwartaal of ieder jaar worden er vaste bedragen van de bankrekening van de foodcoop afgeschreven. Om voor een correcte boekhouding ook aan deze transacties met financiële links facturen te kunnen toewijzen, is het handig om ook hiervoor leveranciers en facturen aan te maken, bijvoorbeeld

- Woningcorporatie: afschrijving van de maandelijkse huur van de opslagruimte
- Stroomleverancier van de opslagruimte: maandelijkse afschrijving van het voorschot
- Bank, voor de rekeningkosten per kwartaal
- Diversen, voor onregelmatige uitgaven

### Voorbeeld

De woningcorporatie die de opslagruimte verhuurt, schrijft iedere maand 200 euro huur af van de bankrekening van de foodcoop.

1. Maak in Foodsoft een **leverancier** "Woningcorporatie" aan met de categorie "Bedrijfskosten".
2. Na een jaar maakt de foodcoop in Foodsoft voor de leverancier "Woningcorporatie" een (fictieve) **jaarfactuur** van 12 x 200 = 2.400 euro aan, met factuurdatum = betaaldatum = einddatum van de factuurperiode, en een onderwerp, bijvoorbeeld voor de periode: `oktober 2019 tot september 2020`. Nog beter is het om de jaarafrekening en de periode daarvan te gebruiken.
3. Klik onder *Financiën \> Bankrekeningen* bij een van de 12 afschrijvingen (nog zonder financiële link) op "Link toevoegen", voeg een factuur toe en kies de factuur die je zojuist aangemaakt hebt, en
4. **wijs** dan met *Banktransactie toevoegen* ook de andere 11 afschrijvingen **aan dezelfde financiële link toe**.
