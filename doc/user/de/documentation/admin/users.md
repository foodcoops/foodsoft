---
title: Benutzerinnen-Verwaltung
description: >-
  Verwaltung aller Mitglieder, deren Foodsoft-Konten und Bestellgruppen (Menü
  "Administration" > "Benutzerinnen", "Bestellgruppen", "Arbeitsgruppen",
  "Nachrichtengruppen")
---

# Übersicht

Menü *Administration > Übersicht*

## Neueste Benutzerinnen

> Hier fehlt noch ein Text.
{.is-danger}

## Neueste Gruppen

> Hier fehlt noch ein Text.
{.is-danger}

# Benutzerinnen

Menü *Administration > Benutzerinnen*

## Liste anzeigen: Benutzerinnen verwalten

> Hier fehlen noch Beschreibungen.
{.is-danger}

### Name

### E-Mail
Die Benutzerin meldet sich mit ihrer E-Mail-Adresse und ihrem Passwort in der Foodsoft an, solange die [Einstellung](/de/documentation/admin/settings) *Benutzernamen verwenden* inaktiv ist. Weiters wird die E-Mail-Adresse für das Versenden von Foodsoft-Nachrichten per E-Mail verwendet (siehe [Profileinstellungen: Benachrichtigungen](/de/documentation/usage/profile-ordergroup), [Nachrichten](/de/documentation/usage/communication)).

### Zugriff auf

### Letzte Aktivität

### Aktionen

  - Bearbeiten
  - Löschen

### Suchfeld

Zeige nur Benutzerinnen, deren Name den eingegebenen Text enthält.

> Ermöglicht keine Suche nach E-Mail-Adressen oder Bestellgruppen.
{.is-warning}

### Gelöschte Benutzerinnen anzeigen

> Hier fehlt noch eine Beschreibung.
{.is-danger}

## Neue Benutzerin anlegen

Link *Hier kannst du Benutzerinnen **neu anlegen***, oder blaue Schaltfläche *Neue Benutzerin anlegen*.

> Hier fehlt noch eine Beschreibung.
{.is-danger}

## Details anzeigen

Auf Name der Benutzerin klicken.

### Person (grauer Kasten)
- Mitglied seit
- Name
- E-Mail
- Telefon
- Anhänge: Dateien, die bei der Benutzerin gespeichert sind, z.B. eine unterschriebene Beitrittserklärung
- Letzter Login
- Letzte Aktivität
- **Zugriff auf**: Berechtigungen, die das Mitglied aufgrund seiner Arbeitsgruppen-Mitgliedschaft hat (siehe Abschnitt Berechtigungen).

### Einstellungen (grauer Kasten)

- Sprache
- Telefon ist für Mitglieder sichtbar.
- E-Mail ist für Mitglieder sichtbar.

### Gruppenabos

- Name und Link zur Bestellgruppe
- Name und Links sonstiger Arbeitsgruppen (falls Mitglied)

### Mögliche Aktionen
  - **Bearbeiten** (siehe unten)
  - **Löschen** (siehe unten)
  - **[Nachricht senden](/de/documentation/usage/communication)**
  - **Als andere Benutzerin anmelden**: Als diese Benutzerin anmelden. So kannst du dich als Administratorin in die Rolle der Benutzerin versetzen, als ob du dich mit ihrem Benutzernamen und Passwort in der Foodsoft angemeldet hättest. Zum Beenden aus der Foodsoft abmelden und als Admin neu anmelden.

## Benutzerin bearbeiten

Spalte Aktionen *Bearbeiten* klicken, oder *Details anzeigen (auf Name klicken) > bearbeiten*.

Hier kannst du auch **Anhänge** hochladen und wieder löschen. Möglich sind Bilder (JPEG, PNG) und PDF-Dateien.

> Hier fehlt noch eine Beschreibung.
{.is-danger}

## Passwort vergessen

Es ist auch für Foodsoft-Administratorinnen nicht möglich, die Passwörter von Benutzerinnen nachzusehen, wenn diese sie vergessen haben (außer die Administratorin hat das Passwort selbst vergeben und kann sich noch erinnern), da die Passwörter in der Foodsoft nur verschlüsselt abgelegt sind. Administratorinnen können in so einem Fall nur das **Passwort neu setzen**.

## Benutzerin löschen

> Hier fehlt noch eine Beschreibung.
{.is-danger}

## CSV-Export
Liste aller Benutzerinnen im [CSV-Tabellenformat](/de/documentation/admin/lists) exportieren.

# Bestellgruppen

## Bestellgruppe erstellen und bearbeiten

