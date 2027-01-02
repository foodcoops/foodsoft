---
title: Begriffsklärungen
description: Definitionen und Bedeutungen von Begriffen in der Foodsoft
---

Manche Begriffe in der Foodsoft haben spezielle oder auch mehrfache Bedeutungen:

## Bestellung
[Bestellung](/de/documentation/admin/orders) (und dazugehörende Lieferung der Artikel) von einer [Lieferantin](/de/documentation/admin/suppliers) an Bestellgruppen

## Mindestbestellwert und Mindestbestellmenge
Der Mindestbestellwert einer [Lieferantin](/de/documentation/admin/suppliers#mindestbestellwert) ist ein Geldbetrag für eine gesamte Bestellung. Die Mindestbestellmenge eines [Artikels](/de/documentation/admin/article-units#mindestbestellmenge) ist eine Menge dieses Artikels.

Beim Anlegen einer [Bestellung](/de/documentation/admin/orders) kann als Aktion ausgewählt werden, dass die Bestellliste nur dann per E-Mail an die Lieferantin geschickt wird, wenn der Mindestbestellwert der Lieferantin erreicht worden ist. Die Bestellerinnen sollten dann allerdings noch verständigt werden, dass die Bestellung nicht zustande gekommen ist, und mit *Bestellung in Empfang nehmen* alle erhaltenen Mengen auf Null gesetzt werden, damit den Bestellerinnen beim Abrechnen nichts abgebucht wird.

## Einheit
Zu einem Artikel gehören mehrere [Einheiten](/de/documentation/admin/article-units):
- Einheit der Lieferantin: darin bestellt die Foodcoop bei der Lieferantin, z.B. Kiste
- Einheit für Mitglieder: darin bestellen die Bestellgruppen, z.B. Flasche
- Einheit für die Abrechnung: darin wird die gelieferte Menge angegeben, z.B. kg
- Preiseinheit: darauf bezieht sich der Nettopreis

## Gebinde
Eine Einheit der Lieferantin, die nur als Ganzes bestellt werden kann, z.B. eine Kiste mit 6 Flaschen. Die Bestellgruppen teilen sie untereinander auf.

## Toleranz
Menge, die eine Bestellgruppe zusätzlich nehmen würde, damit ein Gebinde voll wird. Siehe [Toleranzen](/de/tutorials/toleranz).

## Lieferung
Bedeutungen:
- Einbringen von Lagerartikeln ins [Lager](/de/documentation/admin/storage)
- Bei der Foodcoop angekommene [Bestellung](/de/documentation/admin/orders)

## Bestellung für das Lager und Bestellung aus dem Lager
- Bestellung für das Lager: Foodcoop bestellt Lagerartikel bei Lieferantin im Rahmen einer Foodsoft-Bestellung
- Bestellung aus dem Lager (Lagerbestellung): Bestellung für Bestellgruppen der Foodcoop, um Artikel aus dem Lager bestellen zu können

Siehe [Bestellungen](/de/documentation/admin/orders) und [Lager](/de/documentation/admin/storage).

## Bestellung abrechnen
Der Vorgang besteht aus zwei Schritten:
1. Bestellung an Lieferung anpassen und damit zur Abrechnung vorbereiten (beliebig oft bearbeitbar)
2. Bestellbeträge von Bestellgruppen-Konten abbuchen (endgültig, danach nicht mehr bearbeitbar)

Siehe [Bestellung](/de/documentation/admin/orders) abrechnen.

## Konto, Konten
Bedeutungen:
1. [Foodsoft-Konten](/de/documentation/admin/finances/accounts): Guthaben der Bestellgruppen
2. [Bankkonto/konten](/de/documentation/admin/finances/bank-accounts) der Foodcoop

## Transaktionen
Veränderung des Kontostands von [Foodsoft-Konten](/de/documentation/admin/finances/accounts) (Guthaben der Bestellgruppen)

## Rechnung
Eine digitale Version der [Rechnung](/de/documentation/admin/finances/invoices) einer Lieferantin in der Foodsoft

## Inventur
Angleichung des Lagerstands in der Foodsoft an jenen im Lagerraum der Foodcoop, siehe [Lager](/de/documentation/admin/storage)

## Brutto, Netto
Siehe [Mehrwertsteuer](/de/documentation/admin/finances/value-added-tax).

## Pfand
Siehe [Lieferantinnen](/de/documentation/admin/suppliers) und [Pfand](/de/documentation/admin/finances/deposits).
