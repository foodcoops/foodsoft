---
title: Lieferantinnen und Artikel
description: Verwaltung von Lieferantinnen und Artikeln (Foodsoft-Menü "Artikel")
---

In der Foodsoft werden Produzentinnen und Lieferantinnen generell als „Lieferantin“ bezeichnet, und Produkte als "Artikel". Übergreifend über Lieferantinnen können Artikel Kategorien (z.B. Gemüse, Saft, Obst, ...) zugeordnet werden.

# Lieferantinnen

"Lieferantinnen" können Produzierende, aber auch z.B. Handelnde oder Großhandelnde sein.

## Anlegen

Artikel \> Lieferantinnen/Artikel \> Neue Lieferantin anlegen

Weitere Infos siehe "Bearbeiten".

> Da eine Lieferantin nur mit Schwierigkeiten wieder gelöscht werden kann (siehe unten), bitte nur Lieferantinnen anlegen, wenn das auch wirklich benötigt wird. Zum Herumprobieren am besten eine [Foodsoft-Demoversion](/de/documentation/admin/foodsoft-demo) verwenden.
{.is-warning}

![lieferantin-neu.png](/uploads-de/admin-suppliers-lieferantin-neu.png)

## Bearbeiten

Artikel \> Lieferantinnen/Artikel \> Name anklicken

### Name

> Empfehlung: unabhängig von der offiziellen Bezeichnung den Eigennamen an erste Stelle stellen, also z.B. "Adam Biohof" statt "Biohof Adam". Das erleichtert es später, Lieferantinnen in alphabetisch sortierten Listen schneller zu finden.
{.is-info}

### Adresse

Postadresse der Lieferantin: Straße, Hausnummer, Postleitzahl, Ort.

### Telefon, Telefon 2 und Fax