> Hier fehlt noch ein Text.
{.is-danger}

**Mitgliedsbeitrag**: negative Zahl eingeben. Siehe eigener Abschnitt „Mitgliedsbeiträge“.

**Pausieren von/bis**: hat nur Notiz-Charakter, d.h. es kann jeweils ein Datum eingegeben werden, es verändert sich dadurch aber nichts für das Mitglied (z.B. kann das Mitglied auch in der Pause Guthaben aufladen und bestellen, und es wird ihm ein Mitgliedsbeitrag verrechnet, wenn dieser nicht während der Pause händisch auf 0 gesetzt wird).

### Mitglieder aus Bestellgruppe entfernen
1. Benutzername(n) notieren
2. Benutzerinnen aus Bestellgruppe entfernen
3. Notierte Benutzerinnen löschen

## Bestellgruppe: Details anzeigen

Über
- Administration > Bestellgruppen > Name der Bestellgruppe
- Administration > Benutzerinnen > Benutzerin > Gruppenabos

Es werden nur die folgenden Infos angezeigt:
- Beschreibung:
- Kontakt:
- Adresse:
- Mitglieder: ohne Verlinkung zu den einzelnen Mitgliedern. Diese müssen über *Administration > Benutzerinnen* aufgerufen werden.

Die Felder *Mitgliedsbeitrag* und *(Letzte) Pause* werden nur unter *Bearbeiten* angezeigt.

Mögliche Aktionen:
- Bearbeiten (siehe oben)
- Löschen (siehe unten)
- [Nachricht senden](/de/documentation/usage/communication)

## Bestellgruppe löschen

> Besser nicht löschen, wenn du dir nicht sicher bist - es gibt keine Undo-Funktion!
{.is-danger}

> Hier fehlt noch ein Text.
{.is-danger}

Kontoauszug und Kontostand einer gelöschten Bestellgruppe anzeigen: siehe [*Finanzen > Kontostand abfragen*](/de/documentation/admin/finances/accounts).

# Berechtigungen

## Berechtigungen setzen

Berechtigungen können entweder über *Administration \> Arbeitsgruppen* oder pauschal für alle Mitglieder über *Administration \> Einstellungen \> Sicherheit \> Zugriff auf* gesetzt werden. Es ist nicht möglich, Berechtigungen nur für einzelne Mitglieder zu setzen, sondern es ist immer erforderlich, eine Arbeitsgruppe anzulegen, dieser Berechtigungen zu geben und ihr anschließend Mitglieder zuzuweisen. Eine Arbeitsgruppe kann kein, ein oder beliebig viele Mitglieder enthalten. Mitglieder können in beliebig vielen Arbeitsgruppen Mitglied sein. Beispiele siehe ...

## Berechtigungen anzeigen

- *Administration \> Arbeitsgruppen \> Arbeitsgruppe* auswählen, um Mitglieder anzuzeigen
- *Administration \> Benutzerinnen*: für jede Benutzerin werden die Berechtigungen durch entsprechende Symbole angezeigt. Für die Bedeutung der Symbole mit der Maus über das Symbol fahren, es wird der entsprechende Text eingeblendet.

## Arten von Berechtigungen

### Lieferantinnen

Menü *Artikel* wird angezeigt, kann Lieferantinnen, Lager und Lagerartikel einsehen und bearbeiten, jedoch nicht die Artikel der Lieferantinnen einsehen: Link auf Artikel bei Lieferantinnen scheint zwar auf, aber beim Anklicken kommt der Hinweis, dass die Berechtigung fehlt.

### Artikeldatenbank (Artikel)

Wird als Berechtigung „Artikel“ angezeigt, beim Einstellen heißt die Berechtigung „Artikeldatenbank“. Menü *Artikel* wird angezeigt, alle Unterpunkte können eingesehen und bearbeitet werden, auch *Lieferantinnen* (schließt Berechtigung Lieferantinnen mit ein).

...

### Bestellverwaltung (Bestellung)

Wird als Berechtigung „Bestellung“ angezeigt, beim Einstellen heißt die Berechtigung „Bestellverwaltung“.

Kann Bestellungen anlegen, bearbeiten und in Empfang nehmen.

Achtung, für das Anlegen einer Bestellung aus dem Lager ist zumindest die Berechtigung „Lieferantinnen“ erforderlich, oder „Artikel(datenbank)“.

### Abholtage

Mitglieder mit der Berechtigung „Abholtage“ sehen den Menüpunkt *Bestellungen > Abholtage*. Dort können sie bei der jeweiligen Bestellung auf *Download* drücken und z.B. *Gruppen PDF* wählen.

