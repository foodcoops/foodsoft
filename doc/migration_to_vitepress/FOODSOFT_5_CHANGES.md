# What has changed for users in Foodsoft 5 (step 4.1)

Compared: tag `v4.9.2` with this branch (`5.0.0-rc1`). `CHANGELOG.md` has no entry for 5.0 yet, so this list comes from the code, the running app, Florian's [overview](https://github.com/lentschi/foodsoft/blob/user_docs_5.0/docs/index.md) and [INTERNAL_DISCUSSION_v5_DOCS.md](INTERNAL_DISCUSSION_v5_DOCS.md).

How each entry was checked: **T** = tried in the running app, **C** = read in the code, **?** = still to be checked in step 4.3.

Pages are given without their start: `admin/orders` is `/de/documentation/admin/orders`. Only `tutorials/toleranz` is directly under `/de/`.

## 1. Florian's decisions

- **Terms:** use sensible ones for now. They are settled in step 5.1, even if screenshots must then be taken again.
- **Article units** and **sharing/synchronising suppliers** each get their own page.
- **Known bugs aren't described.** We assume that they are fixed before 5.0 is released.
- **Texts that aren't translated in the app** (e.g. "Members", "The following were not ordered", the English labels in "Alle bearbeiten") are handled in step 5.2.
- **The plugins** `pickup_api`, `services` and `b85` aren't documented.
- **Open pull requests:** #1426 (translations) belongs to step 5.2. #1406 (message search) and #1404 (green rows) are assumed not to be in 5.0.

## 2. The biggest changes in short

1. **Articles have real units.** "Gebindegröße × Einheit" is replaced by separate units for ordering from the supplier, for members, for billing and for the price. (3.1)
2. **Old articles keep working, but should be migrated.** An assistant helps with that. (3.2)
3. **Changing an article no longer changes past orders.** Several passages in the docs say the opposite. (3.3)
4. **The import file has a new layout.** Old files can't be uploaded any more. (3.4)
5. **Suppliers can be shared between Foodsofts**, which replaces the `sharedlists` program. (3.5)
6. **Members can order decimal amounts**, and type the amount directly. (3.6)
7. **Members can correct what they received themselves** ("Selbstbedienung"), if this is switched on. (3.7)
8. **"In Empfang nehmen" counts in the billing unit, no longer in packs.** This is the easiest one to get wrong in everyday use. (3.8)
9. **Bank transactions can be imported, and invoices paid, through a gateway.** (3.9)
10. **The app looks different** (Bootstrap 3), so every Foodsoft screenshot is outdated, and custom CSS and JavaScript may break. (3.10)

## 3. Details

### 3.1 Article units

Pages: `admin/suppliers`, `admin/terms-definitions`, `admin/finances/deposits`, `admin/finances/value-added-tax`

| Change | Checked |
|---|---|
| "Einheit" (free text) and "Gebindegröße" are gone. New fields: *Bestellbar von Lieferantin in*, *Inhalt*, *Mindestbestellmenge*, *Wird abgerechnet nach*, *Für Mitglieder bestellbar in*, price *pro* (price unit). | T |
| *Bestellbar von Lieferantin in* can still be free text ("Benutzerdefiniert", up to 15 characters), but then the Foodsoft can't convert it. | T |
| *Inhalt* can have several rows, e.g. 1 crate = 20 bottles, 1 bottle = 0.5 l. | T |
| If the supplier unit is a piece unit, only whole units are ordered. Example: 1 kg pieces, members order in steps of 100 g. 1100 g ordered → 1 piece, 2400 g → 2 pieces, 2400 g + 600 g tolerance → 3 pieces. | T |
| If it is a standardised unit, any amount can be ordered, without packs and without tolerance: 1100 g → 1.1 kg. | T |
| *Pfand* refers to the supplier unit (e.g. the crate), **not** to the price unit. | T |
| In the article list, the net price is now per supplier unit: 10 × 500 g shows 15.00 € instead of 1.50 €. | T |
| New page *Artikel > Artikeleinheiten* to choose which units are offered (role "Artikeldatenbank"). About 76 are preset. | T |
| Articles can be copied including their units. Categories are sorted alphabetically. | C |

