# Terms for the Foodsoft and its docs

Terms for the app and the docs in all languages. Sections 2 to 8 contain German and English, section 9 the other languages.

- **Label:** the wording in forms. **Short:** column headings and running text. If there is only one form, it is used everywhere.
- **App before:** what the app said before step 5.2, listed only where it contradicted itself or the term. The examples aren't complete.

## 1. Decisions

Florian agreed to all of them.

| | Question | App before | Decision |
|---|---|---|---|
| **A** | Gender in German | "Lieferant" (22) and "Lieferantin" (24), "Benutzer/in" (15), "Benutzer_in" (8), "Benutzerin" (4), "Benutzer" (9), "Benutzer:in" (1) | Feminine forms everywhere, as in the docs. The menu now says "Lieferantinnen/Artikel" and "Benutzerinnen". |
| **B** | Address in German | mostly "Du" and "Dein" with a capital letter, partly "du", and "Sie" in the texts about article units | "du" with a small letter, "ihr" for the whole foodcoop, as in the docs. |
| **C** | "Gebinde" in English | "unit", which can also be a bottle or 1 kg: "Filled units", "Full units", "Unit quantity", "U.Q." | "pack". |
| **D** | "Mindestbestellmenge" of a supplier | same term as for an article, although it is an amount of money for the supplier and a quantity for the article | "Mindestbestellwert" / "minimum order value" for the supplier. |
| **E** | "abrechnen" in English | "settle" (22), but also "account orders", "accounted", "accounting", and "Close all with invoice" | "settle". |
| **F** | "Aufschlag" in English | "margin", "Foodcoop-charge", "extra charge"; in German also "Marge" | "Aufschlag" / "markup". A margin is a share of the selling price, but the Foodsoft adds a percentage to the purchase price. |
| **G** | "Lagerbestellung" | used for ordering **from** the stock; the docs also use it for ordering **for** the stock | Two terms: "Bestellung aus dem Lager" / "stock order" and "Bestellung für das Lager" / "restocking order". |
| **H** | British or American English | mixed: "Synchronise" and "Synchronize", but "VAT" and "Postcode" | British, with "-ise". |

## 2. People and groups

| German | English | App before |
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

| German | English | App before |
|---|---|---|
| Artikel | article | |
| Artikeleinheit | article unit | |
| Standardisierte Einheit | standardised unit | Not used in the app. Units that can be converted by a fixed rule, such as kg and l. |
| Stückeinheit | piece unit | Only used in one error message. A unit without a fixed size, such as piece, bunch or crate. Only whole ones can be ordered from the supplier. In the German docs: "Eine Einheit ohne festgelegte Größe, z.B. Stück, Bund oder Kiste. Bei der Lieferantin können davon nur ganze bestellt werden." |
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

| German | English | App before |
|---|---|---|
| Nettopreis, Bruttopreis | net price, gross price | "Price (net)", "(netto) Preis" |
| MwSt (label), Mehrwertsteuer (text) | VAT | "taxes" |
| Pfand | deposit | "Amount adjusted for refund" → "adjusted for deposit" |
| Foodcoop-Aufschlag, short: Aufschlag | foodcoop markup, short: markup | See F. |
| Endpreis, short: FC-Preis | foodcoop price, short: FC price | |
| Transportkosten | transport costs | "Edit transport" |

## 5. Orders

| German | English | App before |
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

| German | English | App before |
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

| German | English | App before |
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

| German | English | App before |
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

## 9. Other languages

Terms that the app already used were kept where possible. The others are AI translations, and no native speaker has reviewed them yet.

| | Dutch | French | Spanish | Turkish |
|---|---|---|---|---|
| Form of address | je | tu | tú | siz |

