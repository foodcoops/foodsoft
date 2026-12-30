# Terms for the Foodsoft and its docs

German and English terms for the app (step 5.2) and the docs (step 5.3). The other languages are added in step 5.2.

- **Label:** the wording in forms. **Short:** column headings and running text. If there is only one form, it is used everywhere.
- **App now:** listed only where the app contradicts itself or the suggestion. The numbers count texts in `config/locales` and the plugins' locales on this branch.
- The examples of texts to change aren't complete. Step 5.2 goes through all of them.

## 1. Decisions for Florian

| | Question | App now | Suggestion |
|---|---|---|---|
| **A** | Gender in German | "Lieferant" (22) and "Lieferantin" (24), "Benutzer/in" (15), "Benutzer_in" (8), "Benutzerin" (4), "Benutzer" (9), "Benutzer:in" (1) | Feminine forms everywhere, as in the docs. This changes labels that every German foodcoop sees, so it is the most visible decision here. The menu would then say "Lieferantinnen/Artikel" and "Benutzerinnen". |
| **B** | Address in German | mostly "Du" and "Dein" with a capital letter, partly "du", and "Sie" in the texts about article units | "du" with a small letter, "ihr" for the whole foodcoop, as in the docs. |
| **C** | "Gebinde" in English | "unit", which can also be a bottle or 1 kg: "Filled units", "Full units", "Unit quantity", "U.Q." | "pack". |
| **D** | "Mindestbestellmenge" of a supplier | same term as for an article, although it is an amount of money for the supplier and a quantity for the article | "Mindestbestellwert" / "minimum order value" for the supplier. |
| **E** | "abrechnen" in English | "settle" (22), but also "account orders", "accounted", "accounting", and "Close all with invoice" | "settle". |
| **F** | "Aufschlag" in English | "margin", "Foodcoop-charge", "extra charge"; in German also "Marge" | "Aufschlag" / "markup". A margin is a share of the selling price, but the Foodsoft adds a percentage to the purchase price. |
| **G** | "Lagerbestellung" | used for ordering **from** the stock; the docs also use it for ordering **for** the stock | Two terms: "Bestellung aus dem Lager" / "stock order" and "Bestellung für das Lager" / "restocking order". |
| **H** | British or American English | mixed: "Synchronise" and "Synchronize", but "VAT" and "Postcode" | British, with "-ise". |

## 2. People and groups

| German | English | App now |
|---|---|---|
| Foodcoop | foodcoop (small letter within a sentence) | "FoodCoop" (2 in English, also in German) |
| Mitglied | member | "Users" as the title of the list of members |
| Benutzerin | user | See A. Also "Nutzerin". A user is an account in the Foodsoft. Use "Mitglied" when the person is meant. |
| Benutzername | username | "nicknames", "Spitznamen" |
| Administratorin | administrator | |
| Bestellgruppe | ordergroup | "order group" (1) |
| Arbeitsgruppe | workgroup | "Working groups" |
| Nachrichtengruppe | message group | the title is singular in German |
| Lieferantin | supplier | See A. |
| Produzentin | producer | "Produzent", "Manufacturer", which sounds like a factory |

## 3. Articles and units

| German | English | App now |
|---|---|---|
| Artikel | article | |
| Artikeleinheit | article unit | |
| Standardisierte Einheit | standardised unit | The app has no name for it. Units that can be converted by a fixed rule, such as kg and l. |
| Stückeinheit | piece unit | The app has no name for it. Units that are only counted, such as piece and crate. |
| Benutzerdefinierte Einheit | custom unit | |
| **Label:** Bestellbar von Lieferantin in<br>**Short:** Einheit der Lieferantin | **Label:** Orderable from supplier in<br>**Short:** supplier unit | "von Lieferantin bestellbar in (Einheit)", "orderable from supplier per (unit)" in the import file; "GebGr" and "U.Q." in the article list, which show this unit |
| **Label:** Für Mitglieder bestellbar in<br>**Short:** Einheit für Mitglieder | **Label:** Orderable for members in<br>**Short:** member unit | "members can order per (unit)" in the import file |
| **Label:** Wird abgerechnet nach<br>**Short:** Abrechnungseinheit | **Label:** Billed by<br>**Short:** billing unit | "Will be billed per", "billed per (unit)" |
| **Label:** Nettopreis pro<br>**Short:** Preiseinheit | **Label:** Net price per<br>**Short:** price unit | |
| Inhalt | contents | "Content"; "Beinhaltet" / "Contains" in the migration |
| Gebinde | pack | See C. A supplier unit that can only be ordered as a whole. |
| ~~Gebindegröße~~ | ~~unit quantity~~ | A term of Foodsoft 4. Replace it with "Einheit der Lieferantin" / "supplier unit". |
| Einheiten umrechnen | convert units | "konvertieren" |
| Alte Artikel umstellen | migrate old articles | "Artikeleinheiten migrieren", "konvertieren" |
| Mindestbestellmenge (article) | minimum order quantity | See D. |
| Mindestbestellwert (supplier) | minimum order value | See D. |
| Bestellnummer | order number | The supplier's number for an article, not the number of an order. |
| Kategorie | category | |
| verfügbar | available | |

