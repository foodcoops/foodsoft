---
title: Umstieg auf die Foodsoft 5
description: Was sich mit der Foodsoft 5 ändert und was vor und nach dem Umstieg zu tun ist
---

Diese Seite ist für Foodcoops, die bisher die Foodsoft 4.9 verwendet haben. Sie hat drei Teile:

- [Für Mitglieder](#für-mitglieder): was beim Bestellen und Abholen anders ist
- [Für Administratorinnen](#für-administratorinnen): was ihr vorbereiten und danach umstellen müsst
- [Für Serverbetreiberinnen](#für-serverbetreiberinnen): was beim Einspielen der neuen Version zu beachten ist

# Für Mitglieder

Bestellungen, Guthaben, Nachrichten und dein Zugang bleiben erhalten. Du meldest dich an wie bisher.

- **Neues Aussehen**: Die Foodsoft sieht etwas anders aus. Die Menüpunkte sind aber fast alle dort, wo sie waren.
- **Mengen eintippen**: Du kannst die Menge beim [Bestellen](/de/documentation/usage/order#bestellungen-bearbeiten) direkt in das Feld eintippen, statt oft auf + zu klicken.
- **Teilmengen**: Bei manchen Artikeln kannst du auch Mengen wie 0,5 kg bestellen.
- **Umrechnen**: Eine Schaltfläche neben der Menge [rechnet zwischen Einheiten um](/de/documentation/usage/order#mengen-umrechnen), z.B. von Kilogramm in Stück.
- **Toleranz**: Das Feld gibt es nur noch bei Artikeln, bei denen die [Toleranz](/de/tutorials/toleranz) eine Rolle spielt.
- **Selbstbedienung**: Wenn deine Foodcoop das möchte, trägst du beim Abholen selbst ein, [was du mitgenommen hast](/de/documentation/usage/order#selbstbedienung).

> Achte bei deinen ersten Bestellungen auf die Spalte *Einheit*. Wenn deine Foodcoop einen Artikel umgestellt hat, kann eine Menge von 1 etwas anderes bedeuten als früher, z.B. 1 kg statt 500 g.
{.is-warning}

# Für Administratorinnen

## Was sich ändert

| Bereich | Bisher | Foodsoft 5 | Mehr dazu |
| --- | --- | --- | --- |
| **Artikel** | Einheit als freier Text und Gebindegröße | Eigene Einheiten für Lieferantin, Mitglieder, Abrechnung und Preis | [Artikeleinheiten](/de/documentation/admin/article-units) |
| **In Empfang nehmen** | Anzahl der Gebinde | Menge in der Einheit, nach der abgerechnet wird, z.B. Flaschen oder Kilogramm | [Bestellungen in Empfang nehmen](/de/documentation/admin/orders#bestellungen-in-empfang-nehmen) |
| **Artikel ändern** | Änderungen wirken sich auch auf alte Bestellungen aus | Abgerechnete Bestellungen bleiben, wie sie waren | [Artikel aktualisieren](/de/documentation/admin/suppliers#artikel-aktualisieren) |
| **Artikel hochladen** | Tabelle mit den alten Spalten | Tabelle mit neuen Spalten, alte Dateien passen nicht mehr | [Artikel importieren](/de/documentation/admin/suppliers#artikel-importieren) |
| **Artikel gemeinsam pflegen** | eigenes Programm `sharedlists` | Lieferantinnen direkt zwischen Foodsofts teilen | [Lieferantinnen teilen](/de/documentation/admin/shared-suppliers) |
| **Abweichungen beim Abholen** | auf Papier, danach in die Foodsoft übertragen | auf Wunsch durch die Mitglieder selbst | [Selbstbedienung](/de/documentation/usage/order#selbstbedienung) |

> Beim *In Empfang nehmen* passiert am leichtesten ein Fehler: Kommen 2 Kisten mit je 6 Flaschen, gibst du jetzt **12** ein und nicht mehr 2. Sag das allen, die in eurer Foodcoop Bestellungen annehmen.
{.is-danger}

## Vor dem Umstieg

1. Macht mit den Betreiberinnen eures Servers einen Zeitpunkt aus, zu dem möglichst wenige Bestellungen offen sind.
2. Nehmt gelieferte Bestellungen in Empfang und [rechnet sie ab](/de/documentation/admin/orders#bestellung-abrechnen), soweit das möglich ist.
3. Exportiert eure Artikellisten, damit ihr Preise und Einheiten später vergleichen könnt.
4. Kopiert euch den Inhalt von *Angepasstes CSS* und *Fußzeile Webseite* aus *Administration > Einstellungen > Layout*, falls ihr dort etwas eingetragen habt.
5. Informiert eure Mitglieder. Den [Teil für Mitglieder](#für-mitglieder) könnt ihr verlinken.

## Nach dem Umstieg

### Sofort

1. Öffnet eine Bestellung und vergleicht ein paar Artikel und Preise mit den exportierten Listen. In der Artikelliste steht der Preis jetzt für das ganze Gebinde, also z.B. 15 € für 10 × 500 g statt 1,50 €.
2. Prüft, ob alle Seiten richtig aussehen, falls ihr eigenes CSS oder JavaScript verwendet. Beides kann durch das neue Aussehen nicht mehr passen. Neue Fassungen der Beispiele findet ihr unter [JavaScripts](/de/documentation/admin/setting-javascripts).
3. Schaut euch die neuen [Einstellungen](/de/documentation/admin/settings) an und entscheidet, ob ihr die Selbstbedienung verwenden wollt.

### In Ruhe: Artikel umstellen

Alte Artikel funktionieren weiter. Damit die Foodsoft umrechnen kann, müsst ihr sie aber auf die neuen Einheiten umstellen. Das geht für jede Lieferantin einzeln, ihr müsst also nicht alles auf einmal machen:

1. Beginnt mit einer kleinen Lieferantin, bei der gerade keine Bestellung offen ist. Änderungen an Artikeln gelten auch für offene Bestellungen.
2. Folgt der Anleitung unter [Alte Artikel umstellen](/de/documentation/admin/article-units#alte-artikel-umstellen).
3. Kontrolliert danach die Preise.
4. Legt eine Bestellung an und schaut sie euch aus der Sicht eines Mitglieds an.

> Der Assistent rechnet die Preise nicht um. Wird aus `500 g` die Einheit *Kilogramm*, ist der Preis danach falsch.
{.is-danger}

### Bei Bedarf

- **Tabellen zum Hochladen**: Exportiert die Artikel einmal neu und verwendet diese Datei als Vorlage.
- **`sharedlists`**: Die Verbindung gibt es nicht mehr, auch nicht den Import von Artikellisten per E-Mail. Eure Artikel bleiben erhalten. Um sie weiter gemeinsam zu pflegen, [teilt die Lieferantin](/de/documentation/admin/shared-suppliers) in einer der Foodsofts und tragt den Link in den anderen ein.
- **Bankkonto**: Je nach Bank kann die Foodsoft Umsätze über ein Gateway abholen und Rechnungen bezahlen, siehe [Bankkonto](/de/documentation/admin/finances/bank-accounts).

# Für Serverbetreiberinnen

## Vor dem Update

1. **Sichert die Datenbank und die hochgeladenen Dateien.** Das Update baut die Tabellen der Artikel um. Der sichere Weg zurück zur Foodsoft 4 ist diese Sicherung.
2. Probiert das Update zuerst mit einer Kopie der Datenbank aus. Bei vielen Artikeln und Bestellungen kann es länger dauern.
3. Prüft `attachment_retention_days` in `config/app_config.yml` (siehe unten).
4. Sagt den Foodcoops auf eurem Server Bescheid, wann ihr umstellt, und verweist sie auf den [Teil für Administratorinnen](#für-administratorinnen).

> Die Einstellung `attachment_retention_days` wurde in der Foodsoft 4.9 wegen eines Fehlers im mitgelieferten Cronjob nicht angewendet, jetzt funktioniert sie. Ist sie gesetzt, werden **alle** älteren Dateien gelöscht: Anhänge von Rechnungen, Nachrichten und Benutzerinnen und auch die Dateien unter *Foodcoop > Dokumente*. Entfernt sie, wenn ihr das nicht wollt.
{.is-danger}

## Update durchführen

1. Haltet Webserver, Worker und Cronjobs an.
2. Spielt die neue Version ein. Mit [Docker](https://github.com/foodcoops/foodsoft/blob/master/doc/SETUP_PRODUCTION.md) ist alles Nötige im Image enthalten. Ohne Docker braucht ihr Ruby 3.4 und müsst danach `bundle install` und `rake assets:precompile` ausführen.
3. Aktualisiert die Datenbank mit `bundle exec rake db:migrate`. Bei mehreren Foodcoops auf einem Server: `bundle exec rake multicoops:run TASK=db:migrate`
4. Aktualisiert die Cronjobs (siehe unten) und startet alles wieder.

## Cronjobs

Mit Docker werden die Cronjobs automatisch angepasst. Sonst erzeugt ihr sie mit `bundle exec whenever` neu. Dazugekommen sind:

| Aufgabe | Wann | Wofür |
| --- | --- | --- |
| `foodsoft:remote_sync_suppliers` | täglich | [Lieferantinnen synchronisieren](/de/documentation/admin/shared-suppliers#täglich-synchronisieren) |
| `foodsoft:prune_bank_gateway_callbacks` | wöchentlich | alte Daten der Bankanbindung aufräumen |

## Konfiguration

- `shared_lists`: Der Eintrag hat keine Funktion mehr und kann entfernt werden. Das Programm `sharedlists` wird nicht mehr gebraucht.
- `shared_supplier_article_sync_limit`: Diese Einstellung gilt jetzt für [geteilte Lieferantinnen](/de/documentation/admin/shared-suppliers). Ohne Angabe können höchstens 200 Artikel auf einmal übernommen werden.
- `discourse_redirect_hosts`: Nur nötig, wenn sich Mitglieder mit der Foodsoft in mehreren Discourse-Foren anmelden. Tragt dort die Adressen der zusätzlichen Foren ein. Details stehen in der [README-Datei des Plugins](https://github.com/foodcoops/foodsoft/blob/master/plugins/discourse/README.md).

## Eigene Programme und Datenbankabfragen

- **Datenbank**: Die Tabelle `article_prices` heißt jetzt `article_versions`. Dort stehen auch Name, Einheit, Kategorie und andere Felder, die bisher in `articles` waren. Passt eigene Abfragen an.
- **API**: Version 1 gibt es weiterhin. Die neuen Einheiten gibt es nur in [Version 2](/de/documentation/development/first-steps#api).
- **Eigene Plugins**: Prüft sie mit Rails 7.2 und Bootstrap 3.
