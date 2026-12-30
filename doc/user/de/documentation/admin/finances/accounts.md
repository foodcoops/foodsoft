---
title: Foodsoft-Konten für Guthaben der Mitglieder
description: >-
  Verwaltung der Guthaben-Konten aller Foodcoop-Mitglieder und Transaktionen
  (Menü "Finanzen" > "Konten verwalten")
---

Jede Bestellgruppe hat in der Foodsoft automatisch ein virtuelles Konto, das ein Guthaben für die Bestellgruppe darstellt. Die Guthabenstände können von Finanzberechtigten in der Foodsoft manuell verändert werden (z.B. aufgrund von Zahlungseingängen im E-Banking des Foodcoop-Bankkontos), oder automatisch durch eine Anbindung der Foodsoft an das Bankkonto der Foodcoop. Die Foodsoft kann die Kosten für Bestellungen und Mitgliedsbeiträge von diesem Guthaben abbuchen.

Auch die Foodcoop selbst hat ein Konto, auf das z.B. die Mitgliedsbeiträge, die von den Bestellgruppen abgebucht werden, gutgeschrieben werden können.

# Kontotransaktionsklassen und -transaktionstypen

## Einleitung
Zusammengefasst:
* **Kontotransaktionsklassen:** Überkategorie für Transaktionstypen
* **Kontotransaktionstypen:** Ermöglicht Transaktionen (Foodsoft sowie Bank) zu kategorisieren und dadurch separate Konten (vergleichbar mit Konten der Buchhaltung)

Das Guthaben der Foodsoft-Konten der einzelnen Bestellgruppen kann über **Transaktionsklassen** in mehrere Teilguthaben aufgeteilt werden, zum Beispiel für Bestellungen und für Mitgliedsbeitrag. Diese können getrennt aufgeladen werden (siehe auch Zahlungsreferenz-Rechner), und Kontostände werden auch für die Mitglieder separat angezeigt. In den Transaktionslisten (Foodsoft-Kontoauszüge) gibt es für jede Klasse eine eigene Spalte.

**Transaktionstypen** sind in Ergänzung zum Verwendungszweck („Notiz“) bei Transaktionen zu sehen. Während bei Notiz der Text frei wählbar ist, können bei Transaktionstyp nur jene Typen ausgewählt werden, die auch vorher angelegt wurden. Dadurch wird es möglich, ähnliche Transaktionen zu gruppieren und einzeln zu bilanzieren, siehe dazu die Beispiele im Folgenden. Transaktionstypen sind jeweils einer Transaktionsklasse zugeordnet, sodass die Klasse automatisch über den Typ ausgewählt wird.

Bei folgenden Funktionen in der Foodsoft ist jeweils eine Transaktionsklasse auszuwählen:
- Finanzen \> Konten verwalten
  - neue Transaktion
  - neue Überweisungen eingeben
- Finanzen \> Bestellungen abrechnen \> abrechnen
- Finanzen \> Bankkonten \> Transaktionen zuordnen (Auswahl erfolgt automatisch aufgrund der Zahlungsreferenzcodes)
- Finanzen \> Bankkonten \> Finanzlink erstellen \> Kontotransaktion hinzufügen

Ist eine neue Foodcoop entstanden, gibt es standardmäßig (default) eine Klasse „Other“ mit einem Kontotransaktionstyp (KTT) „**Foodcoop**“. Das ist das Mindestmaß, das vom System her notwendig ist (und daher angelegt wird), um grundlegende Funktionalität anzubieten. Da alle Foodcoops (FCs) sehr unterschiedlich organisiert sind und arbeiten, gibt es keinen Leitfaden für „die richtige Einstellung“, sondern: Von FC zu FC gibt es unterschiedliche Herangehensweisen, Bedürfnisse und somit Einstellungen. Durch Erstellung einiger zusätzlicher Kontotransaktionstypen und der Anbindung des Vereinskontos bietet die Foodsoft zusätzlich zum Bestellen eine vereinfachte (doppelte) Buchführung.

