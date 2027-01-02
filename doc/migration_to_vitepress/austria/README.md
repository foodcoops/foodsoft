# Austrian content removed from the docs

These are the passages that step 3 of the [plan](../UPGRADE_DOCS_PLAN.md) moved out of `doc/user`, for the docs of the Austrian fork. Each file has the original passages of one page, word for word.

**Move this folder to the Austrian fork before `doc/migration_to_vitepress/` is deleted.**

- *moved*: only relevant in Austria, so it is gone upstream.
- *replaced*: general text with an Austrian example or link, now neutral.

## Hints for the fork

- Separate Austrian pages are better than edits within the shared pages, because those would cause conflicts with every update from upstream.
- The links to `forum.foodcoops.net` in `usage-communication.md` are out of date. They meant the Austrian forum, which is now at `forum.foodcoops.at`. The old address belongs to the international Foodsoft forum.
- The other services linked in `usage-communication.md` (`tools`, `meet`, `cloud` and `calc.foodcoops.net`) no longer exist under these addresses (checked in December 2026). Find out the current ones before using that text.
- The image `images/admin-finances-bankproxy-admin.png` belongs to "Bankproxy anlegen" in `admin-finances-bank-accounts.md`.

## Moved and replaced

### /de/

Originals: [index.md](index.md)

| Section | | What it was | What is there now |
| --- | --- | --- | --- |
| Foodsoft-Dokumentation | replaced | Mention of Austria and the IG FoodCoops | Your foodcoop or country may differ |
| Andere Handbücher für Foodcoops | moved | Austrian founding guide | Nothing; the other handbook stays |
| Andere Hilfswerkzeuge für Foodcoops | replaced | Services of the IG FoodCoops (forum, pads, Nextcloud, ...) | Section "Austausch und Hilfe" with the international Foodsoft forum |

### /de/documentation/usage/navigation

Originals: [usage-navigation.md](usage-navigation.md)

| Section | | What it was | What is there now |
| --- | --- | --- | --- |
| Foodsoft: Aufruf und Anmeldung | replaced | Address of the Austrian server | One example address |
| Foodsoft: Aufruf und Anmeldung | replaced | (Adapted to the change above) | The start of the address depends on the server |

### /de/documentation/usage/profile-ordergroup

Originals: [usage-profile-ordergroup.md](usage-profile-ordergroup.md)

| Section | | What it was | What is there now |
| --- | --- | --- | --- |
| E-Mail-Adresse | moved | Notifications of the IG forum | Nothing |
| Zahlungsreferenz-Rechner | replaced | Austrian word "Erlagschein" | "Formular auf Papier" |

### /de/documentation/usage/communication

Originals: [usage-communication.md](usage-communication.md)

| Section | | What it was | What is there now |
| --- | --- | --- | --- |
| Externe Hilfsmittel | replaced | Meeting polls, video conferences, pads, tables and forum hosted for Austrian foodcoops | Short list of free programs, and the international Foodsoft forum |

### /de/documentation/admin/general

Originals: [admin-general.md](admin-general.md)

| Section | | What it was | What is there now |
| --- | --- | --- | --- |
| Foodsoft einrichten | moved | Server of the IG Foodcoops | Nothing; the list below already links to existing servers |

### /de/documentation/admin/request-foodsoftinstance

Originals: [admin-request-foodsoftinstance.md](admin-request-foodsoftinstance.md)

| Section | | What it was | What is there now |
| --- | --- | --- | --- |
| Österreich | replaced | Instance on the server of the IG Foodcoops | General text and the international list of hosting providers |

### /de/documentation/admin/foodsoft-demo

Originals: [admin-foodsoft-demo.md](admin-foodsoft-demo.md)

| Section | | What it was | What is there now |
| --- | --- | --- | --- |
| (whole page) | replaced | Demo on app.foodcoops.at | Only the international demo, with the login data given on foodcoops.net |

### /de/documentation/admin/datenbank

Originals: [admin-datenbank.md](admin-datenbank.md)

| Section | | What it was | What is there now |
| --- | --- | --- | --- |
| Datenbankzugriff via phpMyAdmin | replaced | IG FoodCoops as an example of a host | No example |

### /de/documentation/admin/settings

Originals: [admin-settings.md](admin-settings.md)

| Section | | What it was | What is there now |
| --- | --- | --- | --- |
| Adaptierung des Dashboards | replaced | Address of the Austrian server | `foodsoft.example.org` |

### /de/documentation/admin/setting-javascripts

Originals: [admin-setting-javascripts.md](admin-setting-javascripts.md)