Telefonnummer(n) der Lieferantin und - falls vorhanden - [Fax](https://de.wikipedia.org/wiki/Fax)-Nummer

### Website

URL (Link) zur Homepage der Lieferantin, beginnend mit `http://` oder  `https://`. Nur sichtbar mit entsprechender Berechtigung, daher nicht geeignet als allgemeine Info für Bestellerinnen.

### Kategorie (supplier category)

- **Konsum**: Lieferantinnen, deren Rechnungen von den Bestellguthaben der Mitglieder bezahlt werden, also z.B. Gemüsebäurin, Käserei, …
- **Betriebskosten**: Lieferantin, deren Rechnungen vom Verein bzw. den Mitgliedsbeiträgen bezahlt werden, wie z.B. Lagerraummiete, Strom, …
- **Sonstiges**: Anschaffungen des Vereins wie Putzmittel, Ausstattung Lagerraum, …

Die Auswahl der Kategorie wirkt sich nur in der buchhalterischen Darstellung der Bilanz aus (Finanzen \> Übersicht \> Bericht erstellen).

### IBAN

Die Eingabe der IBAN des Bankkontos der Produzentin ist dann erforderlich, wenn das [Foodcoop-Bankkonto mit der Foodsoft verknüpft](/de/documentation/admin/finances/bank-accounts) ist und Rechnungen aus der Foodsoft bezahlt oder automatisch als bezahlt markiert werden sollen.

- Einmaliges Aktivieren des Feldes IBAN unter Administration \> Einstellungen \> Finanzen \> IBAN verwenden
- Lieferantin: Eingabe der IBAN ohne Leerzeichen erforderlich
- Eine Prüfung der IBAN erfolgt nicht, das heißt, es ist möglich, eine ungültige IBAN einzugeben. Empfehlung daher: IBAN prüfen z.B. über [*https://www.iban-bic-rechner.at/iban-validator.php*](https://www.iban-bic-rechner.at/iban-validator.php) (copy-paste)

### Mindestbestellwert

Dieses Feld kann auf zwei Arten benutzt werden:
- als Text, der beim Bestellen angezeigt wird
- als Zahl für einen Geldbetrag, der einen Mindestbestellwert darstellt. Bei der Bestellung wird dann dieser Wert und der aktuelle Bestellwert von allen Bestellgruppen angezeigt. Beim Anlegen der Bestellung kann die Option „... nur wenn Mindestbestellwert erreicht ist“ ausgewählt werden.

> Bei der Angabe einer Zahl kann zusätzlich hinter der Zahl eine Währung bzw. ein Währungssymbol angegeben werden, z.B. `40 €`. Für eine Kommazahl muss ein Punkt verwendet werden: `39.90`. Wird ein Beistrich als Dezimaltrenner verwendet, wird alles ab dem Beistrich ignoriert, also `39,90` => 39.
{.is-success}

> Eine Mindestmenge für einen einzelnen Artikel gibst du [beim Artikel](/de/documentation/admin/article-units#mindestbestellmenge) an.
{.is-info}

### Synchronisierung

Mit *Synchronisierungsquelle*, *Synchronisierungsmethode* und *Synchronisierung automatisch ausführen* übernimmst du die Artikel aus einer anderen Foodsoft. Siehe [Lieferantinnen mit anderen Foodcoops teilen](/de/documentation/admin/shared-suppliers).

### Bestellmethode

Auf welchem Weg die Foodsoft die Bestellung an die Lieferantin schickt. Normalerweise ist nur *E-Mail* auswählbar.

## Lieferantin löschen

> Die Funktion „Löschen“ sollte mit besonderer Vorsicht verwendet werden! Besser Lieferantinnen umbenennen, statt neue zu erstellen und alte zu löschen.
{.is-warning}

Da mit einer Lieferantin Bestellungen und Rechnungen verknüpft sein können, wird eine Lieferantin nicht wirklich gelöscht. Sie bleibt in der Datenbank erhalten und verschwindet lediglich aus den Listen der Lieferantinnen, mit Ausnahme der Liste unter Finanzen \> Rechnungen \> Neue Rechnung anlegen, wo die Lieferantin mit einem † markiert sichtbar bleibt. Die Lieferantin kann nicht mehr bearbeitet werden, es ist auch nicht möglich, eine neue Lieferantin mit demselben Namen oder derselben IBAN zu erstellen.

> Ihr könnt Lieferantinnen, bei denen ihr momentan nicht (mehr) bestellt, z.B. mit "ZZ" am Anfang umbenennen, sodass sie in den Auswahllisten ganz am Ende stehen und es klar ist, dass sie ruhend gestellt sind. So stören sie in der Liste nicht so, und bleiben trotzdem bearbeitbar/reaktivierbar.
{.is-info}

> [*https://github.com/foodcoops/foodsoft/issues/832*](https://github.com/foodcoops/foodsoft/issues/832)
{.is-danger}

# Artikel

## Artikelfelder (Stammdaten)

Jeder Artikel in der Foodsoft hat folgende Variablen/Felder, notwendige sind mit \* vermerkt:

* \***Artikel ist verfügbar?** (Ja/Nein)
* \***Name** (Text, frei wählbar)
* \***Einheiten**: Bestellbar von Lieferantin in, Inhalt, Mindestbestellmenge, Wird abgerechnet nach, Für Mitglieder bestellbar in
* **Notiz** (Text, frei wählbar)
* \***Kategorie** (Name erstellter Kategorie)
* \***Nettopreis** (Kommazahl) mit der Einheit, auf die er sich bezieht, und **MwSt** (Prozent)
* **Pfand** (Kommazahl)
* **Endpreis** (wird berechnet)
* **Herkunft** (Text)
* **Produzentin** (Text)
* **Bestellnummer** (Text)

Details zu den Feldern, Hinweise zur Verwendung und derzeitige technische Einschränkungen werden in den folgenden Kapiteln erläutert.

### Artikel ist verfügbar?

Falls der Artikel nicht verfügbar ist, z.B. weil außerhalb der Saison, Häkchen entfernen. Der Artikel erscheint dann grau in der Artikelliste und wird in Bestellungen nicht aufgenommen.

### Name

Der Name des Artikels muss aus 4 bis 60 Zeichen bestehen.

> Es dürfen bei einer Lieferantin **nicht zwei Artikel mit demselben Namen** vorkommen. Wenn es z.B. denselben Artikel in unterschiedlichen Größen gibt, muss der Name individuell verschieden sein, beispielsweise „Roggen klein“ für 1 kg, „Roggen groß“ für 5 kg. Ausgenommen sind Lieferantinnen, deren Artikel vollständig aus einer [anderen Foodsoft übernommen](/de/documentation/admin/shared-suppliers) werden.
{.is-warning}

### Einheiten

Du legst getrennt fest, in welchen Mengen ihr bei der Lieferantin bestellt, in welchen Mengen die Mitglieder bestellen und wonach abgerechnet wird. Zum Beispiel bestellt ihr Apfelmost in Kisten, die Mitglieder aber einzelne Flaschen.

Die Felder und Beispiele dazu stehen auf der Seite [Artikeleinheiten](/de/documentation/admin/article-units).

### Notiz

Wird in der Bestellansicht ... angezeigt (Screenshot)

### Kategorie

Hier kannst du eine der angelegten Artikel-Kategorien (siehe eigener Abschnitt unten) auswählen. Falls keine geeignete Kategorie verfügbar ist, wähle irgendeine aus, speichere den Artikel, erstelle die Kategorie, bearbeite den Artikel und wähle die neu erstellte Kategorie aus.

### Nettopreis und Mehrwertsteuer

Grundsätzlich gibt es zwei Möglichkeiten, Preise einzugeben:
1. als Bruttopreis: Nettopreis = Preis inkl. Mehrwertsteuer in Kombination mit 0 % Mehrwertsteuer
2. als Nettopreis: Nettopreis = Preis exkl. Mehrwertsteuer in Kombination mit Mehrwertsteuersatz > 0

Rechts neben dem Nettopreis wählst du aus, auf welche Einheit er sich bezieht, z.B. auf eine Kiste oder eine Flasche.

Welche der beiden Varianten du auswählst, bleibt dir überlassen. Am einfachsten ist es, wenn du dich an der Preisliste der Lieferantin orientierst:
- sind dort Nettopreise angegeben, übernimmst du diese und gibst den Mehrwertsteuer-Prozentsatz ein; die Foodsoft berechnet automatisch den Bruttopreis und zeigt das Ergebnis auch gleich unter "Endpreis" an.
- sind dort Bruttopreise angegeben, übernimmst du diese und gibst für Mehrwertsteuer 0 ein. Der "Endpreis" ist gleich dem Nettopreis.

> Siehe auch grundlegende Infos zur [Mehrwertsteuer](/de/documentation/admin/finances/value-added-tax).
{.is-info}

> Für die FoodCoop-Mitglieder wird beim Bestellen in der Foodsoft der Bruttopreis angezeigt. Auf den Bestelllisten für die Lieferantinnen scheinen hingegen die Nettopreise auf.
{.is-warning}

> Der Mehrwertsteuersatz kann auch dazu "missbraucht" werden, einen prozentuellen Aufschlag oder Rabatt auf den Nettopreis zu erreichen, also zum Beispiel bewirkt `-50` % Mehrwertsteuer bei einem Nettopreis von 3,00 € einen Bruttopreis von 1,50 €. Auf den Bestelllisten für die Lieferantinnen scheint hingegen der Nettopreis von 3,00 € auf!
{.is-info}

> Der Standardwert für den Mehrwertsteuersatz, der beim Anlegen von neuen Artikeln im Feld erscheint, kann in den Einstellungen verändert werden.
{.is-info}

### Pfand

[Pfand](/de/documentation/admin/finances/deposits) wird im Bestellpreis inkludiert, und ist für Bestellerinnen nicht separat einsehbar. Daher ist es empfehlenswert, es bei der Artikelbezeichnung dazuzuschreiben, z.B.: **Joghurt im Glas (inkl. 50 ct Pfand)**.

> Mehr dazu, wie Pfand in einer Foodcoop gehandhabt werden kann, unter [Pfand](/de/documentation/admin/finances/deposits).
{.is-info}

> Bei den Bestelllisten, die von der Foodsoft erstellt werden, um sie an die Produzentinnen zu senden, ist das Pfand in den angegebenen Preisen nicht inkludiert. Manche Produzentinnen stellen keine eigenen Rechnungen, sondern verwenden diese Bestelllisten als Rechnung. Wenn die Produzentinnen das Pfand des zurückgegebenen Leerguts gutschreiben, muss das Pfand in den Bestelllisten inkludiert werden, indem das Pfand im Nettopreis der Artikel einberechnet und das Pfand auf 0 gesetzt wird.
{.is-warning}

> Ein Entwurf, wie die Anzeige des Pfands auch in der Bestellansicht realisiert werden könnte, ist hier zu finden: https://github.com/foodcoops/foodsoft/pull/1076
{.is-danger}

> Gib das Pfand immer für eine ganze Einheit der Lieferantin an, z.B. für die Kiste und nicht für die einzelne Flasche, auch wenn sich der Nettopreis auf die Flasche bezieht.
{.is-warning}

### Endpreis

Der Endpreis wird beim Bestellen in der Foodsoft angezeigt und beim Abrechnen der Bestellungen von den Foodsoft-Konten abgebucht.

**Endpreis = (Nettowert + Pfand) \* (100 % + MwSt)**

> Wenn ein Nettopreis und eine MwSt \> 0 eingegeben wird, muss also auch das Pfand als Nettopreis eingegeben werden, weil es auch mit der MwSt beaufschlagt wird. Falls nur der Bruttopfandwert bekannt ist, kann der Nettowert berechnet werden über
>
> Nettopfand = Bruttopfand / (100 % + MwSt)
{.is-warning}

### Herkunft

Herkunft des Artikels, je regionaler die Angabe, desto mehr Information über die Regionalität des Artikels.

### Produzentin

Falls die Lieferantin Produkte unterschiedlicher Produzentinnen anbietet, sonst leer lassen.

### Bestellnummer

Kann von der Lieferantin übernommen, selbst gewählt oder auch leer gelassen werden. Es ist ein Textfeld, sodass nicht nur Ziffern, sondern auch Groß- und Kleinbuchstaben und andere Zeichen wie zum Beispiel `-` oder ` ` (Leerzeichen) verwendet werden können.

> Tipp: wenn Bestellnummern selbst gewählt werden, ist es gut, mit der Nummerierung nicht bei 1, sondern z.B. bei 1000 anzufangen, um in den Bestelllisten, die an die Lieferantin gehen, Verwechslungen mit der Stückzahl zu reduzieren. Alternativ kann auch eine eindeutige Abkürzung gewählt werden wie zum Beispiel `Zg` für Zwiebel gelb und `Zr` für Zwiebel rot.
{.is-info}

> Beim wiederholten Importieren von Artikellisten einer Lieferantin erkennt die Foodsoft bestehende Artikel an der Bestellnummer. Ohne Bestellnummern geht das nur mit einer Liste, die aus derselben Foodsoft [exportiert](#artikel-exportieren) worden ist. Auch zum [Teilen mit anderen Foodcoops](/de/documentation/admin/shared-suppliers) sind Bestellnummern nötig.
{.is-warning}

## Artikel anlegen

1. Lieferantin auswählen unter "Artikel > Lieferantinnen/Artikel"
1. auf den Namen der Lieferantin und dann auf "Artikel" klicken oder in der entsprechenden Zeile direkt auf "Artikel"
1. "Neuer Artikel" anklicken
1. weitere Infos siehe "Artikel bearbeiten"

![neuer-artikel.png](/uploads-de/admin-suppliers-neuer-artikel.png)

Wenn das Fenster zu niedrig ist, scrolle nach unten zu den übrigen Feldern.

> Wenn du ins Dunkle außerhalb des Eingabefeldes klickst, bewirkt es das Gleiche, wie wenn du auf "Schließen" drückst, und alle Änderungen sind verloren.
{.is-warning}

> Wenn du einen ähnlichen Artikel anlegen willst, klicke bei einem bestehenden auf *Kopieren*. Alle Angaben samt Einheiten werden übernommen, nur den Namen musst du ändern.
{.is-success}

## Artikel bearbeiten

1. Lieferantin auswählen unter "Artikel > Lieferantinnen/Artikel"
1. auf den Namen der Lieferantin und dann auf "Artikel" klicken oder in der entsprechenden Zeile direkt auf "Artikel"
1. in der Zeile des Artikels "Bearbeiten" anklicken

![prod-artikel-bearbeiten.png](/uploads-de/admin-suppliers-prod-artikel-bearbeiten.png)

In der Liste steht unter *Einheit*, was die Mitglieder bestellen, und unter *Einh. Lief.*, was ihr bei der Lieferantin bestellt. Der Nettopreis gilt für die Einheit der Lieferantin, hier also für die Kiste.

Mit *Alle bearbeiten* kannst du alle Artikel der Lieferantin auf einmal ändern.

## Artikel aktualisieren

Artikeldetails wie Preis, Bezeichnung oder Menge können sich im Lauf der Zeit ändern. Hier wird beschrieben, wie diese Anpassungen durchgeführt werden können, und wie sich diese Änderungen auf bereits abgeschlossene oder laufende, noch offene Bestellungen auswirken.

| Bestellung | Was passiert, wenn du einen Artikel änderst |
| --- | --- |
| **offen** | Name, Einheiten, Preis und alle anderen Angaben ändern sich auch in der Bestellung. |
| **beendet oder abgerechnet** | Nichts. Die Bestellung behält die Angaben, die der Artikel beim Beenden hatte. |

> Informiere die Mitglieder, wenn du bei einer offenen Bestellung Einheiten oder Preise änderst. Sie haben ihre Mengen vielleicht schon eingegeben.
{.is-warning}

Stimmt bei einer beendeten Bestellung ein Preis nicht mehr, kannst du ihn [beim Abrechnen](/de/documentation/admin/orders#artikeleigenschaften-anpassen) ändern.

So gehst du vor:

- **Artikel bearbeiten**: einzeln mit *Bearbeiten* oder alle mit *Alle bearbeiten*.

- **Bestehenden Artikel aus laufender Bestellung herausnehmen (nicht mehr verfügbar)**: *entweder*
     1. zuerst unter *Bestellungen > Bestellverwaltung > Bestellung ... bearbeiten* die laufende Bestellung bearbeiten, beim Artikel dort das Häkchen wegklicken und dann *Bestellung aktualisieren*. Falls der Artikel bereits bestellt wurde, erscheint ein Warnhinweis, *Warnungen ignorieren* anwählen und erneut auf *Bestellung aktualisieren*; die Bestellungen der Bestellgruppen für diesen Artikel werden damit gelöscht! Dann erst unter *Artikel > Lieferantinnen/Artikel > Lieferantin > Artikel* den Artikel bearbeiten und als nicht verfügbar markieren. Bei umgekehrter Reihenfolge der Schritte scheint der Artikel beim Bearbeiten der laufenden Bestellung nicht mehr auf und kann dadurch nicht entfernt werden, obwohl er in der Bestellansicht noch vorhanden ist. *Oder:*
     2. zuerst unter *Bestellungen > Bestellverwaltung > Bestellung ... Anzeigen* die laufende Bestellung anschauen, ob und von wem der Artikel bereits bestellt wurde, falls die betroffenen Bestellgruppen informiert werden sollen. Dann unter *Artikel > Lieferantinnen/Artikel > Lieferantin > Artikel* den Artikel bearbeiten und als nicht verfügbar markieren. Unter *Bestellungen > Bestellverwaltung > Bestellung ... bearbeiten* die laufende Bestellung bearbeiten und dann *Bestellung aktualisieren*. Falls der Artikel bereits bestellt wurde, erscheint ein Warnhinweis, *Warnungen ignorieren* anwählen und erneut auf *Bestellung aktualisieren*; die Bestellungen der Bestellgruppen für diesen Artikel werden damit gelöscht!

- **Neuen Artikel in laufende Bestellung aufnehmen:** Unter *Artikel > Lieferantinnen/Artikel > Lieferantin > Artikel* den Artikel neu anlegen, dann unter *Bestellungen > Bestellverwaltung > Bestellung ... bearbeiten* die laufende Bestellung bearbeiten, beim neu hinzugefügten Artikel das Häkchen anklicken und schließlich *Bestellung aktualisieren*.

- **Aktualisierte Liste hochladen**: siehe [Artikel importieren](#artikel-importieren).

- **Artikel synchronisieren**, die in einer anderen Foodsoft gepflegt werden: siehe [Lieferantinnen mit anderen Foodcoops teilen](/de/documentation/admin/shared-suppliers).

## Artikel importieren

*Artikel \> Lieferantinnen/Artikel \> Artikel \> Artikel hochladen*

Du kannst Tabellen im Format .xlsx, .xls, .ods oder .csv hochladen. Nur das erste Tabellenblatt wird importiert, und die Spalten müssen die richtige Reihenfolge haben.

> Tabellen aus der Foodsoft 4 haben andere Spalten und können nicht mehr hochgeladen werden. [Exportiere](#artikel-exportieren) die Artikel neu.
{.is-warning}

![Seite zum Hochladen von Artikeln](/uploads-de/admin-suppliers-artikel-hochladen.png)

### Tabelle vorbereiten

Am einfachsten ist es, wenn du zuerst einen Artikel mit den passenden Einheiten in der Foodsoft anlegst, die Liste [exportierst](#artikel-exportieren) und diese Datei als Vorlage nimmst. Die Zeile dieses Artikels zeigt dir, wie du die anderen ausfüllst.

Du kannst auch die Preisliste der Lieferantin umbauen:

1. Preisliste in einem Tabellenprogramm (Excel, LibreOffice oder OpenOffice) öffnen
2. Erste Zeile markieren (am linken Rand auf Zeilennummer 1 klicken) und mit Strg-Plus eine Zeile einfügen
3. Auf der Seite zum Hochladen die Kopfzeile der Mustertabelle kopieren und mit Strg+Alt+V (Excel) bzw. Strg+Umschalt(Shift)+V (LibreOffice/OpenOffice) als unformatierten Text in die leere erste Zeile einfügen
4. Spalten der Preisliste so umordnen, dass sie zur Kopfzeile passen. Dazu Spalteninhalt ab der zweiten Zeile markieren und mit Strg+Alt an die richtige Position ziehen.
5. Einheiten eintragen (siehe unten)
6. Tabelle speichern und in der Foodsoft hochladen

Die erste Zeile wird beim Hochladen immer übersprungen.

### Spalten

| Spalte | Inhalt |
| --- | --- |
| **A: verf.** | `Ja`, wenn der Artikel verfügbar ist. Gilt nur für neue Artikel, bei bestehenden bleibt die Verfügbarkeit gleich. |
| **B: Bestellnummer** | Daran erkennt die Foodsoft bestehende Artikel. |
| **C: Name** | Zeilen ohne Namen werden übersprungen. |
| **D: Bestellbar von Lieferantin in (Einheit)** | Name der [Einheit](/de/documentation/admin/article-units), z.B. `Kiste` |
| **E: Benutzerdefinierte Einheit** | eigener Text statt Spalte D. Fülle nur eine der beiden Spalten aus. |
| **F: Inhalt** | z.B. `6 Flasche, 1 Liter` für 6 Flaschen mit je 1 Liter |
| **G: Mindestbestellmenge** | kann leer bleiben |
| **H: Wird abgerechnet nach (Einheit)** | Name der Einheit, kann leer bleiben |
| **I: Für Mitglieder bestellbar in (Menge)** | der Schritt, in dem die Mitglieder bestellen, z.B. `1` oder `0.5`. Darf nicht leer sein. |
| **J: Für Mitglieder bestellbar in (Einheit)** | Name der Einheit, kann leer bleiben |
| **K: Nettopreis** | |
| **L: pro (Preiseinheit)** | Name der Einheit, auf die sich der Preis bezieht. Darf nur bei benutzerdefinierten Einheiten leer sein. |
| **M: MwSt** | Prozentsatz ohne `%`. Wenn leer, gilt der Wert aus den Einstellungen. |
| **N: Pfand** | |
| **O: Notiz** | |
| **P: Kategorie** | wird mit den Namen und Schlagwörtern eurer [Kategorien](#beschreibung) verglichen |
| **Q: Herkunft** | |
| **R: Produzentin** | |
| **S** | Interne Nummer des Artikels. Sie steht nur in exportierten Dateien. Lass sie unverändert. |

> **Einheiten** musst du so schreiben, wie sie in der Foodsoft heißen, und in der Sprache, die du in deinem Profil eingestellt hast: `Kilogramm`, nicht `kg`. Kennt die Foodsoft eine Einheit nicht, zeigt sie eine Meldung mit der Einheit und dem Artikel, und nichts wird importiert.
{.is-warning}

> **Kommazahlen:** Schreibe in den Spalten F, G und I einen Punkt, also `0.5` statt `0,5`. Bei Preis und Pfand geht beides.
{.is-warning}

Bestellnummern, die du selbst vergibst, können z.B. 1001, 1002 … sein. Auf der Liste für die Lieferantin stehen sie neben der Menge, und große Zahlen verwechselt man damit nicht so leicht.

### Hochladen und prüfen

Nach dem Hochladen zeigt dir die Foodsoft neue und geänderte Artikel. Bei geänderten siehst du auch die alten Werte. Hier kannst du noch alles anpassen. Gespeichert wird erst, wenn du auf *Alle synchronisieren* klickst.

Diese Möglichkeiten kannst du beim Hochladen ankreuzen:

- **Nicht verfügbare Artikel löschen**: löscht bestehende Artikel, bei denen in Spalte A nicht `Ja` steht.
- **Artikel löschen, die nicht in der hochgeladenen Datei sind**: für vollständige neue Preislisten. Artikel ohne Bestellnummer bleiben erhalten.
- **Umstellung der Artikeleinheiten erneut freischalten**: siehe [Alte Artikel umstellen](/de/documentation/admin/article-units#alte-artikel-umstellen).

> Hat sich nur die Kategorie eines Artikels geändert, bemerkt die Foodsoft das nicht. Ändere sie beim Artikel selbst.
{.is-info}

## Artikel exportieren

*Artikel \> Lieferantinnen/Artikel \> Artikel \> Artikel herunterladen*

Alle Artikel der Lieferantin werden in eine [Textdatei im CSV-Format](/de/documentation/admin/lists) gespeichert. Du kannst sie mit einem Tabellenprogramm wie Excel oder Calc (LibreOffice) bearbeiten und wieder importieren. Das geht auch bei einer anderen Lieferantin oder in der Foodsoft einer anderen Foodcoop. Dort werden die Artikel aber nur an der Bestellnummer erkannt.

> Wenn mehrere Foodcoops dieselben Artikel verwenden, könnt ihr sie auch dauerhaft [teilen](/de/documentation/admin/shared-suppliers).
{.is-success}

## Artikel löschen

> Saisonal bzw. vorübergehend nicht verfügbare Artikel sollten besser als nicht verfügbar gekennzeichnet statt gelöscht werden. Sie können dann jederzeit wieder verfügbar gemacht werden.
{.is-info}

> Artikel können nicht gelöscht werden, solange sie Teil einer offenen Bestellung sind.
{.is-warning}

Bei abgeschlossenen oder abgerechneten Bestellungen bleiben die angezeigten Artikeldaten wie Name, Einheit, Preis erhalten, auch wenn der entsprechende Artikel gelöscht wird. 
### Alle Artikel einer Lieferantin löschen

Die Anzahl der angezeigten Artikel erhöhen, sodass alle angezeigt werden, am Ende der Liste „alle auswählen“, rechts daneben "Artikel löschen".

> Es werden nur jene Artikel ausgewählt und gelöscht, die in der aktuellen Ansicht sichtbar sind.
{.is-warning}

# Kategorien

Kategorien ermöglichen es, Artikel zu gruppieren. In der Bestellansicht wird für jede Kategorie eine Überschrift angelegt und dann die Artikel dieser Kategorie. Kategorien sind global, das heißt, jede Kategorie ist für alle Lieferantinnen gleichermaßen gültig und auswählbar.

In einer neu angelegten Foodsoft-Instanz gibt es zunächst nur die Kategorie "other". Sie kann z.B. in "Sonstiges" umbenannt werden. Andere Kategorien müsst ihr für eure Foodcoop selbst erstellen.

## Beispiele

### Beispiel Gemüselieferantin

Kategorien
- Gemüse
- Säfte
- Öle
- Essig
- Eingemachtes
- Pflanzen
- Obst

Die Bestellliste sieht dann beispielsweise so aus (dargestellte Kategorien Eingemachtes, Essig und Gemüse):

![bestellung-kategorien.png](/uploads-de/admin-suppliers-bestellung-kategorien.png)

### Beispiel Weinlieferantin
- Rotwein
- Weißwein
- Sekt und Prosecco

Da aus den Namen der Weine oft nicht hervorgeht, ob es sich um einen Weiß- oder Rotwein handelt, ist es über die Kategorie klar zugeordnet:

- **Rotwein**
   - Zweigelt
   - St. Laurent
- **Weißwein**
   - Gemischter Satz
   - Muskateller
- **Sekt und Prosecco**
   - Riesling
   - Zweigelt rosé

## Kategorien anzeigen

Artikel > Kategorien

## Neue Kategorie anlegen

Artikel > Kategorien > Neue Kategorie anlegen

### Name
Eine möglichst selbsterklärende und prägnante Bezeichnung für die Kategorie.

> Beim Bestellen werden die Artikel nach Kategorien gruppiert und darin alphabetisch sortiert angezeigt.
>
> Die Kategorien werden ebenfalls alphabetisch sortiert angezeigt.
{.is-info}

> Tipp: Damit die Kategorien beim Bestellen nach einer bestimmten Reihenfolge angezeigt werden, z.B. sodass Frischwaren zuoberst stehen, vor den Kategorienamen ein Präfix setzen.
>
> Beispiel:
>
> (a) Fruchtgemüse
>
> (a) Wurzelgemüse
>
> (c) Eier
>
> (m) Getreideprodukte
>
> usw.
{.is-info}

### Beschreibung

Dieses optionale Feld kann entweder zur Beschreibung der Kategorie (wird nur in der Kategorien-Liste angezeigt, nicht beim Bestellen) oder als kommagetrennte Liste an Schlagwörtern für den [Import per CSV/Excelliste](/de/documentation/admin/suppliers#artikel-importieren) verwendet werden, um neue Artikel automatisiert bestimmten Kategorien zuzuordnen.

> Die Inhalte der Spalte "Kategorie" in der CSV werden sowohl mit den Kategorienamen als auch mit den Schlagwörtern aus der Kategoriebeschreibung verglichen. Ist die Kategorie in der CSV in einem Kategorienamen enthalten oder stimmt sie exakt mit einem Schlagwort überein (Groß-/Kleinschreibung egal), wird die Kategorie mit der engsten Übereinstimmung vorausgewählt.
>
> Die Kategorie des Artikels kann im darauffolgenden Menü noch manuell angepasst werden, bzw. muss ausgewählt werden, falls keine Übereinstimmung gefunden wurde.
{.is-info}

> Beispiel:
>
> Kategorie "(a) Fruchtgemüse"
>
> Beschreibung "Zucchini, Tomaten, Paradeiser, Paprika"
>
> -> CSV mit Artikel mit Kategorie "Paprika" oder "Frucht" wird der Kategorie "(a) Fruchtgemüse" zugeordnet, Artikel mit Kategorie "Paprika grün" oder "Diverses Fruchtgemüse" jedoch nicht.
>
> Beschreibung "Zucchini, Tomaten, Paradeiser, Paprika grün"
>
> -> CSV mit Artikel mit Kategorie "Paprika grün" wird der Kategorie "(a) Fruchtgemüse" zugeordnet, Artikel mit Kategorie "Paprika" jedoch nicht.
{.is-info}

> Die Kategoriebeschreibung kann aus maximal 255 Zeichen bestehen.
{.is-warning}

## Kategorie bearbeiten

Hier kannst du Name und Beschreibung einer Kategorie anpassen. Die interne Zuordnung von Artikeln und Kategorien erfolgt über eine ID (eine eindeutige Zahl, die die Foodsoft automatisch für jede neue erstellte Kategorie vergibt), sodass Zuordnungen erhalten bleiben, auch wenn du den Namen der Kategorie änderst.

## Kategorie löschen

> Eine Kategorie kann nicht gelöscht werden, solange Artikel ihr zugeordnet sind. Es erscheint dann eine Fehlermeldung.
>
> Die betreffenden Artikel müssen erst herausgesucht und entweder gelöscht oder anderen Kategorien zugewiesen werden, danach lässt sich die Kategorie löschen.
{.is-warning}
