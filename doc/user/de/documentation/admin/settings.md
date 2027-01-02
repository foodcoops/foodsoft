---
title: Einstellungen
description: >-
  Erklärung zu globalen/administrativen Einstellungen der Foodsoft (Menü:
  "Administration")
---

# Benutzerinnen, Bestell-, Arbeits- und Nachrichtengruppen

Siehe [Benutzerinnenverwaltung](/de/documentation/admin/users).

# E-Mail-Probleme

Wenn E-Mails an Mitglieder oder Lieferantinnen nicht zugestellt werden können, legt die Foodsoft hier einen Eintrag an.

# Finanzen

## Kontotransaktionsklassen und -typen

> Hier fehlt noch ein Text.
{.is-danger}

Siehe auch [Konten](/de/documentation/admin/finances/accounts).

## Bankkonten und Gateways

> Hier fehlt noch ein Text.
{.is-danger}

Siehe auch [Bankkonto](/de/documentation/admin/finances/bank-accounts).

# Links

Links im Foodsoft-Menü "Links" verwalten.

![links-menue.png](/uploads-de/admin-settings-links-menue.png)

## Beispiel

![admin_settings_links-example.png](/uploads-de/admin-settings-links-example.png)

# Einstellungen

> Hier fehlt noch eine detaillierte Beschreibung der einzelnen Einstellungen.
{.is-danger}

## Foodcoop

- Name
- Straße
- Postleitzahl
- Stadt
- Land
- E-Mail
- Telefon
- Webseite

## Finanzen

- Foodcoop Marge
- Mehrwertsteuer

- Minimaler Kontostand: minimal erforderliches verfügbares Guthaben(?), um bestellen zu können; leer = Null
- Mitglieder manuell abrechnen
- IBAN verwenden
- Finanzlinks & Foodcoop-Transaktionen verwenden: siehe [Konten](/de/documentation/admin/finances/accounts)
- Selbstbedienung verwenden: Mitglieder können beim Abholen selbst eintragen, was sie mitgenommen haben, und Buchungen für ihre eigene Bestellgruppe erstellen, siehe [Selbstbedienung](/de/documentation/usage/order#selbstbedienung)
- Bestellschema
- Kistenauffüllen
- Bestellschluss
- Kistenauffüllphase

## Aufgaben

- Wiederkehrende Aufgaben
- Apfelpunkte verwenden

## Nachrichten

- E-Mails versenden
- Absenderadresse
- Antwortadresse
- Nachrichten
- Mailingliste
- Mailingliste anmelden

## Layout

- Fußzeile Webseite - hier können auch [JavaScripts eingefügt werden, die Seiteninhalte anpassen](/de/documentation/admin/setting-javascripts).
- Angepasstes CSS
- PDF-Dokumente
  - Schriftgröße
  - Seitenformat
  - Seitenwechsel
  - Jede Bestellgruppe auf eine eigene Seite bringen
  - Jeden Artikel auf eine eigene Seite bringen

## Sprache

- Standardsprache
- Browsersprache ignorieren
- Zeitzone
- Währung
  - Leerzeichen hinzufügen

## Sicherheit

- Zugriff auf: Jedes Mitglied der Foodcoop hat automatisch Zugriff auf folgende Bereiche, siehe [Berechtigungen](/de/documentation/admin/users#berechtigungen)
- API-Schlüssel

## Sonstiges

- Umfragen aktivieren
- Wiki verwenden
- Benutzernamen verwenden
- Profildaten standardmäßig für andere sichtbar: Wenn eine neue Benutzerin angelegt wird, sind Telefonnummer und E-Mail-Adresse für andere Mitglieder sichtbar, solange sie das nicht in ihrem [Profil](/de/documentation/usage/profile-ordergroup#privatsphäre) ändert.
- Bestelltoleranz maximal ausnutzen, um möglichst große Mengen zu bestellen
- Verteilungs-Strategie: Was soll passieren, wenn weniger geliefert als bestellt wurde?
  - *Zuerst an die verteilen, die zuerst bestellt haben*: Die Foodsoft teilt die Artikel in der Reihenfolge zu, in der bestellt wurde. Wer zuletzt bestellt hat, bekommt weniger oder nichts.
  - *Keine automatische Verteilung*: Bei allen bleibt die bestellte Menge eingetragen. Ihr macht euch selbst aus, wer weniger bekommt, und tragt das danach ein, z.B. über die [Selbstbedienung](/de/documentation/usage/order#selbstbedienung).
- Einladungen deaktivieren
- Mitgliederliste deaktivieren: *Foodcoop > Mitglieder* wird ausgeblendet
- URL Dokumentation
- Code für Websiteanalysetool
- Dokumente verwenden
  - Erlaubte Endungen
  - Drucker verwenden

## Liste

Alle Einstellungen gemeinsam in einer Liste dargestellt.

## Apps

# Login- und Startseite

## Adaptierung der Foodsoft-Loginseite

Die Login-Seite der Foodsoft kann individuell an deine Foodcoop angepasst werden, indem du eine Wiki-Seite mit dem Titel **Public\_frontpage** erstellst. Der Inhalt dieser Wiki-Seite könnte z.B. sein:

```
=== Foodcoop XY ===

Bitte melde dich mit deinen Zugangsdaten an, um Zugang 
zu unserer Foodsoft zu erhalten. 

Der Zugang ist nur für Mitglieder der Foodcoop XY möglich. 

Wenn du noch kein Mitglied bist, kannst du über 
...(Weblink)... Probemitglied werden und damit einen Zugang bekommen.
```

## Adaptierung der Übersichtsseite (Startseite)

Erstelle eine Wiki-Seite mit dem Titel **Dashboard**, die als erster Block auf der Übersichtsseite angezeigt wird.

Damit diese Wiki-Seite leichter aufgefunden und bearbeitet werden kann, kannst du am Ende der Seite z.B. folgenden Text einfügen (bitte Link entsprechend deiner Foodcoop anpassen):

```
<p style="font-size:8px">
''Text veränderbar über die Wiki-Seite 
[https://foodsoft.example.org/...(foodcoop name).../wiki/Dashboard Dashboard]''
</p>
```