Freischalten der Funktion Abholtage:
- Es gibt unter *Administration > Arbeitsgruppen* die Möglichkeit, einer oder mehreren Arbeitsgruppen die Berechtigung „Abholtage“ zu erteilen.
- Alternativ kann die Berechtigung über *Administration > Einstellungen > Sicherheit > Jedes Mitglied der Foodcoop hat automatisch Zugriff auf folgende Bereiche* auch pauschal für alle Mitglieder gesetzt werden.

### Finanzen

Zeigt das gesamte Menü *Finanzen* an, schließt das Untermenü *Rechnungen* mit ein.

Berechtigt zu:
- Foodsoft-Transaktionen erstellen
- Importiertes Bankkonto anzeigen
- Bestellungen abrechnen

### Rechnungen

Zeigt den Menüpunkt *Finanzen > Rechnungen* an. Ohne die zusätzliche Berechtigung „Finanzen“ wird sonst kein Menüpunkt des Finanzen-Menüs angezeigt.

Rechnungen zu Bestellungen können angelegt werden, aber Bestellungen können nicht angepasst oder abgerechnet werden.

### Administration

Zeigt das Menü „Administration“ an.

Berechtigt zu:
- Mitgliederverwaltung
  - Mitglieder anlegen und löschen
  - Telefonnummern und E-Mail-Adressen der Mitglieder unter *Foodcoop \> Mitglieder* anzeigen, auch wenn diese in ihrem Profil unter Privatsphäre „sichtbar“ nicht angewählt haben
  - Bestellgruppen anlegen und löschen
  - Arbeitsgruppen anlegen und bearbeiten
  - Nachrichtengruppen anlegen und bearbeiten

- Einstellungen in der Foodsoft vornehmen
  - Finanzen: Transaktionsklassen und -typen erstellen und bearbeiten
  - Links
  - Einstellungen

> Diese Berechtigung sollte aufgeteilt werden in „Mitgliederverwaltung“ und „Einstellungen“, siehe auch: [https://github.com/foodcoops/foodsoft/issues/825](https://github.com/foodcoops/foodsoft/issues/825)
{.is-danger}

## Beispiele für typische Aufgaben und Berechtigungen
- Regelmäßig wiederkehrende **Bestellungen anlegen**:
  - Bestellungen
  - Für Bestellungen aus dem Lager: Lieferantinnen oder Artikeldatenbank
- **Betreuung von Lieferantinnen** durch FC-Mitglieder: Lieferantin und Artikel anlegen/aktualisieren, Bestellungen anlegen und annehmen (anpassen an tatsächlich gelieferte Mengen), Rechnungen der Lieferantin in die Foodsoft eingeben
  - Lieferantinnen, Artikel, Bestellung, Abholtage, Rechnungen
- **Produzentinnen**, die selber Zugriff auf die Foodsoft haben sollen, um dort ihre Artikel zu aktualisieren und Bestellungen anzulegen:
  - Lieferantinnen, Artikel, Bestellung
- **Bestellungen abrechnen**: Bestellungen anpassen an tatsächlich gelieferte Mengen, Ausgleichstransaktionen bei abweichenden Gewichten/Preisen
  - Finanzen
- **Mitgliederbetreuung**
  - Administration: Mitglieder und Bestellgruppen anlegen und verwalten
  - Finanzen: Guthaben manuell aufladen bei Neumitgliedern, Guthaben entleeren bei Austritten, Mitgliedsbeiträge abbuchen
- **Finanzteam** mit Zugriff auf das Foodcoop-Bankkonto
  - Finanzen: Bankkontodaten importieren, Rechnungen bezahlen, manuelle Transaktionen für das Guthaben von Bestellgruppen

# Arbeitsgruppen

- Mitglieder können nur durch Administratorinnen zu Arbeitsgruppen hinzugefügt werden
- Mitglieder können selbstständig Arbeitsgruppen verlassen ([Profil](/de/documentation/usage/profile-ordergroup))
- Benutzerrechte (Berechtigungen) können nur für Arbeitsgruppen vergeben werden
- Verfassen von [Nachrichten](/de/documentation/usage/communication) an die Mitglieder möglich

> Hier fehlt noch ein Text.
{.is-danger}

# Nachrichtengruppen

- Mitglieder können selbstständig Nachrichtengruppen beitreten und sie verlassen unter [*Foodcoop > Nachrichten > Nachrichtengruppen beitreten*](/de/documentation/usage/communication)
- Verfassen von [Nachrichten](/de/documentation/usage/communication) an die Mitglieder möglich

> Hier fehlt noch ein Text.
{.is-danger}
