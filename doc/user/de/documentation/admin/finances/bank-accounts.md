---
title: Bankkonto mit Foodsoft verknüpfen
description: >-
  Automatisierte Erfassung von neuen und bestehenden Überweisungen (Menü:
  "Finanzen" > "Bankkonten")
---

# Einleitung

## Was ermöglicht die Bankanbindung?

Die Foodsoft bietet die Option einer Bankanbindung. Wenn eingerichtet, ermöglicht dies der Foodsoft, die Bankkontozeilen der Vereinskonten zu importieren, und Rechnungen zu bezahlen und als bezahlt zu markieren.

Dies bietet folgende Vorteile:
- **Überweisungen der Mitglieder** auf das Vereinskonto können von der Foodsoft durch die Verwendung von Zahlungsreferenzcodes automatisch erkannt und den Bestellgruppen zugeordnet werden. So entfällt der manuelle Prozess, z.B. Bestellguthaben oder Mitgliedsbeitrag den Bestellgruppen in der Foodsoft gutzuschreiben.
- **Rechnungen** könnt ihr direkt aus der Foodsoft bezahlen. Überweisungen, die ihr im E-Banking macht, erkennt die Foodsoft, ordnet sie der Rechnung zu und markiert diese als bezahlt.
- Es werden interne Querverweise, genannt **Finanzlinks**, (teilweise) automatisch erstellt. Dies ermöglicht es, Buchungen zu verknüpfen, um diese jederzeit nachvollziehbar zu gestalten. Werden alle Banktransaktionen, Kontotransaktionen und Rechnungen mit einem Finanzlink verknüpft, lässt sich eine nachvollziehbare (einfache) doppelte Buchhaltung umsetzen.
    - Dies spart eine externe Buchungssoftware bzw. redundantes Mitschreiben.
    - In Verknüpfung mit Trennung in Kontotransaktionstypen wie etwa Treuhand und Verein ermöglicht dies eine saubere Buchhaltung mit nur einem Vereinskonto.
- Es werden auch **mehrere Vereinskonten** unterstützt.

> Die Bank-Anbindung erfolgt durch eine extra Software außerhalb der Foodsoft. Sie nennt sich **Bankproxy** und kann hier eingesehen und weiterentwickelt werden:
> https://github.com/bankproxy/bankproxy
{.is-info}

## Unterstützte Banken

Die Bankkontozeilen werden je nach Bank und Unterstützung der Bankanbindung händisch/halbautomatisch oder automatisiert importiert.

> Da sich noch kein einheitlicher Standard für die Kommunikation mit E-Banking-Systemen durchgesetzt hat und die Kommunikation bis auf wenige Ausnahmen nicht dokumentiert bzw. öffentlich ist, muss die Bankanbindung für jede Bank angepasst werden. Dies erfolgt daher meist durch "Abhorchen" der Kommunikation zwischen Webbrowser und E-Banking-Server und erfordert einiges an Spezialwissen.
{.is-info}