| Section | | What it was | What is there now |
| --- | --- | --- | --- |
| Beispiele | replaced | Name of an Austrian foodcoop | "Foodcoop Beispiel" |
| Links | moved | Forum thread about custom HTML, CSS and JavaScript (login needed) | Nothing |

### /de/documentation/admin/orders

Originals: [admin-orders.md](admin-orders.md)

| Section | | What it was | What is there now |
| --- | --- | --- | --- |
| Beendete Bestellung bearbeiten | replaced | Addresses of an Austrian foodcoop | `foodsoft.example.org` |
| Per E-Mail an Lieferantin schicken | replaced | Sender on the Austrian server | `foodsoft.example.org` |
| Per E-Mail an Lieferantin schicken | replaced | Address of the Austrian server | `foodsoft.example.org` |
| (hidden comment) | moved | Note to copy an example from the IG forum | Nothing |
| Bestellung abrechnen | replaced | Test instance on app.foodcoops.at | "In einer Testinstanz" |

### /de/documentation/admin/finances/accounts

Originals: [admin-finances-accounts.md](admin-finances-accounts.md)

| Section | | What it was | What is there now |
| --- | --- | --- | --- |
| Transaktionsklassen von der Berechnung ... ausschließen | moved | Note to add content from a forum thread about the bank connection (login needed) | Nothing |

### /de/documentation/admin/finances/invoices

Originals: [admin-finances-invoices.md](admin-finances-invoices.md)

| Section | | What it was | What is there now |
| --- | --- | --- | --- |
| 4 boxes about stock orders and transport costs | replaced | Pull request in the Austrian fork | Only the pull request upstream |
| Rechnungen exportieren | replaced | Names of Austrian suppliers and members | Invented names |

### /de/documentation/admin/finances/deposits

Originals: [admin-finances-deposits.md](admin-finances-deposits.md)

| Section | | What it was | What is there now |
| --- | --- | --- | --- |
| Kein Pfand in der Foodcoop | replaced | Link to the IG forum (login needed) | Same text without the link |
| Über Foodsoft-Bestellung | moved | Section that only links to the IG forum (login needed) | Nothing. The idea itself is general, so it could be described here if you know how it works |
| Ökologischer Hintergrund | replaced | Deposit on beer bottles in Austria | Same statement without the country |
| Tipps für Lieferantinnen mit Mehrweg-Gebinden | moved | Two Austrian suppliers | Nothing |

### /de/documentation/admin/finances/value-added-tax

Originals: [admin-finances-value-added-tax.md](admin-finances-value-added-tax.md)

| Section | | What it was | What is there now |
| --- | --- | --- | --- |
| Mehrwertsteuer (Österreich) | replaced | Austrian rates and links to authorities | General definition, and a note that the rules depend on the country |
| Rundungsdifferenzen | replaced | Example with 10 % | Example with 5 %, recalculated |
| Rundungsdifferenzen | replaced | Example with 10 % | Example with 5 %, recalculated |
| Mehrwertsteuersätze | replaced | Austrian rates of 20, 10 and 13 % with the lists of goods | Where to find the rate of an article |

### /de/documentation/admin/finances/bank-accounts

Originals: [admin-finances-bank-accounts.md](admin-finances-bank-accounts.md)

| Section | | What it was | What is there now |
| --- | --- | --- | --- |
| Was ermöglicht die Bankanbindung? | replaced | Austrian fork of Bankproxy | The original project |
| Unterstützte Banken (Österreich) | replaced | Heading | Heading without the country |
| Unterstützte Banken (Österreich) | replaced | List of Austrian banks, their import times and setup | Link to the list of Bankproxy, and the two kinds of import |
| Implementierung über Bankproxy | replaced | Austrian fork of Bankproxy | The original project |
| Wie kann eine Bankanbindung für eine neue Bank erstellt werden? | replaced | Two links to the IG forum (login needed) | Same text without the links |
| Bankproxy anlegen | replaced | Address of the Austrian Bankproxy, settings for Raiffeisen | Example address; choose the type for your bank |
| Bankproxy anlegen | replaced | Screenshot with the settings for Raiffeisen | Same text without the screenshot |
| Bankgateway anlegen | replaced | ELBA as an example | "Girokonto" |
| Bankgateway anlegen | replaced | Address of the Austrian Bankproxy | Example address |
| Bankgateway anlegen | replaced | ErsteConnect | "Depends on the bank" |
| Spezialfälle > Erste Bank | moved | Setup for Erste Bank | Nothing |
| Andere Foodsoft-Instanz verknüpfen (z.B. IG FoodCoops) | replaced | Link to instructions for the Foodsoft of the IG FoodCoops (login needed) | An umbrella organisation as an example |
| 1. OAuth-Daten | replaced | Austrian addresses | Example addresses |
| 2. Bankproxy konfigurieren | replaced | Address of the Austrian Bankproxy | Example address |
| 2. Bankproxy konfigurieren | replaced | Foodsoft of the IG FoodCoops | Example address |
| 3. Bankgateway in eurer Foodsoft anlegen | replaced | IG FoodCoops as an example | "Dachverband" |
| 4. Dummy-Bankkonto | replaced | IG FoodCoops as an example | "Dachverband" |
| 5. Transaktionen und Kontostand importieren | replaced | ErsteConnect | Same text without the bank |
| 6. Nutzen | replaced | IG FoodCoops as an example | "Dachverband" |
| 6. Nutzen | replaced | IG FoodCoops as an example | "Dachverband" |
| Import | replaced | Login fields of one Austrian bank | "Depends on the bank" |
| Import | replaced | Approval code of one Austrian bank | "Depending on the bank" |

