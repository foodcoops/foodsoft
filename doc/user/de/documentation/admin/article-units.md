---
title: Artikeleinheiten
description: In welchen Mengen Artikel bei der Lieferantin und von den Mitgliedern bestellt und abgerechnet werden
---

Lieferantinnen verkaufen ihre Artikel oft in anderen Mengen, als die Mitglieder sie brauchen: Der Apfelmost kommt in der Kiste, die Mitglieder wollen einzelne Flaschen. Deshalb kannst du in der Foodsoft für jeden Artikel getrennt festlegen,

- in welcher Einheit ihr ihn bei der Lieferantin bestellt,
- in welcher Einheit und welchen Schritten die Mitglieder ihn bestellen,
- in welcher Einheit ihr ihn in Empfang nehmt und abrechnet,
- auf welche Einheit sich der Preis bezieht.

Die Foodsoft rechnet zwischen diesen Einheiten um.

> Diese Einheiten gibt es ab der Foodsoft 5. In der Foodsoft 4 gab es stattdessen eine frei wählbare Einheit und eine Gebindegröße. Wie ihr eure alten Artikel umstellt, steht unter [Alte Artikel umstellen](#alte-artikel-umstellen). Was sich sonst noch geändert hat, findest du unter [Umstieg auf die Foodsoft 5](/de/documentation/upgrade-5).
{.is-info}

# Arten von Einheiten

- **Standardisierte Einheiten** wie Kilogramm, Gramm oder Liter: Die Foodsoft weiß, wie sie zusammenhängen, zum Beispiel dass 1 Kilogramm 1000 Gramm hat.
- **Stückeinheiten** wie Stück, Flasche, Packung oder Kiste: Die Foodsoft weiß nicht, wie viel darin ist. Das gibst du unter *Inhalt* an.
- **Benutzerdefinierte Einheiten**: ein selbst gewählter Text mit höchstens 15 Zeichen.

> Verwende benutzerdefinierte Einheiten nur, wenn keine andere passt. Die Foodsoft kann mit ihnen nicht rechnen.
{.is-warning}

Bei der Einheit für die Lieferantin macht die Art einen wichtigen Unterschied:

| | Stückeinheit | Standardisierte Einheit |
| --- | --- | --- |
| **Beispiel** | Kartoffeln im Sack zu 25 kg | Karotten nach Kilogramm |
| **Bestellung bei der Lieferantin** | nur ganze Säcke | jede Menge, z.B. 5,5 kg |
| **Es wurden 23 kg bestellt** | Es fehlen 2 kg, damit der Sack voll ist | 23 kg werden bestellt |
| **[Toleranz](/de/tutorials/toleranz)** | möglich | nicht nötig, das Feld fehlt |

# Felder

Du findest diese Felder, wenn du unter *Artikel > Lieferantinnen/Artikel* einen [Artikel anlegst oder bearbeitest](/de/documentation/admin/suppliers#artikel-anlegen).

## Bestellbar von Lieferantin in

Die Einheit, in der ihr bei der Lieferantin bestellt, z.B. *Kiste* oder *Kilogramm*. In der Artikelliste steht sie in der Spalte *Einh. Lief.*.

Für eine eigene Bezeichnung wählst du *Benutzerdefiniert* und tippst sie daneben ein.

## Inhalt

Was in einer Einheit der Lieferantin enthalten ist, z.B. 6 Flaschen in einer Kiste. Klicke dafür auf *Inhalt hinzufügen*.

Du kannst mehrere Zeilen anlegen. Jede bezieht sich auf die Zeile davor, z.B. *6 Flasche pro Kiste* und dann *1 Liter pro Flasche*.

Bei standardisierten Einheiten brauchst du meist keinen Inhalt.

## Mindestbestellmenge

Wie viel ihr von diesem Artikel mindestens bestellen müsst, gerechnet in der Einheit der Lieferantin. Beispiel: Die Brauerei verkauft Bier nur ab 2 Kisten. Lass das Feld leer, wenn es keine Mindestmenge gibt.

> Einen Mindestbestellwert für die gesamte Bestellung legst du bei der [Lieferantin](/de/documentation/admin/suppliers#mindestbestellwert) fest.
{.is-info}

## Wird abgerechnet nach

In dieser Einheit gibst du an, wie viel geliefert wurde, wenn du eine [Bestellung in Empfang nimmst](/de/documentation/admin/orders#bestellungen-in-empfang-nehmen) und abrechnest.

Bei Artikeln, die nach Gewicht verkauft werden, ist eine Gewichtseinheit am besten, auch wenn die Mitglieder sie stückweise bestellen. Siehe [Beispiel Krautkopf](#stückweise-bestellen-nach-gewicht-abrechnen).

## Für Mitglieder bestellbar in

Hier gibst du eine Zahl und eine Einheit an. Die Zahl ist der Schritt, in dem die Mitglieder bestellen können:

- *1 × Flasche*: 1, 2, 3 … Flaschen
- *0,5 × Kilogramm*: 0,5 kg, 1 kg, 1,5 kg …

> Wenn du als Einheit *Gramm* wählst, sehen die Mitglieder den Preis für ein einziges Gramm, und der ist meist auf 0,00 € gerundet. Wähle besser *Kilogramm* mit einem kleinen Schritt, z.B. 0,1.
{.is-warning}

## Nettopreis pro

Neben dem Nettopreis wählst du aus, auf welche Einheit er sich bezieht, z.B. 15 € pro Kiste oder 2,50 € pro Flasche. Nimm die Einheit, die in der Preisliste der Lieferantin steht.

> Das Pfand bezieht sich immer auf die Einheit der Lieferantin, auch wenn du beim Preis eine andere wählst. Bei einer Kiste mit 6 Flaschen zu je 0,30 € Pfand gibst du also 1,80 € ein.
{.is-warning}

# Beispiele

## Ganze Kiste, einzelne Flaschen

Der Apfelhof liefert Apfelmost in Kisten zu 6 Flaschen mit je 1 Liter. Eine Kiste kostet 15 € und 1,80 € Pfand. Die Mitglieder bestellen Flaschen.

![Artikel Apfelmost bearbeiten](/uploads-de/admin-article-units-kiste.png)

Die Mitglieder sehen den Preis für eine Flasche: 2,80 €. Bestellt wird nur, wenn sich ganze Kisten ausgehen.

## Beliebige Mengen nach Gewicht

Der Apfelhof wiegt Äpfel nach Wunsch ab, das Kilogramm kostet 2,40 €. Die Mitglieder bestellen in Schritten von einem halben Kilogramm.

![Artikel Äpfel bearbeiten](/uploads-de/admin-article-units-gewicht.png)

Hier sind alle Einheiten *Kilogramm*. Bestellt wird genau so viel, wie die Mitglieder zusammen wollen.

## Großer Sack zum Aufteilen

Kartoffeln kommen im Sack zu 25 kg um 35 €. Die Mitglieder füllen sich ihre Menge selbst ab.

![Artikel Kartoffeln bearbeiten](/uploads-de/admin-article-units-sack.png)

Die Mitglieder bestellen kiloweise zu 1,40 € pro Kilogramm. Damit der Sack voll wird, können sie eine [Toleranz](/de/tutorials/toleranz) angeben.

## Stückweise bestellen, nach Gewicht abrechnen

Krautköpfe werden stückweise bestellt, sind aber verschieden schwer. Ein durchschnittlicher Krautkopf hat 2 kg und kostet 3 €.

![Artikel Krautkopf bearbeiten](/uploads-de/admin-article-units-stueck.png)

Weil nach *Kilogramm* abgerechnet wird, gibst du nach der Lieferung das gewogene Gewicht an, z.B. 4,3 kg für 2 Krautköpfe. Auch bei den einzelnen Bestellgruppen kannst du das Gewicht eintragen.

# Mehrere Artikel auf einmal bearbeiten

Unter *Artikel > Lieferantinnen/Artikel > Artikel > Alle bearbeiten* steht in jeder Zeile die Einheit der Lieferantin. Die übrigen Einheiten öffnest du mit dem Zahnrad daneben.

![Alle Artikel einer Lieferantin bearbeiten](/uploads-de/admin-article-units-alle-bearbeiten.png)

# Auswählbare Einheiten festlegen

*Artikel > Artikeleinheiten*

> Dafür brauchst du die [Berechtigung](/de/documentation/admin/users) "Artikeldatenbank".
{.is-info}

Die Foodsoft kennt sehr viele Einheiten. Damit die Auswahl beim Bearbeiten von Artikeln überschaubar bleibt, enthält sie nur die gebräuchlichsten. Auf dieser Seite kannst du Einheiten zur Auswahl hinzufügen oder daraus entfernen.

![Liste der Artikeleinheiten](/uploads-de/admin-article-units-liste.png)

Suche nach dem Namen oder dem Symbol der Einheit. Findest du sie nicht, entferne das Häkchen bei *Nur empfohlene*. Dann werden alle Einheiten durchsucht.

Wenn du eine Einheit entfernst, bleiben Artikel, die sie schon verwenden, unverändert.

# Alte Artikel umstellen

Beim Umstieg auf die Foodsoft 5 werden alle Artikel automatisch übernommen. Einheit und Gebindegröße werden dabei zu einer benutzerdefinierten Einheit:

| | Foodsoft 4 | Foodsoft 5 nach dem Umstieg |
| --- | --- | --- |
| **Einheit** | 500 g | Bestellbar von Lieferantin in: 10x500 g |
| **Gebindegröße** | 10 | Inhalt: 10 Stück |
| **Bestellung der Mitglieder** | 500 g | 1 Stück |
| **Nettopreis** | 1,50 € | 15 € |

Damit könnt ihr weiterarbeiten wie bisher. Umrechnen kann die Foodsoft aber erst, wenn ihr auf die neuen Einheiten umstellt. Dabei hilft ein Assistent, den ihr für jede Lieferantin einzeln startet:

1. Öffne *Artikel > Lieferantinnen/Artikel* und klicke bei der Lieferantin auf *Artikel*.
2. Klicke auf *Alte Artikel umstellen*
3. Klicke auf *Artikel-Backup herunterladen* und hebe die Datei auf.
4. Klicke auf *Nächster Schritt*.
5. Prüfe die Vorschläge und passe sie an, wenn nötig. Entferne das Häkchen bei Einheiten, die bleiben sollen, wie sie sind.
6. Klicke auf *Umstellung jetzt durchführen*.
7. Kontrolliere in der Artikelliste die Einheiten und Preise.

![Vorschläge für neue Einheiten](/uploads-de/admin-article-units-migration.png)

Jede Zeile gilt für alle Artikel, die dieselbe alte Einheit haben. Einheiten, die der Assistent nicht erkennt, z.B. `Flasche 0,5l`, fehlen in der Liste. Bearbeite diese Artikel danach selbst.

> Der Preis bleibt beim Umstellen gleich. Wähle deshalb eine Einheit für die Lieferantin, die dieselbe Menge meint wie vorher. Für einen Artikel mit der Einheit `500 g` ist das *Stück* mit 500 Gramm als Inhalt. Mit *Kilogramm* würde aus 1,50 € für 500 g ein Preis von 1,50 € für 1 kg.
{.is-danger}

Die Schaltfläche verschwindet, wenn die Umstellung abgeschlossen ist. Falls du sie noch einmal brauchst, setze beim [Hochladen einer Artikelliste](/de/documentation/admin/suppliers#artikel-importieren) das Häkchen bei *Umstellung der Artikeleinheiten erneut freischalten*.