## Empfehlungen für Transaktionsklassen und -typen

### Transaktionsklasse „Guthaben Bestellungen“
- Transaktionstyp **Überweisung Guthaben**, Kürzel G für Aufbuchung von Guthaben durch Mitglieder
- Transaktionstyp **Foodsoft** für Abbuchungen für Bestellungen durch Foodcoop
- Vorschläge für weitere Transaktionstypen (Anfangsbuchstaben im Alphabet hinter F wichtig, damit „Foodsoft“ als Standard bei Auswahllisten an erster Stelle steht):
    - **Spende**: wenn Mitglieder der Foodcoop einen Betrag spenden, der dem Mitglied abgebucht und der Foodcoop gutgeschrieben wird
    - **Lieferung**: wenn ein Foodcoop-Mitglied selbst bezahlte Ware liefert und mit Foodsoft-Guthaben bezahlt wird
    - **Zuschuss Fahrtkosten**
    - **Spesen** für Anschaffungen (z.B. Mitglied besorgt und bezahlt aus eigener Tasche Glühbirnen für Lagerraum, bekommt Betrag über Foodsoft gutgeschrieben)
    - **Pfandauszahlung** (siehe auch [Pfand](/de/documentation/admin/finances/deposits))
    - **Vorschuss Guthaben** (für Notfälle, wenn die Banktransaktion zu lange dauert, Transaktion soll dann wieder gelöscht werden, wenn das Guthaben eintrifft; Vorteil: man kann in der exportierten Kontodatei nach diesen Transaktionen suchen und prüfen, ob sie alle storniert wurden.)

### Transaktionsklasse „Guthaben Mitgliedsbeitrag“
  - Transaktionstyp **Überweisung Mitgliedsbeitrag**, Kürzel M für Aufbuchung von Guthaben für Mitgliedsbeitrag durch Mitglieder
  - Transaktionstyp **Mitgliedsbeitrag** für Abbuchung des Mitgliedsbeitrags durch Foodcoop
    - Option *Für Kontostand ignorieren* sollte bei dieser Klasse angewählt werden, damit das Guthaben für Mitgliedsbeitrag nicht zum verfügbaren Guthaben für Bestellungen hinzugerechnet wird.

In der Ansicht *Finanzen \> Konten verwalten* sind die Transaktionsklassen als Spalten abgebildet und ermöglichen einen Überblick der evtl. noch nicht erfolgten Einzahlungen (z.B. Mitgliedsbeitrag).

## Kontotransaktionsklassen und -typen erstellen und bearbeiten

Die Kontotransaktionsklassen sowie -typen können in den administrativen Einstellungen angezeigt, hinzugefügt, verändert oder gelöscht werden:

-> Menü: **Administration > Finanzen**

### Kontotransaktionsklasse

Der blaue Knopf (rechts oben) "Kontotransaktionsklasse anlegen" öffnet einen Dialog:

![admin_finances_accounts_transaktionsklasse-erstellen.png](/uploads-de/admin-finances-accounts-transaktionsklasse-erstellen.png){.align-center}

* **Name:** Name der Transaktionsklasse
* **Für Kontostand ignorieren:** siehe unten

### Kontotransaktionstyp

Bei der Transaktionsklasse, in der ein neuer Typ erstellt werden soll, auf den grünen Knopf "Neuen Kontotransaktionstyp anlegen" drücken. Folgender Dialog öffnet sich:

![admin_finances_accounts_kontotransaktionstyp-erstellen.png](/uploads-de/admin-finances-accounts-kontotransaktionstyp-erstellen.png){.align-center}

* **Name (notwendig):** Name des Kontotransaktionstyps
* **Kontotransaktionsklasse (notwendig):** Kontotransaktionsklasse, in der der Typ angelegt wird
* **Kurzname:** Kürzel des Kontotransaktionstyps (notwendig bei automatischen Banktransaktionen)
* **Bankkonto:** Zielkonto bei/für Banküberweisungen

## Transaktionsklassen von der Berechnung des verfügbaren Guthabens ausschließen (*Für Kontostand ignorieren*)

