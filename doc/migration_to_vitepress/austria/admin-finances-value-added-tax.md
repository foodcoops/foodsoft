# /de/documentation/admin/finances/value-added-tax

Original passages from `doc/user/de/documentation/admin/finances/value-added-tax.md`, before they were moved or replaced.

## Mehrwertsteuer (Österreich)

This was replaced.

````md
# Mehrwertsteuer (Österreich)

> Die Mehrwertsteuer (abgekürzt MwSt, auch Umsatzsteuer) ist eine Steuer für Lieferungen oder Leistungen, die nur bei der Letztverbraucherin/dem Letztverbraucher zum Tragen kommt. Der Mehrwertsteuersatz beträgt **grundsätzlich 20 Prozent** (sogenannter "Normalsteuersatz"). Für einige Waren/Dienstleistungen gilt ein ermäßigter Mehrwertsteuersatz z.B. für **Lebensmittel von 10 Prozent**, Details siehe unten. Der ermäßigte Steuersatz von **13 Prozent** kann z.B. unter bestimmten Voraussetzungen für landwirtschaftliche Direktvermarktung herangezogen werden.

Weitere Infos:
- https://www.oesterreich.gv.at/lexicon/M/Seite.991672.html
- https://www.usp.gv.at/steuern-finanzen/umsatzsteuer.html
- Umsatzsteuergesetz: https://www.ris.bka.gv.at/GeltendeFassung.wxe?Abfrage=Bundesnormen&Gesetzesnummer=10004873
````

## Rundungsdifferenzen

This was replaced.

````md
- Foodsoft: Mehrwertsteuer wird auf einzelne Artikel berechnet und dabei auf Cent gerundet, der Gesamtbetrag ist die Summe von gerundeten Einzelbeträgen. Beispiel: Artikelpreis netto 2,34 Euro, brutto mit 10% MwSt 2,574 = gerundet 2,57 Euro, davon 10 Stück: 10 * 2,57 = 25,70 Euro.
````

## Rundungsdifferenzen

This was replaced.

````md
- Lieferantinnen: Netto-Artikelpreise werden für den Rechnungsbetrag summiert, auf den Gesamtbetrag wird prozentuell die MwSt aufgeschlagen. Beispiel: Artikelpreis netto 2,34 Euro, davon 10 Stück: 10 * 2,34 = 23,40 Euro, plus 10% MwSt: 25,74. Differenz zum Foodsoft-Betrag: 4 Cent!
````

## Mehrwertsteuersätze

This was replaced.

````md
## Mehrwertsteuersätze

### 20% Mehrwertsteuersatz

Der normale Mehrwertsteuersatz beträgt 20 %, ausgenommen die im Folgenden angeführten Lebensmittel und landwirtschaftlichen Produkte.

### 10% Mehrwertsteuersatz

Auszug aus dem Anhang 1 des [Umsatzsteuergesetzes](https://www.ris.bka.gv.at/GeltendeFassung.wxe?Abfrage=Bundesnormen&Gesetzesnummer=10004873):
- genießbare **Waren tierischen Ursprungs**:
  - Fleisch und genießbare Schlachtnebenerzeugnisse, Gelatine
  - Fische, ausgenommen Zierfische; Krebstiere, Weichtiere und andere wirbellose Wassertiere
  - Milch und Milcherzeugnisse
  - Vogeleier
  - natürlicher Honig
- **Gemüse**
- **Früchte**
- trockene, ausgelöste **Hülsenfrüchte**, auch geschält oder zerkleinert
- **Nüsse**
- **Gewürze und Kräuter**: Minze, Lindenblüten und -blätter, Salbei, Kamillenblüten, Holunderblüten und anderer Haustee, Hopfen (Blütenzapfen), Lupulin, Rosmarin, Beifuß, Basilikum und Dost in Aufmachungen für den Einzelverkauf als Gewürz
- **Getreide** und Müllereierzeugnisse:
  - Mehl, Grieß, Flocken, Granulat und Pellets von Kartoffeln
  - Mehl und Grieß von trockenen Hülsenfrüchten
  - Stärke von Weizen, Mais und Kartoffeln
- **Ölsamen** und ölhaltige Früchte sowie Mehl daraus
- **Fette und Öle**:
  - Schweineschmalz und Geflügelfett, Premierjus und Speisetalg
  - genießbare pflanzliche Öle sowie deren Fraktionen, auch raffiniert, jedoch nicht chemisch modifiziert
  - genießbare tierische oder pflanzliche Fette und Öle sowie deren Fraktionen, ganz oder teilweise hydriert, umgeestert, wiederverestert oder elaidiniert, auch raffiniert, jedoch nicht weiterverarbeitet
  - Margarine; genießbare Mischungen oder Zubereitungen von tierischen oder pflanzlichen Fetten und Ölen sowie von Fraktionen verschiedener Fette und Öle dieses Kapitels, ausgenommen genießbare Fette und Öle sowie deren Fraktionen der Position 1516
- **Zucker** und Zuckerwaren, Süßungsmittel, ausgenommen chemisch reine Fructose und chemisch reine Maltose
- **Kakaopulver** ohne Zusatz von Zucker oder anderen Süßmitteln
- **Schokolade** und andere kakaohaltige Lebensmittelzubereitungen
- **Backwaren**: Zubereitungen aus Getreide, Mehl, Stärke oder Milch
- Zubereitungen von Gemüse, Früchten, Nüssen oder anderen Pflanzenteilen, ausgenommen Frucht- und Gemüsesäfte
- Milch und Milcherzeugnisse, mit Zusätzen, ausgenommen Zusätze von Kaffee, Tee oder Mate und von Auszügen, Essenzen und Konzentraten aus Kaffee, Tee oder Mate und von Zubereitungen auf der Grundlage dieser Waren
- **Essig**: Speiseessig und Essigsäure
- **Salz**: Speisesalz
- Mischungen von **Riechstoffen**
- Waren der monatlichen **Damenhygiene** aller Art

> Nicht darunter fallen Lebensmittel wie Kaffee, Teearten wie z.B. schwarzer Tee, Getränke wie Säfte, Bier und Wein.
{.is-warning}

> Während Milcherzeugnisse nur mit 10 % MwSt besteuert werden, sind es bei veganen pflanzlichen Milchersatzprodukten wie z.B. Sojamilch 20 %!
{.is-warning}

### 13% Mehrwertsteuersatz

Manche Landwirte verrechnen einen Einheitssteuersatz von 13 %.

> Wenn sich jemand auskennt, unter welchen für Foodcoops relevanten Bedingungen dieser Mehrwertsteuersatz zum Einsatz kommen kann, bitte hier ergänzen.
{.is-danger}
````