### /de/documentation/development/first-steps

Originals: [development-first-steps.md](development-first-steps.md)

| Section | | What it was | What is there now |
| --- | --- | --- | --- |
| GitHub-Repositories | replaced | Austrian fork of the Foodsoft; Bankproxy described as only for Austrian banks | Bankproxy, described neutrally |
| Aktuelle Version von app.foodcoops.at lokal installieren | moved | Unfinished instructions for installing the Austrian fork (mostly a hidden comment) | Nothing |
| Settings anpassen | replaced | Name of an Austrian foodcoop | "beispiel" |
| Settings anpassen | replaced | Name of an Austrian foodcoop | "beispiel" |
| app/views/ | replaced | Address of the Austrian server | `foodsoft.example.org` |
| API V1 | replaced | Addresses of the Austrian server and demo | `foodsoft.example.org` |

### /de/documentation/development/howtowrite

Originals: [development-howtowrite.md](development-howtowrite.md)

| Section | | What it was | What is there now |
| --- | --- | --- | --- |
| Links zu externen Seiten | replaced | Pages of the IG as links to avoid | Pages that need a login or are only for one country |
| Foodsoft-Screenshots | replaced | Austrian demo | International demo |

## Kept on purpose

| Page | What | Why |
| --- | --- | --- |
| `/de/documentation/usage/order`, `/de/documentation/admin/finances/deposits` | Link to umweltberatung.at | Explains in German how packaging affects the environment, in any country |
| `/de/documentation/admin/suppliers` | Link to iban-bic-rechner.at | Described as a general IBAN check |
| `/de/documentation/admin/finances/bank-accounts` | Financial links, reference codes, importing and assigning transactions | How the Foodsoft itself works |
| `/de/documentation/admin/finances/invoices` | Direct debit ("SEPA-Lastschrift") and the characters allowed in transfers | Not specific to Austria |
| All pages | Austrian wording such as "Weiters" or "Paradeiser" | Understandable everywhere, and a matter of style |

## Images that still show Austrian content

They stay until step 4 replaces them with screenshots of sample data. Those marked with **!** show names or contact details of real people or businesses.

| Page | Images in `/uploads-de/` | What they show |
| --- | --- | --- |
| `/de/documentation/admin/orders` | `admin-orders-bestellliste-faxpdf.png` **!** | Addresses of a foodcoop and a supplier, with contact person |
| | `admin-orders-email-supplier.png` **!** | Name of a member, foodcoop and supplier |
| | `admin-orders-faxpdf.png` **!** | An e-mail address |
| | `admin-orders-bestellung-download.png`, `admin-orders-lagerbestellung2.png`, `admin-orders-pickup-links.png` **!** | Names of suppliers |
| `/de/documentation/admin/finances/invoices` | `admin-finances-invoices-rechnung-beispiel-fs.png` **!** | Real invoice with 10 % VAT |
| `/de/documentation/usage/order` | `usage-order-bestellen.png` **!** | Names of suppliers |
| `/de/documentation/usage/tasks-cooperate` | `usage-tasks-cooperate-*.png` **!** | First names of members, name of a supplier |
| `/de/documentation/usage/communication` | `usage-communication-mitglieder*.png` **!** | First names, partly hidden e-mail addresses and phone numbers |
| | `usage-communication-nachrichten-links.png` | Links to app.foodcoops.at |
| `/de/documentation/usage/profile-ordergroup` | `usage-profile-ordergroup-zr-rechner*.png`, `usage-profile-ordergroup-profildaten*.png` **!** | Partly hidden Austrian IBANs and personal data |
| Several pages | Menu images | Name of the foodcoop "Franckkistl" or "Foodcoops Austria" |