Das verfügbare Guthaben eines Mitglieds bestimmt, ob das Mitglied noch weitere Bestellungen tätigen kann: wird das minimale verfügbare Guthaben kleiner als Null, kann nicht mehr bestellt werden. Grundsätzlich wird das verfügbare Guthaben für jede Bestellgruppe nach der Formel `(Summe der Guthaben in allen Transaktionsklassen) MINUS (noch nicht abgerechnete Bestellungen)` berechnet. Die Option *Für Kontostand ignorieren* bewirkt, dass die jeweilige Transaktionsklasse nicht zur Berechnung des verfügbaren Guthabens herangezogen wird. Das ist z.B. für die Transaktionsklasse der Mitgliedsbeiträge sinnvoll.

# Kontoauszüge anzeigen

*Finanzen \> Konten verwalten*
- Liste Bestellgruppen: Kontoauszug \> Kontoauszug der Bestellgruppe anzeigen
  - gelöschte Bestellgruppen sind nicht auswählbar
- **Alle Transaktionen**: alle Transaktionen aller (auch bereits gelöschter) Bestellgruppen (gekennzeichnet mit †) werden angezeigt
  - Kontoauszug von gelöschter Bestellgruppe rekonstruieren: Transaktion der Bestellgruppe suchen, in der Spalte „Bestellgruppe“ auf den Link klicken: alle Kontotransaktionen und End-Kontostand werden angezeigt
- **Foodcoop-Transaktionen**: eigenes Konto für Foodsoft, wo z.B. Mitgliedsbeiträge hingebucht werden können, siehe *Sammeltransaktionen manuell durchführen*.
- **Finanzlink erstellen**: ...

## Summe aller Guthaben ermitteln

> Hier fehlt noch eine detaillierte Beschreibung.
{.is-info}

# Transaktionen durchführen

## Transaktionen einzeln manuell durchführen

Finanzen \> Konten verwalten
- Bestellgruppe suchen über Suchfeld, blättern oder Anzahl der dargestellten Einträge erhöhen
- Bei der entsprechenden Bestellgruppe *Neue Transaktion* anklicken
- **Kontotransaktionstyp**: passenden auswählen, standardmäßig ist der alphabetisch erste ausgewählt.
- **Betrag**:
   - Positiver Betrag: Guthaben erhöht sich, negativer Betrag: Guthaben verringert sich.
   - Cent-Betrag mit Komma oder Punkt als Dezimaltrenner eingeben: 1,25 oder 1.25 möglich.
- Notiz: Text eingeben, der die Buchung beschreibt in Ergänzung zum Kontotransaktionstyp.

Beispiele:
- Guthaben Bestellung: 100 €, manuelle Buchung, weil Zahlungsreferenzcode fehlerhaft
- Zuschuss Fahrtkosten: 10 €, Apfelhof 3.5.
- Guthaben Bestellung: -10 €, Umwandlung Guthaben Bestellung in Mitgliedsbeitrag
- Guthaben Mitgliedsbeitrag: 10 €, Umwandlung Guthaben Bestellung in Mitgliedsbeitrag

## Transaktionen automatisch durchführen

Bei Zahlungseingang am Foodcoop-Bankkonto Guthaben für die Bestellgruppe aufladen: siehe [Bankkonto mit Foodsoft verknüpfen](/de/documentation/admin/finances/bank-accounts).