| English | Dutch | French | Spanish | Turkish |
|---|---|---|---|---|
| foodcoop | foodcoop | boufcoop | grupo de consumo | foodcoop |
| member | lid | membre | miembro | üye |
| user, username | gebruiker, gebruikersnaam | membre, identifiant | usuario/a, nombre de usuario | kullanıcı, kullanıcı adı |
| ordergroup | huishouden | cellule | grupo de pedido | sipariş grubu |
| workgroup | werkgroep | équipe | grupo de trabajo | çalışma grubu |
| message group | berichtengroep | groupe de messagerie | grupo de mensajes | mesaj grubu |
| supplier | leverancier | fournisseur-e | proveedor | tedarikçi |
| producer | producent | product-rice-eur | productor/a | üretici |
| supplier unit | leverancierseenheid | unité du-de la fournisseur-e | unidad del proveedor | tedarikçi birimi |
| Orderable from supplier in | Te bestellen bij leverancier in | Commandable auprès du-de la fournisseur-e en | Se pide al proveedor en | Tedarikçiden sipariş birimi |
| Orderable for members in | Te bestellen voor leden in | Commandable par les membres en | Los miembros piden en | Üyeler için sipariş birimi |
| Billed by | Wordt afgerekend per | Facturé par | Se factura por | Faturalama birimi |
| price unit | prijseenheid | unité de prix | unidad de precio | fiyat birimi |
| piece unit | stukseenheid | unité à la pièce | unidad por pieza | adet birimi |
| custom unit | aangepaste eenheid | unité personnalisée | unidad personalizada | özel birim |
| contents | inhoud | contenu | contenido | içerik |
| pack, full packs | colli, volle colli | lot, lots complets | lote, lotes completos | koli, dolu koliler |
| convert units | omrekenen | convertir | convertir | dönüştürmek |
| migrate old articles | omzetten | convertir | convertir | dönüştürmek |
| minimum order quantity | minimale bestelhoeveelheid | quantité minimale de commande | cantidad mínima de pedido | minimum sipariş miktarı |
| minimum order value | minimale bestelwaarde | montant minimum de commande | valor mínimo de pedido | minimum sipariş tutarı |
| VAT | btw | TVA | IVA | KDV |
| deposit | statiegeld | consigne | depósito | depozito |
| markup | opslag | majoration | recargo | katkı payı |
| open order | lopende bestelling | commande en cours | pedido abierto | açık sipariş |
| close an order | sluiten | clôturer | cerrar | kapatmak |
| receive | ontvangen | réceptionner | recibir | teslim almak |
| settle an order | afrekenen | décompter | liquidar | mahsup etmek |
| delivered | geleverd | livré | entregado | teslim edilen |
| pickup day | ophaaldag | jour de retrait | día de recogida | teslim günü |
| self-service | zelfbediening | libre-service | autoservicio | self servis |
| box-fill phase | dozenvulfase | remplissage des caisses | fase de llenar las cajas | kutu doldurma aşaması |
| stock | voorraad | cellier | stock | stok |
| stock order | voorraadbestelling | commande depuis le cellier | pedido de stock | stok siparişi |
| restocking order | aanvulbestelling | commande pour le cellier | pedido para el stock | stok için sipariş |
| stocktaking | inventaris | inventaire | inventario | stok sayımı |
| share, stop sharing | delen, niet meer delen | partager, ne plus partager | compartir, dejar de compartir | paylaşmak, paylaşımı durdurmak |
| synchronisation source | synchronisatiebron | source de synchronisation | fuente de sincronización | senkronizasyon kaynağı |
| account balance | tegoed | solde du compte | saldo de la cuenta | hesap bakiyesi |
| available credit | beschikbaar tegoed | crédit disponible | crédito disponible | kullanılabilir kredi |
| account statement | rekeningafschrift | relevé de compte | estado de cuenta | hesap özeti |
| financial transaction | financiële transactie | transaction financière | transacción financiera | finansal işlem |
| bank gateway | betalingsdienst | passerelle bancaire | pasarela bancaria | banka geçidi |
| payment reference | betalingsreferentie | référence de paiement | referencia de pago | ödeme referansı |
| financial link | financiële link | lien financier | enlace financiero | finansal bağlantı |
| dashboard | dashboard | tableau de bord | escritorio | kontrol paneli |
| task | taak | boulot | tarea | görev |
| apple points | appelpunten | glands | puntos-manzana | elma puanı |
| poll | peiling | sondage | encuesta | anket |
