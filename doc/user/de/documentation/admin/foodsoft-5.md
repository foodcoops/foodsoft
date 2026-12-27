---
title: Umstieg auf Foodsoft 5
description: Was sich gegenüber Foodsoft 4 ändert, und was nach dem Update zu tun ist
---

> Stand: Entwicklungsversion vom 25.12.2026 (nach 5.0.0-rc1). Bis zur Veröffentlichung von Foodsoft 5.0 können sich Details noch ändern.
{.is-info}

# Was ist neu?

## Für alle Mitglieder

- Artikel können in sinnvollen Schritten bestellt werden, z.B. 0,5 kg Karotten, siehe [Bestellen](/de/documentation/usage/order#bestellen)
- Das Feld *Toleranz* erscheint nur noch bei Artikeln, bei denen es etwas bewirkt
- Überarbeitete Oberfläche, die auch am Smartphone besser funktioniert

## Für die Administration

- [Flexible Einheiten](/de/documentation/admin/suppliers#einheiten-überblick): Liefereinheit, Einheit für Mitglieder und Abrechnungseinheit können sich unterscheiden
- [Mindestbestellmenge pro Artikel](/de/documentation/admin/suppliers#mindestbestellmenge-des-artikels)
- [Artikel mit anderen Foodcoops teilen und synchronisieren](/de/documentation/admin/suppliers#artikel-teilen-und-synchronisieren)
- Änderungen an Artikeln [verändern alte Bestellungen nicht mehr](/de/documentation/admin/suppliers#artikel-aktualisieren)
- Bestellungen können mit einem Plugin auch [per FTP](/de/documentation/admin/suppliers#bestellmethode-und-bestell-url) an Großhändler geschickt werden
- [Startdatum für den ersten Bankimport](/de/documentation/admin/finances/bank-accounts#bankkonto-anlegen)
- [Profildaten standardmäßig sichtbar](/de/documentation/admin/settings#sonstiges)

# Vor dem Update

1. **Datenbank sichern.** 
2. Artikellisten wichtiger Lieferantinnen als CSV exportieren, um später vergleichen zu können. Sie können in Foodsoft 5 nicht wieder importiert werden, weil sich der [Spaltenaufbau](/de/documentation/admin/suppliers#dateiformat) geändert hat.
3. Am besten alle laufenden Bestellungen beenden und möglichst alle beendeten abrechnen.
4. Notieren, bei welchen Artikeln es **sowohl ein Gebinde (Gebindegröße über 1) als auch Pfand** gibt.

# Nach dem Update

## Pfand bei Gebinden korrigieren

> Betrifft alle Artikel mit Pfand und einer Gebindegröße über 1. Ohne Korrektur wird den Mitgliedern **zu wenig Pfand** verrechnet.
{.is-danger}

In Foodsoft 4 galt das Pfand pro Einheit (z.B. Flasche), in Foodsoft 5 gilt es pro Liefereinheit (z.B. Kiste). Beim Update wird der Preis umgerechnet, das Pfand aber nicht.

Beispiel: Kiste mit 6 Flaschen, 1,00 € pro Flasche und 0,50 € Pfand pro Flasche, ohne Mehrwertsteuer

| | Preis | Pfand | Preis pro Flasche für Mitglieder |
|---|---|---|---|
| Foodsoft 4 | 1,00 € pro Flasche | 0,50 € pro Flasche | 1,50 € |
| direkt nach dem Update | 6,00 € pro Kiste | 0,50 € pro Kiste | 1,08 € |
| nach der Korrektur | 6,00 € pro Kiste | 3,00 € pro Kiste | 1,50 € |

Das Pfand muss also **mit der Gebindegröße multipliziert** werden, am schnellsten unter *Artikel > Lieferanten/Artikel > Artikel > Alle bearbeiten*. Prüfe auch Bestellungen, die beim Update beendet, aber noch nicht abgerechnet waren: Hier muss das Pfand [in der Abrechnung](/de/documentation/admin/orders#artikeleigenschaften-anpassen) korrigiert werden.

## Einheiten umwandeln

Nach dem Update funktionieren alle Artikel weiter. Ihre Einheiten sind aber noch als Text gespeichert: aus der Gebindegröße 6 und der Einheit `500 g` wird `6x500 g` mit dem Inhalt 6 Stück. Damit die Foodsoft umrechnen kann, wandelst du sie für jede Lieferantin einmal um:

1. *Artikel > Lieferanten/Artikel > Artikel* 
2. **Alte Artikeleinheiten migrieren...** anklicken
3. **Artikel-Backup herunterladen**, dann *Nächster Schritt*
4. Für jede bisherige Einheit macht die Foodsoft einen Vorschlag. Kontrolliere ihn und passe ihn an. Unter *Betroffene Artikel* siehst du, für welche Artikel er gilt. Wo der Vorschlag nicht passt, entfernst du das Häkchen bei *Konvertieren*.
5. **Migration jetzt durchführen**

So sehen typische Vorschläge aus:

| Gebindegröße und Einheit in Foodsoft 4 | Liefereinheit | Inhalt | Für Mitglieder bestellbar in |
|---|---|---|---|
| 1 x `kg` | Kilogramm | -- | 1 × Kilogramm |
| 1 x `500 g` | Stück | 500 Gramm | 1 × Stück |
| 6 x `Flasche` | Packung | 6 Flasche | 1 × Flasche |
| 6 x `500 g` | Stück | 3000 Gramm | 500 × Gramm |

> Kontrolliere besonders Vorschläge wie in der letzten Zeile. Sie sind rechnerisch richtig, aber für Mitglieder schwer verständlich, weil Mengen und Preise dann in Gramm angezeigt werden. Besser ist z.B. die Liefereinheit *Kiste* mit dem Inhalt 6 *Packung*, für Mitglieder bestellbar in 1 × *Packung*. 
{.is-warning}

- Einheiten, die die Foodsoft nicht erkennt, scheinen in der Liste nicht auf. Diese Artikel behalten ihren Text und können einzeln [bearbeitet](/de/documentation/admin/suppliers#artikel-bearbeiten) werden.
- Nach dem Durchführen verschwindet die Schaltfläche, auch wenn du nicht alle Artikel umgewandelt hast. Du kannst sie beim [Hochladen von Artikeln](/de/documentation/admin/suppliers#ablauf) mit der Option *Einheitenmigration erneut freischalten* wieder anzeigen.
- Am besten migrierst du, solange bei der Lieferantin keine Bestellung läuft.

## Kontrollieren

- Eine Testbestellung anlegen, bestellen und wieder löschen: Stimmen Preise, Schritte und Gebinde?
- Eigene [Javascripts in der Fußzeile](/de/documentation/admin/setting-javascripts) und angepasstes CSS prüfen. Die Oberfläche wurde technisch erneuert, manche Anpassungen funktionieren deshalb nicht mehr.
- Eigene [Datenbankabfragen](/de/documentation/admin/datenbank#änderungen-in-foodsoft-5) anpassen

# Für Betreiberinnen von Foodsoft-Servern

- **sharedlists** wird nicht mehr unterstützt. Der Eintrag `shared_lists` in `app_config.yml` entfällt, und die Verknüpfung bestehender Lieferantinnen geht beim Update verloren. Ersatz: [Artikel teilen und synchronisieren](/de/documentation/admin/suppliers#artikel-teilen-und-synchronisieren).
- **Neue Cronjobs**: Artikel synchronisieren (täglich 3 Uhr) und abgelaufene Bank-Links löschen (wöchentlich).
- **Anhänge löschen**: Der wöchentliche Cronjob `prune_old_attachments` lief bisher wegen eines Tippfehlers nie. Jetzt läuft er. Ist in `app_config.yml` der Wert `attachment_retention_days` gesetzt, werden damit **alle** älteren Anhänge gelöscht, auch die von Rechnungen.

> Prüfe vor dem Update, ob `attachment_retention_days` gesetzt ist, und entferne den Eintrag, wenn Rechnungen in der Foodsoft aufbewahrt werden.
{.is-danger}

## Umstieg vom Fork foodcoopsat/foodsoft

Die österreichischen Foodcoops verwenden bisher eine [eigene Variante](https://github.com/foodcoopsat/foodsoft) der Foodsoft. Bankanbindung, Finanzbericht und Anhänge bei Benutzerinnen sind im Hauptzweig enthalten. Zu beachten ist:

| Im Fork | Im Hauptzweig |
|---|---|
| Schnittstelle für Abhol-Apps (`/api/v1/pickup`) fix eingebaut | Plugin `pickup_api`, muss im `Gemfile` aktiviert werden |
| Plugin `pyapp` | Plugin `services`, muss aktiviert werden (`use_services`) |
| Plugin `printer` aktiviert | muss im `Gemfile` aktiviert werden |
| Schnittstelle `/api/v1/mirko` | nicht vorhanden |
| Einstellung *API key* | nicht vorhanden, Zugriff nur über [Apps](/de/documentation/admin/settings#apps) (OAuth) |
| Befehle zum erneuten Senden fehlgeschlagener E-Mails (`retry_failed_message_emails`, `retry_failed_order_emails`) | nicht vorhanden |
| alte Anhänge werden nie automatisch gelöscht | siehe oben |