## 4. Prices

| German | English | App now |
|---|---|---|
| Nettopreis, Bruttopreis | net price, gross price | "Price (net)", "(netto) Preis" |
| MwSt (label), Mehrwertsteuer (text) | VAT | "taxes" |
| Pfand | deposit | "Amount adjusted for refund" → "adjusted for deposit" |
| Foodcoop-Aufschlag, short: Aufschlag | foodcoop markup, short: markup | See F. |
| Endpreis, short: FC-Preis | foodcoop price, short: FC price | |
| Transportkosten | transport costs | "Edit transport" |

## 5. Orders

| German | English | App now |
|---|---|---|
| Bestellung | order | |
| laufende Bestellung | open order | "Current orders", "Open" |
| Bestellung beenden, beendet | close an order, closed | Correct in the app. In the code this state is called `finished`. |
| in Empfang nehmen | receive | |
| Bestellung abrechnen, abgerechnet | settle an order, settled | See E. In the code this state is called `closed`. |
| Bestellverwaltung | order management | "Manage orders" in the menu, "Orders" in the settings |
| Menge | amount | |
| Toleranz | tolerance | |
| volle Gebinde | full packs | "Filled units", "Full units" |
| Bestellt / Geliefert / Bekommen | ordered / delivered / received | "Geliefert" (whole foodcoop) and "Bekommen" (one ordergroup) are both "Received" |
| Abholung, Abholtag | pickup, pickup day | "pick-up" (2) |
| Selbstbedienung | self-service | "Self service" |
| Verfügbarkeit / Abgeholt | availability / picked up | Columns in Selbstbedienung. |
| Endeaktion | end action | |
| Verteilungsstrategie | distribution strategy | "Verteilungs-Strategie" |
| Kistenauffüllphase | box-fill phase | "Kistenfüllen ab", "Kistenauffüllen ab", "Fill boxes after" |

## 6. Stock and sharing

| German | English | App now |
|---|---|---|
| Lager, Lagerartikel | stock, stock article | |
| Bestellung aus dem Lager | stock order | See G. |
| Bestellung für das Lager | restocking order | See G. |
| Lieferung (ins Lager) | delivery | Only this in the app. For an order that has arrived, write "gelieferte Bestellung" / "delivered order". |
| Inventur | stocktaking | "Inventory" (13), which can also mean the stock itself |
| Lieferantin teilen, Link zum Teilen | share a supplier, share link | |
| Nicht mehr teilen | stop sharing | "Remove share" |
| Synchronisierung | synchronisation | "Synchronisation", "Syncronisierungsmethode" |
| Synchronisierungsquelle | synchronisation source | "Supplier remote source" |
| ~~abonnieren, externe Datenbank~~ | ~~subscribe, external database~~ | Terms of `sharedlists`, which is gone |

## 7. Finances

| German | English | App now |
|---|---|---|
| Kontostand | account balance | The button "Kontostand" in the order form opens the *Kontoauszug*. |
| Verfügbares Guthaben | available credit | "Neuer Kontostand" / "New account balance" in the order form shows the available credit, unless members are charged manually. |
| Kontoauszug | account statement | |
| Kontotransaktion, short: Transaktion | financial transaction, short: transaction | "Letzte Überweisungen", "Buchungstext", "a booking". In German docs, "Buchung" may stay in running text. |
| Kontotransaktionsklasse, Kontotransaktionstyp | financial transaction class, financial transaction type | The docs also say "Transaktionsklasse" and "Transaktionstyp". |
| Foodcoop-Transaktion | foodcoop transaction | |
| Banktransaktion, Bankkonto | bank transaction, bank account | |
| Bank-Gateway | bank gateway | "Bankgateway" |
| Finanzlink | financial link | |
| Rechnung, Rechnungsdatum | invoice, invoice date | "Billing date" |
| Zahlungsreferenz | payment reference | "Referenz" in the English app, "reference" |
| Zahlungsreferenz-Rechner | payment reference calculator | "Reference Calculator" |

## 8. Everything else

| German | English | App now |
|---|---|---|
| Übersichtsseite | dashboard | "Startseite", "Homepage" |
| Einstellungen | configuration | The links to a user's profile are called "Einstellungen" / "options"; better "Profil" / "profile". |
| Aufgabe | task | "Activity" |
| Apfelpunkte | apple points | "Äpfel", "Äpfelpunkte", "apples" |
| Nachricht, Nachrichtenverlauf | message, message thread | |
| Umfrage | poll | |
| Dokumente, Wiki | documents, wiki | |
| Anhang | attachment | |
| E-Mail | email | "E-mail" (1), "E-Mail Probleme" → "E-Mail-Probleme" |

## 9. Texts to correct regardless of the terms

- 34 texts exist only in English, most of them in the Mollie plugin. 8 exist only in German; some of these belong to the `services` plugin, and some keys no longer match between the two files.
- Spelling mistakes seen on the way: "Nachicht", "Artiklen", "Schriftgrösse", "Letze Antwort", "Bernutzer/in", "engelesenen", "pricacy", "ordergoups", "succesfully".
