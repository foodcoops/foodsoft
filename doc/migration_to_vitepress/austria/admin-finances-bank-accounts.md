# /de/documentation/admin/finances/bank-accounts

Original passages from `doc/user/de/documentation/admin/finances/bank-accounts.md`, before they were moved or replaced.

## Was ermöglicht die Bankanbindung?

This was replaced.

````md
> https://github.com/foodcoopsat/bankproxy
````

## Unterstützte Banken (Österreich)

This was replaced.

````md
## Unterstützte Banken (Österreich)
````

## Unterstützte Banken (Österreich)

This was replaced.

````md
Für folgende Banken unterstützt die Foodsoft eine Bankanbindung:

### Vollautomatisch

- Erste Bank: Buchungsimport und Rechnungen bezahlen

> Synchronisation zweimal täglich um ca. 08:00 und 20:00 Uhr (Sommerzeit) bzw. 07:00 und 19:00 Uhr (Winterzeit)
{.is-info}

> Bankverbindung muss alle 90 Tage neu hergestellt werden (*Finanzen > Bankkonten > Importieren*, per pushTAN bestätigen)
{.is-warning}

> [Anleitung zur erstmaligen Einrichtung der ErsteConnect-Bankanbindung](https://forum.foodcoops.at/t/foodsoft-ersteconnect-bankanbindung-einrichten/5965)
{.is-info}

### Halbautomatisch

- Raiffeisen, Umweltcenter Gunskirchen: Buchungsimport und Rechnungen bezahlen
- Holvi
- Oberbank
- Sparda
- Bawag, Easybank

> Auslösen durch Mitglied mit Finanzzugriff via *Finanzen > Bankkonten > Importieren*. Zweifaktorauthentifizierung erforderlich.
{.is-info}

> Falls die Bank deiner Foodcoop hier nicht vorkommt, schreibe bitte im IG-Forum einen Beitrag. Bitte diese Liste ergänzen, falls eine neue Bank hinzugefügt wurde.
{.is-warning}

### Nicht unterstützte Banken

Banken, die von FCs verwendet werden, für die es noch keine Anbindung gibt:
- *Bank Austria (prESSBAUM)*
````

## Implementierung über Bankproxy

This was replaced.

````md
https://github.com/foodcoopsat/bankproxy/tree/main/src/tasks
````

## Wie kann eine Bankanbindung für eine neue Bank erstellt werden?

This was replaced.

````md
Der Bankproxy imitiert die Kommunikation zwischen E-Banking und Bankserver. Diese Kommunikation (HTTPS GET/POST Requests) kann man, wenn jemand Zugriff auf das E-Banking hat, über die Netzwerkanalyse in der Browser-Entwicklungskonsole mitverfolgen und analysieren ([Beispiel für ELBA](https://forum.foodcoops.at/t/foodsoft-bankanbindung-fuer-raiffeisen-konto/7999/9)), um daraus ein Typescript zu erstellen, das die für die Bankanbindung erforderlichen Schritte durchführt (Authentifizierung, neue Buchungszeilen abrufen, Überweisungen durchführen). Dafür ist es hilfreich, [Foodsoft und Bankproxy lokal zu installieren](https://forum.foodcoops.at/t/foodsoft-mit-bankproxy-lokal-installieren/10542).
````

## Bankproxy anlegen

This was replaced.

````md
1. https://bankproxy.foodcoops.at/admin öffnen
1. *Authorize* klicken
1. Unter *Create* einen Namen vergeben (z.B. Foodcoop XY ELBA) und den Typ auswählen. Für *Raiffeisen MeinELBA* muss *at.raiffeisen.elba* ausgewählt werden.
````

## Bankproxy anlegen

This was replaced.

````md
1. Nach dem Klicken von *Create* werden die Credentials angezeigt. Der Teil neben *Authorization:* beginnend mit *Basic*, gefolgt von einem Leerzeichen und einer Zeichenkette aus Buchstaben, Zahlen und mit einem = am Ende (blau markierter Bereich im Bild) wird in der Foodsoft benötigt und kann gleich in die Zwischenablage kopiert werden.

![admin_finances_bankproxy-admin.png](/uploads-de/admin-finances-bankproxy-admin.png)
````

## Bankgateway anlegen

This was replaced.

````md
- Es muss ein beliebiger *Name* (z.B. ELBA) gewählt werden.
````

## Bankgateway anlegen

This was replaced.

````md
- Als *URL* wird `https://bankproxy.foodcoops.at` eingetragen und
````

## Bankgateway anlegen

This was replaced.

````md
- Falls ein automatischer Import möglich ist (geht derzeit nur mit *ErsteConnect*), kann unter *Bedienerlos-Benutzerin* noch jene Benutzerin eingetragen werden, die den Zugang konfiguriert. Ansonsten kann das Feld auch leer gelassen werden.
````

## Spezialfälle > Erste Bank

This was moved.

````md
### Erste Bank
Falls eure FoodCoop ein Konto bei der Erste Bank hat, gibt es die Möglichkeit, dass die Banktransaktionen von der Foodsoft automatisch im Hintergrund importiert werden. Das manuelle Importieren mit der Freigabe über die s-Identity-App entfällt dadurch.

Für die Verwendung von ErsteConnect ist ein gültiges Zertifikat notwendig, das regelmäßig erneuert werden muss. Die Erste hat dazu eine Kooperation mit I.CA, welche die Zertifikate ausstellt.

Detaillierte Anleitung dazu siehe https://forum.foodcoops.at/t/foodsoft-ersteconnect-bankanbindung-einrichten/5965
````

## Andere Foodsoft-Instanz verknüpfen (z.B. IG FoodCoops)

This was replaced.

````md
### Andere Foodsoft-Instanz verknüpfen (z.B. IG FoodCoops)

Es ist auch möglich, eine Dummy-Bankanbindung anzulegen, um eine andere Foodsoft-Instanz zu verknüpfen.

> Für die Verknüpfung mit der IG-FoodCoops-Foodsoft (https://app.foodcoops.at/austria) gibt es im Vernetzungsforum eine genaue Anleitung:
> https://forum.foodcoops.at/t/finanz-anbindung-eure-foodsoft-ig-foodcoops-foodsoft-austria/8009
{.is-success}

Anleitung für andere Fälle:
````

## 1. OAuth-Daten

This was replaced.

````md
  `https://app.foodcoops.at/`
  `https://bankproxy.foodcoops.at/callback`
````

## 2. Bankproxy konfigurieren

This was replaced.

````md
Öffnet die Bankproxy-Admin-Oberfläche unter https://bankproxy.foodcoops.at/admin und klickt auf `Authorize`. Gebt unter *Create* einen beliebigen Namen ein und wählt bei *Type* `net.foodcoops.foodsoft` aus. Daraufhin erscheinen zusätzliche Felder, die wie folgt auszufüllen sind:
````

## 2. Bankproxy konfigurieren

This was replaced.

````md
- InstanceURL: z.B. `https://app.foodcoops.at/austria`
- OAuthClientId: Applikations-ID aus obigem Schritt
````

## 3. Bankgateway in eurer Foodsoft anlegen

This was replaced.

````md
- Name: z.B. IG FoodCoops
- URL: z.B. `https://bankproxy.foodcoops.at`
````

## 4. Dummy-Bankkonto

This was replaced.

````md
- Name: z.B. IG FoodCoops Guthaben/Mitgliedsbeitrag
````

## 5. Transaktionen und Kontostand importieren

This was replaced.

````md
> Vermutlich läuft der Import nicht täglich vollautomatisch ab (wie bei ErsteConnect), sondern ihr müsst manuell auf Importieren klicken.
````

## 6. Nutzen

This was replaced.

````md
Nun könnt ihr z.B. die ausgehenden Mitgliedsbeitrag-Überweisungen von eurem Bankkonto mit dem jeweiligen Eingang auf eurem IG-Kontostand verknüpfen, ebenso bei Guthaben-Überweisungen.
````

## 6. Nutzen

This was replaced.

````md
Außerdem scheint euer IG-Guthaben nun im Finanzbericht auf, den ihr unter Finanzen → Übersicht → Bericht erstellen (rechts oben) generieren könnt.
````

## Import

This was replaced.

````md
1. *Finanzen \> Bankkonten \> Importieren*: E-Banking-Zugangsdaten bei Disposer-Nr. und PIN eingeben; mit der Option „Remember“ merkt sich der Browser deine Zugangsdaten, und du brauchst sie beim nächsten Mal nicht mehr einzugeben.
````

## Import

This was replaced.

````md
2. Es sollte in deiner Bank-App am Smartphone eine Anfrage für eine Freigabe mit einem 4-stelligen Buchstaben-/Zahlencode erscheinen, der auch in der Foodsoft angezeigt wird. Diese Freigabe bitte in der Bank-App erteilen durch Eingabe deines Codes, Fingerabdrucks oder Ähnlichem.
````