### 3.2 Migrating old articles

Pages: migration guide (step 4.4), `admin/suppliers`

| Change | Checked |
|---|---|
| The update converts all articles automatically: "500 g" with Gebindegröße 10 becomes the supplier unit "10x500 g", which contains 10 Stück. Members order in Stück. The price is multiplied by 10. | T |
| "Alte Artikeleinheiten migrieren..." appears per supplier. Step 1 offers a backup file, step 2 suggests a new unit for each old one. | T |
| Suggestions, for example: "6xFlasche" → pack of 6 bottles, "kg" → kg, "20x500g" → piece of 10000 g that members order by 500 g. "Flasche 0,5l" isn't recognised. | T |
| ⚠️ The price is not recalculated. Changing "500 g" to kg gives a wrong price (#1338). The guide should recommend Stück with 500 g as content. | T |
| The assistant disappears when it is completed. It can be switched on again in the upload form. | T |

### 3.3 Changes to articles and past orders

Pages: `admin/suppliers`, `admin/orders`

| Change | Checked |
|---|---|
| Closed orders keep the old name, unit and price. Open orders take over the change. | T |
| During billing, price and units can be changed for this order only, or with "Globalen Preis aktualisieren" also for the article list and open orders. The name can't be changed there. | T |

These passages become wrong: `admin/suppliers`, "Artikel aktualisieren" (including the advice to copy articles) and "Artikel löschen"; `admin/orders`, "Artikeleigenschaften anpassen".

### 3.4 Import and export

Pages: `admin/lists`, `admin/suppliers`

| Change | Checked |
|---|---|
| New layout with 19 columns. 4.x files don't fit. | T |
| Units must be written with their full name in the language of the logged-in user: "Kilogramm", not "kg". Commas within a unit name are written as `\,`. | T |
| An unknown unit gives an error message with the unit and the article. | T |
| Availability only counts for new articles ("Ja"/"Yes"). The import never changes it for existing articles. | C |
| A changed category of an existing article isn't noticed. | C |
| Exported articles without order number can be imported again, but only for the same supplier in the same Foodsoft (column S). | C |
| The option "Derzeitige Einheiten beibehalten" is gone. | T |
| The docs' warnings about .ods files (2022) and decimal commas in .csv files need a new test (#1113). | ? |

### 3.5 Sharing and synchronising suppliers

Pages: new page `admin/shared-suppliers`, `admin/lists`, `admin/settings`

| Change | Checked |
|---|---|
| "Teilen" on a supplier's page creates a link. Anyone who has it can read the articles, until "Nicht mehr teilen" is clicked. | T |
| The other Foodsoft enters the link as *Synchronisierungsquelle* and chooses a method: all articles (new ones available or not available), or pick the articles to import. | T |
| *Synchronisation automatisch ausführen* does this daily. | T |
| Articles need order numbers. The "all articles" methods work up to 200 articles. Categories aren't transferred. | C |
| The `sharedlists` connection was removed, including its import by e-mail. | C |

### 3.6 Ordering

Pages: `usage/order`, `tutorials/toleranz`

| Change | Checked |
|---|---|
| Amounts can be typed, or changed with + and −, in the steps set for the article. Decimals are possible. "Ganzzahlige Vielfache der Einheit" is no longer correct. | T |
| A button converts between units, e.g. pieces into kg. | T |
| The tolerance field only appears for articles where it has an effect. | T |
| An article can have a minimum order quantity. | T |
| If members order by the gram, the form shows a price of 0.00 €, and the step is only visible after a wrong entry. Worth a tip for whoever creates articles. | T |
| On smartphones, the button for saving is always visible (#665), except while the information about an article covers it. "Fortfahren >>" closes that. | T |

### 3.7 Selbstbedienung

Pages: `usage/order` ("Abholen: zu viel oder zu wenig bekommen?"), `usage/navigation`, `usage/profile-ordergroup`, `admin/settings`, `admin/general`, `admin/orders`

| Change | Checked |
|---|---|
| New menu entry *Bestellungen > Selbstbedienung*, if switched on under *Einstellungen > Finanzen*. The setting existed before, but without this page. | T |
| Tab "Abholung": members correct the amounts they received and add articles, for orders that were received but not settled. This changes the bill directly. | T |
| Tab "Transaktionen": members enter transactions for their own ordergroup. | T |

### 3.8 Receiving, billing and order lists

Pages: `admin/orders`, `admin/storage`, `usage/order`

| Change | Checked |
|---|---|
| ⚠️ "In Empfang nehmen" expects the amount in the billing unit (bottles, g, Stück). In 4.x it was packs. | T |
| New there: a button to convert units, and "Alle auf Null setzen". | T |
| In billing, "Menge" is in the billing unit and the prices are per supplier unit. The workarounds for cabbage and cheese become simpler if the billing unit is g. | T |
| The PDFs by group and by article use the billing unit. The columns of the list for the supplier have changed. | C |
| Suppliers have a *Bestellmethode* (e-mail) and a *Bestell-URL*. | C |
| Stock articles have only one unit. Can their price still not be edited? | ? |
| The hint that amounts must be entered with a decimal point needs a new test, as the fields are now number fields (#1367). | ? |

### 3.9 Finance

Pages: `admin/finances/bank-accounts`, `admin/finances/invoices`, `admin/finances/accounts`

| Change | Checked |
|---|---|
| Bank gateways could already be configured in 4.9, but nothing used them. New: import by hand or automatically, "Neu konfigurieren und importieren", an e-mail if the automatic import fails. | C |
| New field *Startdatum für Importe* for bank accounts. Without it, the last 12 months are imported. | C |
| Unpaid invoices can be ticked and paid through the gateway. "Macht die Foodsoft das automatisch" in `invoices` needs a correction. | C |
| *Bericht erstellen*: PDF report for a period. The button only appears if there is a transaction without an ordergroup. | T |

Our pages already describe parts of this, because the Austrian fork had it earlier. The gateway can't be tried here without a bank.

### 3.10 Administration and look

Pages: `admin/users`, `admin/settings`, `admin/setting-javascripts`, all pages with screenshots

| Change | Checked |
|---|---|
| Files (JPEG, PNG, PDF) can be attached to users. | C |
| Bootstrap 3 instead of 2. The example scripts use selectors such as `div.pull-left` and `span6` and must all be tested. | C |

### 3.11 Changes since 4.8 that the docs never mentioned

| Change | Pages | Checked |
|---|---|---|
| Several attachments per invoice (4.8.1) | `admin/finances/invoices` | C |
| The feedback form was removed (4.8.1) | `usage/navigation` | C |
| Online payment with Mollie as a plugin (4.9) | `admin/finances/accounts` | C |

### 3.12 Server operators and developers

Pages: migration guide (step 4.4), `development/first-steps`, `admin/datenbank`

| Change | Checked |
|---|---|
| Ruby 3.4 and Rails 7.2. | C |
| New scheduled tasks: synchronise suppliers (daily) and clean up gateway links (weekly). | C |
| ⚠️ `attachment_retention_days` didn't work because of a typo and now does. It deletes **all** older attachments, including documents and users' files, not only those of invoices. | C |
| Database: `article_prices` is now `article_versions`, and most article fields moved there. The queries in `admin/datenbank` still work, except that "invoices without attachment" must also filter by record type. | C |
| API: version 2 has the new units, version 1 still exists. The link to `doc/swagger.v1.yml` in `development/first-steps` is dead. | C |
| `discourse_redirect_hosts`: new list of allowed addresses for the login through Discourse. | C |

## 4. Outdated points in the sources

- Internal discussion: the wrong "Endpreis" with deposit (#1413) and "Portion" as a divisible unit (#1416) are both fixed.
- Overview: after the automatic migration, the supplier unit is "10x500 g", not "500 g", and members order in Stück.