Wenn auf eurem Server das Plugin für den Zahlungsdienst [Mollie](https://www.mollie.com/) eingerichtet ist, können Mitglieder ihr Guthaben auch per Online-Zahlung aufladen. Es wird dann automatisch gutgeschrieben.

## Sammeltransaktionen manuell durchführen

Wenn mehreren Bestellgruppen unterschiedliche Beträge (egal, ob positiv oder negativ), aber mit gleichem Text und gleichem Transaktionstyp zu buchen sind, insbesondere für die Abbuchung von Mitgliedsbeiträgen, siehe unten eigener Abschnitt.

*Finanzen \> Konten verwalten \> Neue Überweisungen eingeben*
- **Cent-Beträge: Punkt statt Komma** als Dezimaltrenner verwenden! Also z.B. **1.25** für 1,25 € = 1 € 25 Cent. Sonst wird der Cent-Betrag abgeschnitten, also 1,25 ergibt 1,00 €.
- Foodcoop-Transaktion erstellen: Die Summe aller eingegebenen Beträge wird mit umgekehrtem Vorzeichen dem Foodsoft-Konto „Foodcoop“ gegengebucht (siehe [Foodsoft-Kontoauszüge anzeigen](#kontoauszüge-anzeigen)).
- Finanzlink erstellen: ...

## Bestellungen abbuchen

Wie Mitgliedern das Guthaben für Bestellungen abgebucht werden kann, findest du unter [Bestellung abrechnen](/de/documentation/admin/orders#bestellung-abrechnen).

## Mitgliedsbeiträge abbuchen

Empfohlene Vorgehensweise:
- Administration \> Finanzen: Transaktionsklassen anlegen wie oben beschrieben:
  - Mitglieder können über Zahlungsreferenzcodes selbst ihre Guthaben für Mitgliedsbeitrag und Bestellung aufladen.
  - Monatlich wird der Mitgliedsbeitrag per Sammeltransaktion vom „Guthaben Mitgliedsbeitrag“ abgebucht wie im Folgenden beschrieben.
  - Der Kontostand aller Transaktionsklassen wirkt sich grundsätzlich auf das verfügbare Guthaben für Bestellungen aus, solange bei einzelnen Transaktionsklassen nicht die Option *Für Kontostand ignorieren* aktiviert ist. Daher sollte diese Option für die Transaktionsklasse der Mitgliedsbeiträge aktiviert werden (neu März 2021).

### Aktivierung und Vorbereitung

> Es gibt derzeit (2022-03) noch kein Admin-Interface, um die Funktion *Alle Bestellgruppen mit Mitgliedsbeitrag hinzufügen* (siehe unten) zu aktivieren. Es geht nur über einen [direkten Eingriff in die Datenbank](/de/documentation/admin/datenbank#mitgliedsbeitrag-sammelbuchung-aktivieren).
{.is-danger}

In der Datenbanktabelle `settings`  bei `foodcoop.(foodcoop name).custom_fields` ergänzen:
```
ordergroup:
  - name: membership_fee
    label: Mitgliedsbeitrag
    financial_transaction_source: true
    hint: Als negative Zahl eingeben, z.B. -10, kein Leerzeichen zwischen Minus und Zahl!
    placeholder: '-10'
```

- Administration \> Einstellungen \> ...*(ergänzen, sobald Interface implementiert)*
- Einmalig erforderlich: Alle Bestellgruppen über *Administration \> Bestellgruppen* einzeln bearbeiten: Mitgliedsbeitrag mit minus eingeben, also z.B. `-10` für 10 € Mitgliedsbeitrag
- Wenn neue Bestellgruppen angelegt werden: Mitgliedsbeitrag eintragen!

> Leerzeichen zwischen Minus und Betrag wie z.B. `- 10` sind nicht zulässig, der Betrag wird als 0 interpretiert.
{.is-warning}

### Abbuchung von Mitgliedsbeiträgen

- Finanzen \> Konten verwalten \> Neue Überweisungen eingeben
- Kontotransaktionstyp: empfohlen, eine Kategorie „Mitgliedsbeitrag“ wie oben beschrieben anzulegen und auszuwählen
- Text: Empfehlung: für welchen Zeitraum wird der Mitgliedsbeitrag abgebucht, z.B. „Juli 2020“
- *Alle Bestellgruppen mit Mitgliedsbeitrag hinzufügen*
- Foodcoop-Transaktion erstellen: Die Summe aller eingezogenen Mitgliedsbeiträge wird dem Foodsoft-Konto „Foodcoop“ gutgeschrieben. Dadurch bekommst du einen Überblick, wie viele Mitgliedsbeiträge die Foodcoop bezieht.
