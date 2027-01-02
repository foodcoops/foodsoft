---
title: 'How to do: Toleranzen'
description: Verwaltung der Toleranzen bei Mindestbestellmengen
---

Manche Lieferantinnen liefern keine einzelnen Packungen, sondern nur ganze Gebinde, die wir aber unter uns aufteilen können. Ähnlich ist es bei Waren, die lose in einer Großpackung bestellt werden, aus der sich dann jede Bestellgruppe ihre bestellte Menge herausschöpft. Durch die Bestellungen der Bestellgruppen wird die Gebindegröße wahrscheinlich nicht genau erreicht. Beispiel: 28 Packungen wurden bestellt, es gibt 10 Packungen je Gebinde – daher werden nur 2 Gebinde, also 20 Packungen bestellt und viele Bestellgruppen gehen leer aus. Wenn sich aber jemand bereit erklärt hätte, in so einem Fall 2 Packungen zusätzlich zu nehmen, könnten 30 (also 3 Gebinde) bestellt werden. Das kann man mit der Toleranz angeben: Wie viele Einheiten würde man zusätzlich maximal nehmen, damit die Anzahl aufgeht?

**Achtung:** Es wird nicht angezeigt, wie viel einem die Toleranzmenge kosten würde - ihr werdet nicht daran gehindert, so euer Konto zu überziehen. Passt auf, dass ihr spätestens bei der Abrechnung genug Guthaben auf eurem Konto habt!

Die Toleranz kannst du nur bei Artikeln angeben, bei denen sich mehrere Bestellgruppen ein Gebinde teilen. Bei allen anderen Artikeln fehlt das Feld.

Geht die Anzahl im Moment nicht auf, ist die Zeile rötlich eingefärbt und unter "Fehlend" wird angezeigt, wie viele Einheiten aktuell noch bis zum nächsten vollen Gebinde fehlen. Bei der Menge und Toleranz stehen jeweils zwei Zahlen (hier "0 + 0"): Die erste Zahl gibt die Anzahl Stück an, die man aktuell auch erhalten würde (für sich selbst). Die zweite könnte man zusätzlich bekommen, wenn sich die Bestellung verändert. Ich empfehle euch, einfach immer beide Zahlen zusammenzuzählen und nicht nach dem aktuellen Stand zu gehen, denn es kann sich ja immer noch was verändern. Damit es aber nicht vollkommen verwirrend ist, im Folgenden ein Beispiel für eine Bestellung mit drei Bestellgruppen. Bestellt werden Eier: Die Lieferantin liefert sie in Packungen mit 10 Stück, die Mitglieder können sie einzeln bestellen.

![](/uploads-de/tutorials-toleranz-01.png)

Hier hat noch niemand bestellt. Nun bestellt die erste Bestellgruppe 1 Stück:

![](/uploads-de/tutorials-toleranz-02.png)

Nun springt die Zahl bei "Fehlend" auf 9, da noch 9 Stück bestellt werden müssten, damit es aufgeht. Deshalb ist das bestellte 1 Stück in der zweiten Zahl angegeben ("0 + 1") - momentan würde man es nicht erhalten.

![](/uploads-de/tutorials-toleranz-03.png)

Die erste Bestellgruppe erhöht ihre Toleranz um 1 Stück, d.h. sie möchte mindestens 1 Ei erhalten, würde aber auch 2 abnehmen. Dadurch verringert sich die fehlende Menge auf 8.

![](/uploads-de/tutorials-toleranz-04.png)

Die Bestellübersicht zeigt bei "Bestellt" nun „Menge + Toleranz“ an. Da es nicht für ein Gebinde ausreicht, würde sie nichts erhalten.

![](/uploads-de/tutorials-toleranz-05.png)

Nun ist die zweite Bestellgruppe an der Reihe. Die Zeile ist gleich rot eingefärbt, obwohl die Bestellgruppe selbst noch gar nichts bestellt hat.

![](/uploads-de/tutorials-toleranz-06.png)

Die zweite Bestellgruppe möchte 2 Eier, könnte aber im Notfall auch bis zu 5 nehmen, daher gibt sie bei Menge 2 und bei Toleranz 3 an.

![](/uploads-de/tutorials-toleranz-07.png)

