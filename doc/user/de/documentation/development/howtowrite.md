---
title: Leitfaden für die Foodsoft-Dokumentation
description: Leitfaden zur Bearbeitung von Beiträgen dieser Foodsoft-Dokumentation
---

Dieser Leitfaden bezieht sich auf alle Teile der Dokumentation und soll helfen, einen einheitlichen Standard in Formulierungen und Layout zu erreichen.

# Mitarbeiten

Die Dokumentation liegt gemeinsam mit dem Quellcode der Foodsoft auf GitHub, im Ordner [doc/user](https://github.com/foodcoops/foodsoft/tree/master/doc/user). Jede Seite ist dort eine Textdatei im Format [Markdown](https://vitepress.dev/guide/markdown). Um etwas zu ändern, brauchst du ein kostenloses Konto bei [GitHub](https://github.com/signup).

> Du möchtest nur auf einen Fehler oder eine fehlende Beschreibung hinweisen? Dann erstelle auf GitHub ein [Issue](https://github.com/foodcoops/foodsoft/issues).
{.is-info}

## Seite im Webbrowser bearbeiten

1. Öffne auf GitHub den Ordner [doc/user/de](https://github.com/foodcoops/foodsoft/tree/master/doc/user/de) und darin die Datei der Seite. Der Pfad der Datei entspricht der Adresse der Seite: `/de/documentation/usage/order` findest du unter `de/documentation/usage/order.md`.
1. Klicke rechts oben auf den Stift (*Edit this file*). Beim ersten Mal bietet dir GitHub an, eine eigene Kopie der Foodsoft (*Fork*) anzulegen. Bestätige das.
1. Bearbeite den Text. Unter *Preview* siehst du eine Vorschau, in der allerdings die farbigen Kästen fehlen.
1. Klicke auf *Commit changes...*, beschreibe kurz, was du geändert hast, und schlage die Änderung vor (*Propose changes*).
1. Erstelle mit *Create pull request* einen Pull Request. Damit bittest du darum, dass deine Änderung übernommen wird. Sie wird geprüft und erscheint danach in der Dokumentation.

## Dokumentation am eigenen Computer bearbeiten

Für größere Änderungen ist es praktischer, die Dokumentation am eigenen Computer zu bearbeiten. Dort kannst du sie auch genau so ansehen, wie sie später aussieht. Die Anleitung dazu findest du (auf Englisch) in der [README-Datei der Dokumentation](https://github.com/foodcoops/foodsoft/blob/master/doc/user/README.md).

# Struktur

## Neue Seite anlegen

Wenn du neue Seiten anlegen und/oder Inhalte von einer auf die andere Seite verschieben möchtest, sprich das bitte vorher in einem [Issue](https://github.com/foodcoops/foodsoft/issues) ab.

Am Anfang jeder Datei stehen Titel und Beschreibung der Seite. Der Titel wird automatisch über dem Text angezeigt und muss dort nicht wiederholt werden:

```md
---
title: Bestellen
description: Überblick und Anleitungen zur Bestellung sowie Abholung
---
```

Damit die neue Seite im Menü aufscheint, muss sie in der Datei `doc/user/.vitepress/sidebar/de.json` eingetragen werden.

# Texte

> Ein einfacher Zeilenumbruch im Text ist auch auf der Seite ein Zeilenumbruch. Schreibe daher jeden Absatz in eine einzige Zeile. Eine Leerzeile beginnt einen neuen Absatz.
{.is-info}

## Verweise auf Menüeinträge, Buttons und Links in der Foodsoft

Kursive Darstellung von *Foodsoft-Menüpunkt > Untermenüpunkt*

Auch für Buttons und die Kombination Menü + Buttons/Links verwenden: *Foodsoft-Menüpunkt > Untermenüpunkt > Button-Bezeichnung*

Beispiele:
- *Administration > Benutzer/innen*
- *Administration > Benutzer/innen > Neue/n Benutzer/in anlegen*

## Verwendung der Kästen

Ein Kasten ist ein Zitat: Jede Zeile beginnt mit `>`. Die Zeile direkt darunter bestimmt die Farbe, ohne sie bleibt es ein einfaches Zitat:

```md
> Die Angabe einer Telefonnummer ist optional.
{.is-info}
```

Endet der Kasten mit einer Liste oder einem Codeblock, wird er nicht eingefärbt.

### Zitat

Für Beispiele oder persönliche Empfehlungen.

Beispiel:

> Wenn du z.B. zwei Einheiten bestellst und dann eine und noch eine wegnimmst, ist der Gesamtwert der Bestellung Null.

### Info

Kennzeichnung: `{.is-info}`

Beispiel:

> Die Angabe einer Telefonnummer ist optional.
{.is-info}

### Erfolg

Kennzeichnung: `{.is-success}`

Beispiele:

> Diese Funktion eignet sich besonders gut, um ...
{.is-success}

> Diese Funktion wurde ... zur Foodsoft hinzugefügt.
{.is-success}

### Warnung

Kennzeichnung: `{.is-warning}`

Beispiel:

> Das Löschen einer Lieferantin kann nicht rückgängig gemacht werden.
{.is-warning}

### Fehler

Kennzeichnung: `{.is-danger}`

- Bekannte Fehler oder Mängel der Foodsoft, idealerweise mit Link zum entsprechenden GitHub-Issue
- Hinweise auf fehlende oder zu überarbeitende Stellen der Dokumentation
- In *Erfolg* umwandeln, wenn erledigt

Beispiele:

> Diese Funktion gibt es in der Foodsoft noch nicht (siehe [GitHub-Issue](https://github.com/foodcoops/foodsoft/issues)).
{.is-danger}

> Hier fehlt noch eine Beschreibung und ein Screenshot.
{.is-danger}

## Links zu anderen Seiten der Dokumentation

Gib die Adresse ohne den Anfang und ohne `.md` an, bei Bedarf mit der Überschrift nach einem `#`:

```md
[Bestellung abrechnen](/de/documentation/admin/orders#bestellung-abrechnen)
```

Wenn du eine Überschrift änderst, ändert sich auch ihre Adresse. Passe dann bitte die Links an, die dorthin führen.

## Links zu externen Seiten

Möglich/erwünscht:
- GitHub, ...

Nicht erwünscht/zu vermeiden:
- Seiten, die nicht für alle zugänglich sind, z.B. ein Forum, für das eine Anmeldung nötig ist
- Seiten, die nur für Foodcoops in einem bestimmten Land gedacht sind
- Foodcoops
- Lieferantinnen

## Geschlechtsspezifische Begriffe

Aus Gründen der Lesbarkeit wird bei geschlechtsspezifischen Begriffen **nur die weibliche Form** verwendet. Beispiele: Benutzerin (Mehrzahl: Benutzerinnen), Lieferantin, Administratorin, ...

Ausgenommen dort, wo Begriffe in der Foodsoft anders hinterlegt sind (z.B. "Benutzer/innen", "Lieferanten") - hier werden im Sinne der Klarheit die Begriffe der Foodsoft übernommen. Längerfristig wäre es gut, auch für die Foodsoft eine einheitliche Vorgehensweise zu vereinbaren und umzusetzen, idealerweise in Abstimmung mit der Dokumentation.

# Bilder

## Ablageordner und Namensgebung

- Bitte Bilder ausschließlich im Ordner `doc/user/public/uploads-de/` anlegen
- Dateiname: `ordner-unterordner-seite-bild.png` oder `.jpg`, in Kleinbuchstaben und mit Bindestrichen

Beispiele:
- `admin-orders-bestellung-anlegen-endaktion.png`
- `usage-order-bestellen.png`

So fügst du ein Bild in eine Seite ein, bei Bedarf mit einer maximalen Breite:

```md
![Bestellung anlegen](/uploads-de/admin-orders-bestellung-anlegen-endaktion.png){width=400}
```

## Foodsoft-Screenshots

Die meisten Screenshots werden von einem Skript erstellt, das eine Foodsoft mit Beispieldaten füllt. So sehen alle Bilder gleich aus und können für andere Sprachen und neue Versionen wiederholt werden. Die Anleitung dazu findest du (auf Englisch) in der [README-Datei des Skripts](https://github.com/foodcoops/foodsoft/blob/master/doc/user/scripts/screenshots/README.md).

Wenn du einen Screenshot selbst machst, beachte bitte:

- Foodsoft-Instanz: https://demo.foodcoops.net/
- Breite des Browserfensters: 1000 Pixel (innen)
- Namen von realen Benutzerinnen, Lieferantinnen: unlesbar machen (ausgrauen); bevorzugt: Fantasienamen in der Demoinstanz verwenden
- bevorzugtes Bildformat: PNG (.png)
