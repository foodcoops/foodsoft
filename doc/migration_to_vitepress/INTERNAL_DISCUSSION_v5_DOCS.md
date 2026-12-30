# Internal Post by twothreenine
  
Ich sammle hier mal Punkte, die mir aufgefallen sind & in der Doku untergebracht werden sollten:

### Artikel verwalten

* Pfand bezieht sich auf die "Bestellbar von Lieferantin in"-Einheit, nicht auf die Preiseinheit! "Endpreis"-Vorschau ist derzeit falsch, [sollte noch gefixt werden](https://github.com/foodcoops/foodsoft/issues/1413).
* Skalare "Bestellbar von Lieferantin in" Einheiten (z. B. kg, l) erlauben variable Bestellmengen, auch mit Nachkommastellen, so wie die "Für Mitglieder bestellbar in" Einheit es zulässt. Bei Stückeinheiten bei "Bestellbar von Lieferantin in" (z. B. Packung) muss die FC insgesamt eine Ganzzahl erreichen.
  * dabei fällt mir auf, dass z. B. Portion offenbar als skalare Einheit behandelt wird, das ist ein Bug @Florian_Lentsch

### Artikel hochladen

* Es muss entweder "von Lieferantin bestellbar in (Einheit)" *oder* "Benutzerdefinierte Einheit" ausgefüllt werden (nicht genau getestet)
* "abgerechnet nach (Einheit)" & "für Mitglieder bestellbar in (Einheit)" sind optional. Wenn leer, wird "von Lieferantin bestellbar in (Einheit)" bzw. "Benutzerdefinierte Einheit" übernommen. Aber: "für Mitglieder bestellbar in (Menge)" ist Pflichtfeld.
* "Preiseinheit" muss ausgefüllt werden, außer wenn eine "Benutzerdefinierte Einheit" verwendet wird; dann Preiseinheit leer lassen, wenn die benutzerdefinierte dafür übernommen werden soll.
* "von Lieferantin bestellbar in (Einheit)", "abgerechnet nach (Einheit)", "für Mitglieder bestellbar in (Einheit)", "Inhalt" und "pro (Preiseinheit)" akzeptieren nur Einheiten*namen*, und zwar müssen die in der Sprache der angemeldeten Benutzerin sein.
  * Bei deutscher Spracheinstellung wird also beispielsweise "Kilogramm" akzeptiert, aber nicht "kg", "KGM" oder "kilogram"
  * Wenn man einer anderen Benutzerin eine CSV schickt, muss darauf geachtet werden, dass die Profile die gleiche Sprache eingestellt haben.
  * Wenn man Artikeleinheiten verwenden will, für die es keine Übersetzung gibt, müssen die auf Englisch angegeben werden. Siehe Artikel -> Artikeleinheiten -> Spalte "Name".
* Wenn im Feld Inhalt eine Einheit, deren Name Kommata enthält, angegeben wird, müssen die Kommata *in der Einheit* mit einem `\` davor versehen werden.
  Beispiel: `6.0 Pappschale\, einlagig\, ohne Deckel, 0.5 Kilogramm`
* Auch beim Import ist u.a. zu beachten, dass sich Pfand auf die "Bestellbar von Lieferantin in" bzw. "Benutzerdefinierte Einheit" bezieht.
* Das Verhalten der "verf."-Spalte ist jetzt anders:
  * Neue Artikel werden nur mehr dann als verfügbar angelegt, wenn bei "verf." `Ja` bzw. `Yes` (auch hier kommt es auf die Spracheinstellung an!) eingetragen ist. Wenn "verf." leer ist oder was anderes drinsteht, werden sie als nicht verfügbar angelegt (Verfügbarkeits-Häkchen kann im nächsten Schritt noch gesetzt werden).
  * Bei bestehenden Artikeln bleibt die Verfügbarkeit unverändert, egal was in der verf.-Spalte angegeben wird – die Verfügbarkeit kann nicht per Import aktiviert oder deaktiviert werden.
* Artikel ohne Bestellnummer können nun exportiert und wieder importiert werden (nur in derselben Foodsoft-Instanz und bei derselben Lieferantin). Beim Export ist dafür die Spalte S ausgefüllt. Bei neuen Artikeln muss jedoch eine Bestellnummer angegeben werden.

### Shared suppliers

* Lieferantin anzeigen -> "Share link" zum Teilen
* Lieferantin bearbeiten -> "Synchronisierungsquelle" & -methode zum Empfangen

Dieses Feature habe ich noch gar nicht getestet, daher sollte es noch gründlich getestet und dokumentiert werden.

### Bestellverwaltung

* Bestellung anzeigen: Spalte "Members" = von Mitgliedern bestellte Einheiten, in der Einheit links neben dem Preis (= "für Mitglieder bestellbar in"-Einheit)

### Alte Einheiten migrieren

* Einheiten wie "500g" sollten nicht einfach auf "`kg` ... für Mitglieder bestellbar in `0.5` `kg`" geändert werden, da sich dabei der Preis nicht mit anpasst. Siehe [Issue](https://github.com/foodcoops/foodsoft/issues/1338). Stattdessen erst mal zu Stück konvertieren oder gar nicht konvertieren, und dann einzeln bzw. per CSV anpassen.
  
# My answer to the post  
  
[quote="Leo_Ostler, post:29, topic:10711"]
* dabei fällt mir auf, dass z. B. Portion offenbar als skalare Einheit behandelt wird, das ist ein Bug @Florian_Lentsch
[/quote]

Ja, dafür ist schon ein Fix in Review:
https://github.com/foodcoops/foodsoft/pull/1416

[quote="Leo_Ostler, post:32, topic:10711"]
Ja, genau. Der Foodsoft-Quellcode spricht auch von skalar.
[/quote]

Ja, das war natürlich ein Fehler - ich weiß nicht mehr wo ich das herhatte.

Es kommt aber nur in zwei Konstanten-Bezeichnungen und einem Dateinamen-Präfix vor und es hat für mich jetzt keine hohe Prio das zu bereinigen, auch wenn es natürlich irgendwann passieren sollte.

[quote="Leo_Ostler, post:35, topic:10711, full:true"]
Hmm, aber ein Stück oder eine Packung kann ja durchaus teilbar sein, intern. Man kann z. B. definieren: Bestellbar von Lieferantin in *Stück*, für Mitglieder bestellbar in *0,5 x Stück*.

Vielleicht kann man die Unterscheidung eher an *physikalischen* Einheiten und Verpackungs-/Stückeinheiten festmachen?
[/quote]

Ich denke, die für uns wichtige Entscheidung ist, ob die Einheit auf dem SI-System basiert oder nicht (also SI-kompatible/standardisierte vs. Stück-/Zähl-/diskrete Einheiten wären Vorschläge für deutsche Begriffe).
Danach entscheidet die Foodsoft 5.0 z.B. bei "Bestellbar von Lieferantin in" auch, ob bei der Bestellung bei der Lieferantin nur ganze Zahlen erlaubt sind oder auch Kommazahlen (und - als Folge davon - ob im Gruppenbestellungs-Formular Toleranz erlaubt wird etc.).