Nun ist die dritte Bestellgruppe an der Reihe. Sobald sie bei der Menge 2 einträgt, wird die Zeile nicht mehr rot, sondern gelb eingefärbt, da nur noch 1 Stück fehlt, damit es aufgeht.

![](/uploads-de/tutorials-toleranz-08.png)

Die dritte Bestellgruppe gibt noch eine Toleranz von 1 an: Damit geht es auf, die Zeile wird grün eingefärbt und die Zahlen springen auf die linke Seite vom + (also Menge "2 + 0" statt vorher "0 + 2"), weil diese Menge nun erhalten werden würde.

![](/uploads-de/tutorials-toleranz-09.png)

Erhöht die dritte Bestellgruppe ihre Toleranz noch mal um 1 Stück, wird das jedoch auf die rechte Seite vom + geschrieben, da das nach aktuellem Stand nicht erhalten werden würde.

![](/uploads-de/tutorials-toleranz-10.png)

Erhöht die dritte Bestellgruppe hingegen wiederum ihre Menge um 1 Stück, ist die Toleranz im Moment nicht mehr relevant und wird komplett auf die rechte Seite vom + geschrieben.

![](/uploads-de/tutorials-toleranz-11.png)

Bestellergebnis für die dritte Bestellgruppe: Bei "Bestellt" wird Menge + Toleranz angegeben. Da jedoch aktuell nur die Menge erhalten werden würde, steht bei "Zu erhalten" 3.

![](/uploads-de/tutorials-toleranz-12.png)

Nun ein Blick in die Bestellübersicht, die nur für Admins einsehbar ist: Die Foodsoft ordnet automatisch zu, wie das Gebinde aufgeht. Da "Anton und Co" und "Familie A." zuerst bestellt haben, wird deren Toleranz dafür genutzt. Die Toleranz von "Franz B." (dritte Bestellgruppe) ist dann nicht mehr nötig, daher steht bei "Bekommen" nur die Menge.

![](/uploads-de/tutorials-toleranz-13.png)

Die erste Bestellgruppe erhöht ihre Menge nun um 3 Stück.

![](/uploads-de/tutorials-toleranz-14.png)

Dadurch verringert sich die Menge, die die anderen Bestellgruppen erhalten würden. Da die erste Bestellgruppe zuerst bestellt hatte, wird ihre Toleranz weiterhin als erstes berücksichtigt und die Toleranz der anderen Bestellgruppen ist aktuell nicht relevant.

![](/uploads-de/tutorials-toleranz-15.png)

Die erste Bestellgruppe erhöht ihre Menge nochmals um 1, wodurch auch ihre eigene Toleranz irrelevant wird.

![](/uploads-de/tutorials-toleranz-16.png)

Nun gehen die Bestellmengen auch ohne Toleranz genau auf, daher wird überall die Toleranz ignoriert.

![](/uploads-de/tutorials-toleranz-17.png)

Die erste Bestellgruppe erhöht ihre Menge ein weiteres Mal um 1 Stück. Das ist nun nicht mehr im Gebinde erhalten, daher könnte es im Moment nicht geliefert werden und wird auf die rechte Seite vom + geschrieben. Bei "Fehlend" wird nun "3" angezeigt, da drei Stück fehlen, bis sich ein zweites Gebinde ausgeht (dank Toleranz).

![](/uploads-de/tutorials-toleranz-18.png)

Die Bestellübersicht teilt der ersten Bestellgruppe ihr 6. Stück nicht zu, da sie es zuletzt bestellt hat.

![](/uploads-de/tutorials-toleranz-19.png)

Nun schaut wieder die zweite Bestellgruppe hinein und erhöht ihre Menge auf 4. Damit fehlt nur noch 1 Stück, damit zwei Gebinde bestellt werden können, somit wird die Zeile gelb eingefärbt.

![](/uploads-de/tutorials-toleranz-20.png)

Die zweite Bestellgruppe erhöht auch noch ihre Toleranz um 1 Stück, wodurch es nun aufgeht und alle Zahlen auf die linke Seite springen.

![](/uploads-de/tutorials-toleranz-21.png)

Denn bei allen Bestellgruppen wird nun wieder die Toleranz hinzugenommen, um insgesamt auf 20 Stück (2 Gebinde à 10 Stück) zu kommen.
