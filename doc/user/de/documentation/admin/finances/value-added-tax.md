---
title: Brutto, Netto, Mehrwertsteuer
description: Steuerliches in der Foodcoop erfassen und verwalten
---

# Mehrwertsteuer

> Die Mehrwertsteuer (abgekürzt MwSt, auch Umsatzsteuer) ist eine Steuer für Lieferungen oder Leistungen, die nur bei der Letztverbraucherin/dem Letztverbraucher zum Tragen kommt. Wie hoch sie ist, hängt vom Land ab. In vielen Ländern gibt es neben dem Normalsteuersatz einen ermäßigten Steuersatz, z.B. für bestimmte Lebensmittel.

> Diese Seite erklärt, wie Foodcoops üblicherweise mit der Mehrwertsteuer umgehen, und ersetzt keine Steuerberatung. Welche Regeln für eure Foodcoop gelten, hängt vom Land und von eurer Rechtsform ab.
{.is-warning}

## Wie Foodcoops mit Mehrwertsteuer umgehen

Grundsätzlich muss für alle Artikel, die eine Foodcoop an ihre Mitglieder weitergibt, eine Mehrwertsteuer bezahlt werden. Die Bemessung und Abfuhr der Mehrwertsteuer ist jedoch Aufgabe der Lieferantin. Für die Foodcoop ist es nur wichtig, dass sie von Lieferantinnen Rechnungen bekommt, auf denen vermerkt ist, wie viel Mehrwertsteuer angefallen ist.

> Eine Firma wie z.B. ein Lebensmittelhandel kauft bei Lieferantinnen zu Netto-Preisen ein, muss aber ihren Kundinnen Bruttopreise verrechnen und die Differenz (= Mehrwertsteuer) dem Finanzamt abführen. Eine Foodcoop ist jedoch keine Firma, weshalb die Lieferantin die Mehrwertsteuerabgabe erledigen muss.
{.is-info}

Die Preisinformationen z.B. in Form von Preislisten von Lieferantinnen enthalten manchmal Preise ohne Mehrwertsteuer (netto), manchmal mit Mehrwertsteuer (brutto). Der Foodcoop müssen von den Lieferantinnen immer Bruttobeträge in Rechnung gestellt werden, genauso wie ihren Mitgliedern immer Bruttopreise verrechnet werden müssen. Die Foodcoop reicht die Mehrwertsteuer nur von ihren Mitgliedern an die Lieferantinnen weiter, die sie dann dem Finanzamt zuführen müssen.

> Die Mehrwertsteuer muss beim [Anlegen von Artikeln in der Foodsoft](/de/documentation/admin/suppliers) nicht eingegeben werden. Sie kann eingegeben werden, wenn von der Lieferantin Netto-Preisinformationen vorliegen. Wenn die Lieferantin Bruttopreise angibt, ist es übersichtlicher, keine Mehrwertsteuer einzugeben (Netto = Brutto, Mehrwertsteuer = 0 %).
{.is-info}

## Netto- und Bruttobeträge in der Foodsoft

Netto- und Bruttobeträge werden an verschiedenen Stellen der Foodsoft angezeigt. Die Bedeutung ist dabei grundsätzlich wie oben beschrieben, allerdings spielt der Pfandbetrag auch eine Rolle, falls vorhanden.

### Nettobetrag

Artikelkosten ohne Mehrwertsteuer und ohne Pfand

Der Nettopreis eines Artikels bezieht sich auf die Einheit, die du beim Artikel auswählst, siehe [Artikeleinheiten](/de/documentation/admin/article-units#nettopreis-pro).

### Bruttobetrag
Artikelkosten mit Mehrwertsteuer und mit Pfand. Die Foodsoft berechnet auch auf das Pfand die Mehrwertsteuer.

> Netto- und Bruttobetrag sind gleich, wenn keine Mehrwertsteuer eingegeben wurde, bzw. unterscheiden sich um das Pfand, falls für den Artikel eines eingegeben wurde.
{.is-info}

## Rundungsdifferenzen

Durch folgende unterschiedliche Berechnungsarten der Mehrwertsteuer bei Bestellungen bzw. Rechnungen kann es zu Differenzen im Cent-Bereich kommen:
- Foodsoft: Mehrwertsteuer wird auf einzelne Artikel berechnet und dabei auf Cent gerundet, der Gesamtbetrag ist die Summe von gerundeten Einzelbeträgen. Beispiel: Artikelpreis netto 2,34 Euro, brutto mit 5 % MwSt 2,457 = gerundet 2,46 Euro, davon 10 Stück: 10 * 2,46 = 24,60 Euro.
- Lieferantinnen: Netto-Artikelpreise werden für den Rechnungsbetrag summiert, auf den Gesamtbetrag wird prozentuell die MwSt aufgeschlagen. Beispiel: Artikelpreis netto 2,34 Euro, davon 10 Stück: 10 * 2,34 = 23,40 Euro, plus 5 % MwSt: 24,57 Euro. Differenz zum Foodsoft-Betrag: 3 Cent!

> Daher ist es vorteilhaft, Nettopreise eher auf den nächsten ganzen Centbetrag aufzurunden, also z.B. 1,10 statt 1,09 Euro. Dadurch können systematische Verluste der Foodcoop vermieden werden, besonders wenn von einer Lieferantin viele Artikel bzw. Einheiten mit kleinen Geldbeträgen bestellt werden.
{.is-info}

> Die Differenz aufgrund von Rundungsfehlern kann maximal 1 Cent pro Artikel ausmachen. Wenn also z.B. insgesamt 60 Artikel bestellt wurden, kann der Fehler nur 60 Cent sein. Eine größere Differenz muss ihre Ursache woanders haben.
{.is-info}

## Mehrwertsteuersätze

Welcher Mehrwertsteuersatz für einen Artikel gilt, steht üblicherweise auf der Preisliste oder der Rechnung der Lieferantin. Ähnliche Artikel können unterschiedlich besteuert sein, z.B. Milch und pflanzliche Milchersatzprodukte.
