---
title: Lieferantinnen mit anderen Foodcoops teilen
description: Artikellisten zwischen mehreren Foodsofts teilen und synchronisieren
---

Wenn mehrere Foodcoops bei derselben Lieferantin bestellen, muss nur eine von ihnen die Artikel pflegen. Die anderen übernehmen sie mit einem Link in ihre Foodsoft. Auch eine Lieferantin mit eigener Foodsoft oder passender Software kann ihre Artikel so zur Verfügung stellen.

> Diese Funktion gibt es ab der Foodsoft 5. Sie ersetzt das Programm `sharedlists`.
{.is-info}

# Eigene Artikel teilen

> Gib allen Artikeln, die du teilen willst, eine [Bestellnummer](/de/documentation/admin/suppliers#bestellnummer). Artikel ohne Bestellnummer können die anderen Foodsofts nicht übernehmen.
{.is-warning}

1. Klicke unter *Artikel > Lieferantinnen/Artikel* auf den Namen der Lieferantin.
2. Klicke auf *Teilen*. Damit wird ein Link erzeugt.
3. Schicke den Link an die anderen Foodcoops.

![Seite einer Lieferantin mit dem Link zum Teilen](/uploads-de/admin-shared-suppliers-teilen.png)

> Wer den Link kennt, kann die Artikel und Preise dieser Lieferantin lesen, ohne sich anzumelden. Ändern kann sie damit niemand.
{.is-info}

Mit *Nicht mehr teilen* wird der Link ungültig. Wenn du die Lieferantin später wieder teilst, entsteht ein neuer Link, den du allen noch einmal schicken musst.

# Artikel übernehmen

## Lieferantin einrichten

1. [Lege die Lieferantin an](/de/documentation/admin/suppliers#anlegen), falls es sie bei euch noch nicht gibt.
2. Bearbeite die Lieferantin und füge den Link, den du bekommen hast, bei *Synchronisierungsquelle* ein.
3. Wähle eine Synchronisierungsmethode (siehe unten) und speichere.

![Felder für die Synchronisierung](/uploads-de/admin-shared-suppliers-quelle.png)

| Methode | Was passiert | Geeignet für |
| --- | --- | --- |
| **Alle Artikel (neue sind verfügbar)** | Alle Artikel werden übernommen. Neue können sofort bestellt werden. | kleine Lieferantinnen, deren ganzes Angebot ihr bestellt |
| **Alle Artikel (neue sind nicht verfügbar)** | Alle Artikel werden übernommen. Neue sind erst bestellbar, wenn du sie auf verfügbar setzt. | kleine Lieferantinnen, bei denen ihr eine Auswahl trefft |
| **Artikel zum Import auswählen** | Du suchst dir einzelne Artikel aus. Nur diese werden aktualisiert. | Großhandel mit vielen Artikeln |

> Mit den ersten beiden Methoden können höchstens 200 Artikel übernommen werden, wenn euer Server nicht anders eingestellt ist. Nimm bei größeren Listen die dritte.
{.is-info}

## Synchronisieren

Öffne die Artikelliste der Lieferantin und klicke auf *Synchronisieren*. Die Foodsoft vergleicht die Artikel anhand der Bestellnummer und zeigt dir, was neu ist und was sich geändert hat. Übernommen wird erst etwas, wenn du auf *Alle synchronisieren* klickst.

![Neue Artikel vor dem Übernehmen](/uploads-de/admin-shared-suppliers-synchronisieren.png)

- Kategorien werden nicht mitgeschickt. Wähle sie für neue Artikel selbst aus.
- Artikel, die es in der Quelle nicht mehr gibt, bleiben bei euch erhalten. Lösche sie selbst oder setze sie auf nicht verfügbar.
- Eigene Änderungen an übernommenen Artikeln werden beim nächsten Mal überschrieben.

## Einzelne Artikel auswählen

Bei der Methode *Artikel zum Import auswählen* gibt es in der Artikelliste die Schaltfläche *Suchen/Importieren*. Suche nach dem Namen und klicke bei den gewünschten Artikeln auf *importieren*. *Synchronisieren* aktualisiert danach nur die Artikel, die du importiert hast.

## Täglich synchronisieren

Mit dem Häkchen bei *Synchronisierung automatisch ausführen (täglich)* werden Änderungen jeden Tag übernommen, ohne dass sie jemand prüft.

> Synchronisiere beim ersten Mal selbst und kontrolliere die Artikel. Schalte die tägliche Synchronisierung erst danach ein.
{.is-success}

Was mit offenen und abgeschlossenen Bestellungen passiert, wenn sich ein Artikel ändert, steht unter [Artikel aktualisieren](/de/documentation/admin/suppliers#artikel-aktualisieren).

# Artikel aus anderer Software

Die Quelle muss keine Foodsoft sein. Es kann auch eine Datei im JSON-Format auf einem Web- oder FTP-Server sein, die gleich aufgebaut ist wie die Daten hinter einem Link zum Teilen. Die Adresse beginnt dann mit `https://` oder `ftp://`.

> Die Methode *Artikel zum Import auswählen* funktioniert nur, wenn der Server auch das Suchen unterstützt.
{.is-info}