Welche Banken unterstützt werden, steht in der [Dokumentation von Bankproxy](https://bankproxy.github.io/connectors/). Bisher sind das überwiegend österreichische Banken. Ist deine Bank nicht dabei, muss [erst eine Anbindung für sie erstellt werden](#wie-kann-eine-bankanbindung-für-eine-neue-bank-erstellt-werden).

Je nach Bank funktioniert der Import auf eine von zwei Arten:

- **Vollautomatisch**: Die Foodsoft importiert die Buchungen regelmäßig im Hintergrund. Die Verbindung zur Bank muss von Zeit zu Zeit [neu bestätigt werden](#automatischer-import).
- **Halbautomatisch**: Ein Mitglied mit Finanzzugriff löst den Import über *Finanzen > Bankkonten > Importieren* aus. Dabei ist meist eine Zweifaktorauthentifizierung erforderlich.

### Implementierung über Bankproxy

Die Anbindung der Foodsoft an Banken ist über eine eigenständige Software, genannt *Bankproxy*, umgesetzt, die grundsätzlich auch von anderen Softwaresystemen (z.B. andere Bestellsoftware als Foodsoft) genutzt werden kann.

Die Bank-spezifischen Anpassungen finden sich im Bankproxy-Unterverzeichnis `tasks`:

https://github.com/bankproxy/bankproxy/tree/main/src/tasks

### Wie kann eine Bankanbindung für eine neue Bank erstellt werden?
Der Bankproxy imitiert die Kommunikation zwischen E-Banking und Bankserver. Diese Kommunikation (HTTPS GET/POST Requests) kann man, wenn jemand Zugriff auf das E-Banking hat, über die Netzwerkanalyse in der Browser-Entwicklungskonsole mitverfolgen und analysieren, um daraus ein Typescript zu erstellen, das die für die Bankanbindung erforderlichen Schritte durchführt (Authentifizierung, neue Buchungszeilen abrufen, Überweisungen durchführen). Dafür ist es hilfreich, die Foodsoft und Bankproxy lokal zu installieren.

## Finanzlinks

Bankkontobuchungen können verknüpft werden mit
- [Foodsoft-Kontotransaktionen](/de/documentation/admin/finances/accounts)
- [Rechnungen](/de/documentation/admin/finances/invoices)
- anderen Bankkontobuchungen

Diese Links werden großteils automatisch von der Foodsoft erstellt, in Einzelfällen kann es sinnvoll/notwendig sein, sie händisch zu erstellen bzw. zu bearbeiten.

## Zahlungsreferenzcodes

Wenn bei Banküberweisungen im Feld *Zahlungsreferenz* oder *Verwendungszweck* ein Zahlungsreferenzcode angegeben wird, kann die Foodsoft nach dem Importieren der Bankkonto-Buchungszeilen die Zahlungseingänge automatisch den Mitglieder-Konten zuordnen und entsprechende Transaktionen anlegen.

> Die Verwendung von Zahlungsreferenzcodes erspart eurer Foodcoop viel Arbeit!
{.is-success}

Jedes Mitglied findet seinen Zahlungsreferenz-Rechner im [Dropdownmenü des Profilnamens](/de/documentation/usage/profile-ordergroup).

> Der Menüpunkt *Zahlungsreferenz-Rechner* wird erst angezeigt, sobald [*Kontotransaktionsklassen und -typen*](/de/documentation/admin/finances/accounts) mit zumindest einem Kürzel eines Transaktionstyps angelegt wurden, mindestens ein Bankkonto hinzugefügt wurde, und du danach aus der Foodsoft aussteigst und dich wieder neu einloggst.
{.is-info}

Weitere Infos zum Zahlungsreferenzcode:
- [Zahlungsreferenz-Rechner](/de/documentation/usage/profile-ordergroup#zahlungsreferenz-rechner) Wie Mitglieder ihre Zahlungsreferenzcodes erstellen können, Beispiele, häufige Fehler
- [Transaktionsklassen](/de/documentation/admin/finances/accounts) Was eingerichtet werden muss, damit Zahlungsreferenzcodes verwendet werden können
- [Empfängerbezeichnung der Foodcoop-Bank und QR-Code hinzufügen](/de/documentation/admin/setting-javascripts) Seit 2025 muss die Bezeichnung der Empfängerin bei Überweisungen überprüft werden. Mit dieser Erweiterung kann die Bezeichnung hinzugefügt werden. Zusätzlich kann auch ein QR-Code zum Scannen mit der E-Banking-App angezeigt werden, sodass die Überweisungsdaten (Empfängerin, IBAN, Betrag, Zahlungsreferenzcode) automatisch übernommen werden.
{.links-list}

# Bankkonto einrichten in der Foodsoft

Das Einrichten eines Bankkontos in der Foodsoft erfordert die Schritte:
1. Bankproxy anlegen
1. Bankgateway anlegen
1. Bankkonto anlegen

Diese Schritte müssen für jedes Bankkonto durchgeführt werden, wie im Folgenden beschrieben.

> Es können auch mehrere Bankkonten eingerichtet werden.
{.is-info}

> Wenn sich bei einem Bankkonto die IBAN ändert, muss ein neuer Bankproxy eingerichtet werden!
{.is-warning}

## Bankproxy anlegen

1. Die Admin-Seite eures Bankproxy öffnen, z.B. `https://bankproxy.example.org/admin`. Falls ihr ihn nicht selbst betreibt, bekommt ihr die Adresse von der Betreiberin eures Foodsoft-Servers.
1. *Authorize* klicken
1. Unter *Create* einen Namen vergeben (z.B. Foodcoop XY Girokonto) und den zu eurer Bank passenden Typ auswählen.
1. Abhängig vom gewählten Typ müssen dann die zusätzlichen Eingabefelder befüllt werden. Die einzelnen Felder sind unter https://bankproxy.github.io/connectors/ dokumentiert.
1. Nach dem Klicken von *Create* werden die Credentials angezeigt. Der Teil neben *Authorization:* beginnend mit *Basic*, gefolgt von einem Leerzeichen und einer Zeichenkette aus Buchstaben, Zahlen und mit einem = am Ende wird in der Foodsoft benötigt und kann gleich in die Zwischenablage kopiert werden.

## Bankgateway anlegen
In der Foodsoft unter *Admin > Finanzen* muss jetzt ein neues Bankgateway angelegt werden.
- Es muss ein beliebiger *Name* (z.B. Girokonto) gewählt werden.
- Als *URL* wird die Adresse eures Bankproxy eingetragen, z.B. `https://bankproxy.example.org`, und
- unter *Authorization-Header* der kopierte Text in der Zwischenablage aus dem vorherigen Schritt eingefügt.
- Falls ein automatischer Import möglich ist (hängt von der Bank ab), kann unter *Bedienerlos-Benutzerin* noch jene Benutzerin eingetragen werden, die den Zugang konfiguriert. Sie bekommt auch eine E-Mail, wenn ein automatischer Import fehlschlägt. Ansonsten kann das Feld auch leer gelassen werden.

## Bankkonto anlegen

Um ein Bankkonto anzulegen, ist eine Berechtigung als Administratorin erforderlich. Unter *Administration > Finanzen > Neues Bankkonto anlegen* wählen. Ein Dialogfenster öffnet sich mit den selbsterklärenden Feldern
- Name\*,
- IBAN\*,
- Beschreibung
- Kontostand: hier einmalig den aktuellen Kontostand des Bankkontos eingeben. Dieser wird benötigt, um aus den zukünftigen Transaktionen den aktuellen Kontostand in der Foodsoft anzeigen zu können.
- Bankgateway: das zuvor angelegte Bankgateway auswählen.
- Startdatum für Importe: ab wann die Bank Buchungen liefern soll. Wenn du das Feld leer lässt, sind es die letzten 12 Monate. Es wirkt nur, solange noch nichts importiert wurde.

![Bankkonto anlegen](/uploads-de/admin-finances-bank-accounts-konto-anlegen.png)

Mit *Bankkonto erstellen* wird das Bankkonto in der Foodsoft angelegt.

> Die E-Banking-Zugangsdaten fürs Bankkonto musst du erst beim Importieren der Bankdaten angeben, siehe unten.
{.is-info}

> Falls noch nicht geschehen, sollten noch [Transaktionsklassen und -typen](/de/documentation/admin/finances/accounts) eingerichtet werden, um Zahlungsreferenzcodes verwenden zu können.
{.is-info}

## Bezahlen von Rechnungen einrichten

Damit ihr [Rechnungen aus der Foodsoft bezahlen](#rechnungen-bezahlen) könnt, muss die Foodsoft wissen, von welchem Bankkonto sie bezahlt werden:

1. Unter *Administration > Finanzen* bei den Lieferantenkategorien die Kategorie bearbeiten, z.B. *Konsum*, und das Bankkonto auswählen.
2. Bei jeder [Lieferantin](/de/documentation/admin/suppliers#iban) die Kategorie und die IBAN eintragen.

## Spezialfälle

### Andere Foodsoft-Instanz verknüpfen

Es ist auch möglich, eine Dummy-Bankanbindung anzulegen, um eine andere Foodsoft-Instanz zu verknüpfen, z.B. die eines Dachverbands, bei dem eure Foodcoop ein Guthaben hat:

#### 1. OAuth-Daten der zu verknüpfenden Foodsoft aufrufen

> Hierfür braucht ihr Admin-Rechte für die Foodsoft, die ihr verknüpfen wollt.
{.is-warning}

In der Foodsoft, die ihr verknüpfen wollt, auf Administration -> Einstellungen -> Apps (rechts oben) klicken. Neue Applikation anlegen\* oder ggf. bestehende Foodsoft aufrufen (auf den Namen klicken). Ihr braucht **Applikations-ID** & **Secret** für den nächsten Schritt.

\* Beispieldaten für neue Applikation:
- Name: `Foodsoft`
- Redirect URI:
  `https://foodsoft.example.org/`
  `https://bankproxy.example.org/callback`
- Confidential: false (kein Häkchen)
- Scopes: frei lassen

#### 2. Bankproxy konfigurieren

Öffnet die Bankproxy-Admin-Oberfläche (z.B. `https://bankproxy.example.org/admin`) und klickt auf `Authorize`. Gebt unter *Create* einen beliebigen Namen ein und wählt bei *Type* `net.foodcoops.foodsoft` aus. Daraufhin erscheinen zusätzliche Felder, die wie folgt auszufüllen sind:
- IBAN: eine Dummy-IBAN, z.B. `ZZ75FOODSOFT`
- InstanceURL: z.B. `https://foodsoft.example.org/dachverband`
- OAuthClientId: Applikations-ID aus obigem Schritt
- OAuthClientSecret: Secret aus obigem Schritt

Nach einem Klick auf Create erscheinen darunter die Bankproxy-Credentials. Kopiert den Text neben *Authorization*, da er in der Foodsoft benötigt wird.

#### 3. Bankgateway in eurer Foodsoft anlegen

Ruft eure Foodsoft auf und klickt auf Administration → Finanzen. Dort rechts oben auf *Neues Bank-Gateway anlegen* klicken und folgende Daten eingeben:
- Name: z.B. Dachverband
- URL: z.B. `https://bankproxy.example.org`
- Authorization-Header: der oben kopierte Text, beginnend mit (inklusive) *Basic*
- Bedienerlos-Benutzer_in: die Person, die später auf „Importieren“ klickt (üblicherweise du selbst).

#### 4. Dummy-Bankkonto in eurer Foodsoft anlegen

Ebenso unter Administration → Finanzen: Klick rechts oben auf *Neues Bankkonto anlegen*.
- Name: z.B. Dachverband Guthaben/Mitgliedsbeitrag
- IBAN: `ZZ75FOODSOFT` (oder ähnlich, Dummy)
- Bankgateway: Wähle das eben angelegte Gateway aus.

#### 5. Transaktionen und Kontostand importieren

Unter Finanzen → Bankkonten solltest du nun mehrere Bankkonten sehen, falls ihr auch euer eigenes Bankkonto an die Foodsoft angebunden habt. Wähle das neue aus und klicke rechts oben auf Importieren. Bestätige mit *Get Access*, nun sollten die Transaktionen und der Kontostand importiert werden.

> Sollte es in der verknüpften Foodsoft mehrere Kontotransaktionsklassen (z.B. Bestellguthaben und Mitgliedsbeitrag-Guthaben) geben, wird der "Kontostand" dieser Kontotransaktionsklassen beim Import summiert - auch wenn der Mitgliedsbeitrag eigentlich nicht zum Guthaben zählen sollte.
{.is-warning}

> Vermutlich läuft der Import nicht täglich vollautomatisch ab, sondern ihr müsst manuell auf Importieren klicken.
{.is-info}

#### 6. Nutzen

Nun könnt ihr z.B. die ausgehenden Mitgliedsbeitrag-Überweisungen von eurem Bankkonto mit dem jeweiligen Eingang auf eurem Kontostand beim Dachverband verknüpfen, ebenso bei Guthaben-Überweisungen.

Außerdem scheint euer Guthaben beim Dachverband nun im Finanzbericht auf, den ihr unter Finanzen → Übersicht → Bericht erstellen (rechts oben) generieren könnt.

# Bankkontozeilen importieren und weiterverarbeiten

## Import

![Banktransaktionen eines Bankkontos](/uploads-de/admin-finances-bank-accounts-bankkonto.png)

Das Importieren der Kontozeilen erfolgt bei den meisten Bankanbindungen nicht automatisch und muss jedes Mal nach Eingang neuer Banktransaktionen in der Foodsoft durchgeführt werden. Es werden dabei nur die jeweils neu hinzugekommenen Buchungszeilen importiert.

1. *Finanzen \> Bankkonten \> Bankkonto auswählen \> Importieren*: E-Banking-Zugangsdaten eingeben (welche, hängt von der Bank ab); mit der Option „Remember“ merkt sich der Browser deine Zugangsdaten, und du brauchst sie beim nächsten Mal nicht mehr einzugeben.
2. Es sollte in deiner Bank-App am Smartphone eine Anfrage für eine Freigabe erscheinen, je nach Bank mit einem Code, der auch in der Foodsoft angezeigt wird. Diese Freigabe bitte in der Bank-App erteilen durch Eingabe deines Codes, Fingerabdrucks oder Ähnlichem.
3. Neue Kontozeilen werden in die Foodsoft importiert, die Anzahl der Transaktionen wird angezeigt. Die Buchungszeilen werden zunächst noch nicht bearbeitet, es finden während des Imports keine Foodsoft-Transaktionen für Mitglieder statt, es werden keine Rechnungen als bezahlt markiert, und noch keine Finanzlinks erstellt, erkennbar an den grünen Schaltflächen in der Spalte Finanzlink *Hinzufügen*.
4. *Finanzen > Bankkonten > Transaktionen zuordnen*: durch diese Funktion werden Foodsoft-Transaktionen auf Basis der Zahlungsreferenzcodes in den Überweisungen durchgeführt, Rechnungen als bezahlt markiert und die neu importierten Kontozeilen mit Finanzlinks den entsprechenden Transaktionen und Rechnungen zugeordnet, wie im Folgenden beschrieben.

### Automatischer Import

Wenn eure Bank das unterstützt und beim Bankgateway eine *Bedienerlos-Benutzerin* eingetragen ist, importiert die Foodsoft die Buchungen selbst. Schlägt das fehl, z.B. weil die Freigabe der Bank abgelaufen ist, bekommt die Bedienerlos-Benutzerin eine E-Mail. Sie klickt dann beim Bankkonto auf den Pfeil neben *Importieren* und auf *Neu konfigurieren und importieren* und gibt die Verbindung neu frei. Auch Administratorinnen können das.

## Rechnungen bezahlen

1. *Finanzen > Rechnungen > unbezahlte Rechnungen* öffnen
2. Die Rechnungen ankreuzen, die bezahlt werden sollen. Das Kästchen gibt es nur, wenn das [Bezahlen eingerichtet ist](#bezahlen-von-rechnungen-einrichten).
3. *Ausgewählte Rechnungen bezahlen* anklicken
4. Die Überweisungen bei der Bank freigeben

Bezahle Rechnungen getrennt, wenn sie von verschiedenen Bankgateways bezahlt werden. Als bezahlt markiert werden sie, sobald die Überweisung importiert und mit *Transaktionen zuordnen* der Rechnung zugeordnet wurde.

## Transaktionen zuordnen

Die Funktion *Finanzen \> Bankkonten \> Transaktionen zuordnen* erledigt folgende Aufgaben:

- Automatische Erstellung von Finanzlinks
- Guthaben aufladen
- Rechnungen als bezahlt kennzeichnen

In folgenden Fällen wird mit der Funktion „Transaktionen zuordnen“ ein Finanzlink für Kontobuchungen erstellt:
- Buchung enthält **Zahlungsreferenzcode**: es wird eine entsprechende Foodsoft-Kontotransaktion durchgeführt, indem der entsprechenden Bestellgruppe der Betrag / die Beträge gutgeschrieben werden
- Buchung kann einer Rechnung zugeordnet werden: die **Rechnung wird als bezahlt markiert**, siehe unten.

Falls eine Buchung nicht erkannt wird (z.B. weil der Zahlungsreferenzcode fehlerhaft ist oder Rechnungsdaten nicht übereinstimmen), erfolgt keine Aktion, die grüne Schaltfläche *Hinzufügen* unter Finanzlinks bleibt erhalten. In diesem Fall sollte manuell ein Finanzlink erstellt werden, siehe unten.

> Zahlungsreferenzcodes können *nicht* für Rücküberweisungen verwendet werden. Wenn z.B. einem Mitglied versehentlich überwiesene 10 Euro Mitgliedsbeitrag zurücküberwiesen werden sollen, und dabei als Zahlungsreferenz `FS123.456M-10` verwendet wird (das Mitglied hat zuvor mit dem Code `FS123.456M10` überwiesen), so wird diese Transaktion leider **nicht** zugeordnet und dem Mitglied werden keine 10 Euro Guthaben abgezogen. Es geht aber recht rasch, diese Zuordnung wie unten beschrieben manuell durchzuführen.
{.is-warning}

## Foodsoft-Rechnungen

Automatisch mit *Finanzen > Bankkonten > Import > Transaktionen zuordnen*:
- Banktransaktion wird über Finanzlink mit [Rechnung](/de/documentation/admin/finances/invoices) verknüpft.
- Rechnung wird als bezahlt mit entsprechendem Datum markiert und verschwindet damit aus der Liste *Finanzen > Übersicht > unbezahlte Rechnungen*.

### Kriterien für die Zuordnung

Was wird genau überprüft und muss ident sein, damit die Überweisung einer Foodsoft-Rechnung zugeordnet wird:

1. Anhand der **IBAN** der Lieferantin werden offene Rechnungen gesucht. Die IBAN muss in der Foodsoft unter [*Artikel > Lieferantinnen/Artikel*](/de/documentation/admin/suppliers) bei der jeweiligen Lieferantin unter *Bearbeiten* im Feld *IBAN* eingegeben sein.
2. Für jede **Rechnungsnummer** der [Rechnung](/de/documentation/admin/finances/invoices) wird geprüft, ob diese im Verwendungszweck vorkommt.
3. Die Summe der anhand der Rechnungsnummern "passenden" Rechnungen aus Schritt 2 muss mit dem **Überweisungsbetrag** übereinstimmen.

Wenn alle drei Kriterien zutreffen, wird ein Finanzlink angelegt und die Rechnung(en) als bezahlt markiert.

> **Leerzeichen** in der Rechnungsnummer sollten kein Problem sein, z.B. Rechnungsnummer in der Foodsoft "2020-1 bis 3", Überweisung mit Zahlungsreferenz "Rechnungen 2020-1 bis 3" ist ok.
{.is-info}

> Bei **mehreren unbezahlten Rechnungen derselben Produzentin** wird eine Summe der Rechnungen angezeigt. Diese Summe kann mit einer einzigen Überweisung bezahlt werden, die einzelnen Rechnungsnummern sind beim Verwendungszweck alle anzugeben. Die Rechnungen werden als bezahlt markiert und alle der Sammelüberweisung zugeordnet.
{.is-info}

### Beispiele zur automatischen Erkennung von Rechnungsnummern

Angenommen, es gibt Rechnungen mit folgenden Rechnungsnummern:

+ a. "1"
+ b. "3"
+ c. "2020-10"
+ d. "#789"

Den folgenden Verwendungszwecken würden jeweils folgende Rechnungen zugeordnet:

- "1" (a)
- "Rechnung 1" (a)
- "Re-Nr. \#1" (a)
- "Irgendwas 123" (a) und (b)
- "ReNr: 1, 3" (a) und (b)
- "Nr 333" (b)
- "2020-10" (a) und (c)
- "#789" (d)
- "789" nichts

### Manuelle Zuordnung von Rechnungen

Falls die automatische Zuordnung nicht erfolgreich war, weil eines oder mehrere der oben angeführten Kriterien nicht erfüllt war, sollten ersatzweise folgende Schritte zur manuellen Zuordnung durchgeführt werden:

1. *Finanzen \> Bankkonten \> Buchungszeile für Rechnung \> Finanzlink hinzufügen \> Rechnung(en) hinzufügen* \> entsprechende Rechnung in der Liste auswählen (eventuell Fenster vergrößern oder mit F11 auf Vollbild schalten, um die Schaltfläche „Speichern“ anzuzeigen); Schritt mehrmals ausführen, wenn mehrere Rechnungen zu verknüpfen sind
2. *Finanzlink anzeigen \> Rechnung auswählen \> Bearbeiten bezahlt am*: aktuelles Datum eingeben
3. *Finanzen \> Überblick \> unbezahlte Rechnungen*: prüfen, ob die manuell als bezahlt gekennzeichnete Rechnung dort nicht mehr aufscheint

## Finanzlinks manuell erstellen oder bearbeiten

Wenn in einer Buchung kein oder ein [fehlerhafter Zahlungsreferenzcode](/de/documentation/usage/profile-ordergroup) (z.B. Tippfehler, ungültige Modifizierung des Codes durch Mitglied, Überweisung mittels Papier-Zahlschein, neues Mitglied noch ohne Foodsoft-Login, ...) vorhanden ist, muss manuell ein Finanzlink erstellt und eine Foodsoft-Kontotransaktion (Aufbuchen des Guthabens auf das entsprechende Foodsoft-Bestellgruppenkonto) erstellt werden.

Ebenso kann bei Rechnungen z.B. durch abweichende Rechnungsbeträge, abweichende IBAN oder abweichende Zahlungsreferenz die Zuordnung fehlschlagen, sodass ein Finanzlink manuell erstellt und die Rechnung manuell als bezahlt markiert werden muss.

Außerdem kann ein bestehender Finanzlink auch erweitert werden, um einer Rechnung mehrere Banktransaktionen zuzuordnen wie z.B.
- falls die Zahlung einer Rechnung in mehreren Überweisungen erfolgte
- falls von der Lieferantin im Nachhein eine Gutschrift überwiesen wurde

Folgende Funktionen stehen unter *Finanzen > Bankkonten* in der Spalte *Finanzlink* über die Schaltfläche *Hinzufügen* (oder falls schon ein Link erstellt wurde, über den Link *Anzeigen*) zur Verfügung:

![admin_finances_bank-accounts_neue-kontotransaktion0.png](/uploads-de/admin-finances-bank-accounts-neue-kontotransaktion0.png)

### Banktransaktion hinzufügen

Eine weitere Bankkontobuchung verknüpfen, z.B. wenn eine Rechnung in mehreren Teilbeträgen bezahlt wurde.

### Kontotransaktion hinzufügen

Aus der Liste der Kontotransaktionen eine auswählen. Der Aufbau der Liste kann etwas länger dauern, wenn es in der Foodcoop schon viele Transaktionen gibt.

### Kontotransaktion neu anlegen mit Finanzlink

*Neue Kontotransaktion hinzufügen* (Unterfunktion von *Kontotransaktion hinzufügen*): es wird eine Foodsoft-Kontotransaktion und der Finanzlink dazu erstellt. Das geht wesentlich komfortabler, als zuerst eine Kontotransaktion zu erstellen, und sie dann im Finanzlink hinzuzufügen. Anwendung z.B. wenn eine Banküberweisung für Guthaben ohne oder mit fehlerhaftem Zahlungsreferenzcode vorliegt.

![hadmin_finances_bank-accounts_neue-kontotransaktion1.png](/uploads-de/admin-finances-bank-accounts-neue-kontotransaktion1.png)

![hadmin_finances_bank-accounts_neue-kontotransaktion2.png](/uploads-de/admin-finances-bank-accounts-neue-kontotransaktion2.png)

Die Bestellgruppe wird, wenn möglich, aus der IBAN vorausgewählt, falls es vorher schon einmal eine Zuordnung gab. Es können auch mehrere Transaktionen hintereinander z.B. für verschiedene Transaktionsklassen für Guthaben Bestellungen/Mitgliedsbeitrag erstellt werden, bei jeder weiteren Transaktion erscheint automatisch der noch nicht verbuchte Rest des Überweisungsbetrags.

### Rechnung hinzufügen

Aus der Liste der Rechnungen auswählen.

## Unvollständige Finanzlinks anzeigen

Unter dem Foodsoft-Link `.../finance/links/incomplete` wird eine Liste der unvollständigen Finanzlinks ausgegeben, also jener, bei denen die Bilanz nicht Null ist. Diese Seite ist nicht über einen Menüeintrag oder Seitenlink erreichbar.

## Sonstige Bankkonto-Transaktionen

Zusätzlich zu den bisher genannten Bankkonto-Transaktionen gibt es noch welche, die weder unter das Aufladen von Guthaben noch unter Rechnungen von Produzentinnen fallen, zum Beispiel:

- Bankspesen
- Lagerraum: Miete, Strom, Heizung, Internet, Versicherung, …
- Anschaffungen: Inventar, Verbrauchsmaterial wie Glühbirne usw.
- …

Oft handelt es sich hier um Einzieher, das heißt, es werden monatlich, quartalsweise oder jährlich fixe Beträge vom Bankkonto der Foodcoop eingezogen. Um für eine korrekte Buchhaltung diesen Buchungen über Finanzlinks auch Rechnungen zuordnen zu können, ist es sinnvoll, für diese Transaktionen auch eigene Lieferantinnen und Rechnungen anzulegen, z.B.

- Wohnungsgenossenschaft: Einzug der monatlichen Miete des Lagerraums
- Stromlieferantin für Lagerraum: monatlicher Einzug der Vorschreibung
- Bank für quartalsweisen Abzug der Kontoführungsgebühren
- Sonstiges für nicht regelmäßige Ausgaben

### Beispiel

Die Wohnungsgenossenschaft, die den Lagerraum vermietet, bucht monatlich 200 Euro Miete vom Bankkonto der Foodcoop ab.

1. In der Foodsoft wird eine **Lieferantin** „Wohnungsgenossenschaft“ angelegt der Kategorie „Betriebskosten“.
2. Nach Ablauf eines Jahres erstellt die FC in der Foodsoft eine (fiktive) Jahres-**Rechnung** für die Lieferantin „Wohnungsgenossenschaft“ über 12 x 200 = 2.400 Euro mit Rechnungsdatum = bezahlt-am-Datum = Enddatum des Rechnungszeitraums sowie einem Rechnungsbetreff, z.B. für den Zeitraum: `Oktober 2019 bis September 2020`. Noch besser wäre es, die Jahresabrechnung und deren Zeitraum zu verwenden.
3. Unter *Finanzen \> Bankkonten* bei einer der 12 Abbuchungen (noch ohne Finanzlink) „hinzufügen“, Rechnung hinzufügen, die soeben erstellte Rechnung auswählen, dann
4. mit *Banktransaktion hinzufügen* die restlichen 11 Abbuchungen ebenfalls demselben **Finanzlink zuweisen**.
