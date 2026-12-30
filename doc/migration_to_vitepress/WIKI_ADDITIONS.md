# What docs-new.foodcoops.at adds to docs.foodcoops.net

Both live wikis were compared on 2026-12-29: all 34 German pages of the old one (https://docs.foodcoops.net/de/home) with the same pages in the new one (https://docs-new.foodcoops.at/de/home), including text, headings, links and images.

## Result

**The new wiki adds one page: "Umstieg auf Foodsoft 5".** The 34 shared pages have the same text, and all their images are identical. Nobody has edited the German pages of the old wiki since 2026-10-24.

That page is probably a leftover: it belongs to a set of AI-generated Foodsoft 5 texts that their author, Martin Ortbauer, reverted because he wasn't happy with them (according to Florian). The updates to 19 existing pages were undone, but the new page stayed. **Its statements have not been checked against the Foodsoft code.**

The 19 updates are in neither wiki. See [Written for Foodsoft 5, but reverted](#written-for-foodsoft-5-but-reverted).

An earlier version of this file listed a few more text changes and the FAQ page as additions. They are in the old wiki too, and were only missing from its copy on GitHub (`main` branch of [foodcoops/user-docs](https://github.com/foodcoops/user-docs)).

## 1. Simple fixes

No corrections to spelling, grammar or wording. There are only technical differences, most likely side effects of moving to the new wiki:

| Where | Difference |
| --- | --- |
| Pages with images | 111 images renamed, mostly `_` → `-`, with the same content |
| `admin/finances/bank-accounts`, `admin/finances/value-added-tax` | Headings that start with a number have new anchors, e.g. `#h-6-nutzen` → `#6-nutzen`. Existing links to the old anchors no longer jump to the section. |
| `admin/finances/accounts` | One very long anchor is cut off three characters earlier |
| `admin/orders` | Square brackets are lost in two places (`params[:id]` → `params:id`). `doc/user/de` has the correct text. |
| `admin/datenbank` | One link still points to docs.foodcoops.net |
| `dev/first-steps`, `howtowrite` | Two outdated duplicates that are no longer in the old wiki. They are not in `doc/user/de`. |

## 2. Additions

None.

## 3. Additions about version 5.0, the new unit system or banking

One new page, `documentation/admin/foodsoft-5`, "Umstieg auf Foodsoft 5" (Martin Ortbauer, 2026-12-26). It describes the development version of 2026-12-25, after 5.0.0-rc1.

No reason is given in the commit, or in the GitHub discussions [#1170](https://github.com/foodcoops/foodsoft/issues/1170), [#1214](https://github.com/foodcoops/foodsoft/pull/1214) and [#1252](https://github.com/foodcoops/foodsoft/discussions/1252). The last column is therefore inferred from the text itself.

| Section | Content | Topic | Likely reason |
| --- | --- | --- | --- |
| Was ist neu? | Ordering in steps such as 0.5 kg, flexible units, minimum order quantity per article, sharing and synchronising articles, article changes no longer alter old orders, ordering by FTP, start date for the first bank import, profile data visible by default | 5.0, units, banking | Overview for foodcoops that know version 4 |
| Vor dem Update | Back up the database, export article lists, finish open orders, note articles that have both a pack size and a deposit | 5.0 | Avoid losing data; the noted articles are needed for the next step |
| Pfand bei Gebinden korrigieren | The deposit now applies per supplier unit (e.g. crate) instead of per bottle, and must be multiplied by the pack size | 5.0, units | According to the page, the update converts prices but not deposits, so members would be charged too little |
| Einheiten umwandeln | How to use "Alte Artikeleinheiten migrieren...", with typical suggestions and pitfalls | Units | Old units remain plain text until someone converts them, and some suggestions are hard for members to understand |
| Kontrollieren | Test order, custom JavaScript and CSS, custom SQL queries | 5.0 | The interface and the database tables have changed, so custom additions may break |
| Für Betreiberinnen von Foodsoft-Servern | sharedlists no longer supported, new cron jobs (including one for expired bank links), warning about `attachment_retention_days` | 5.0, banking | According to the page, a cron job that never ran because of a typo now works, and could delete old invoices |
| Umstieg vom Fork foodcoopsat/foodsoft | What differs from the Austrian fork; its bank connection is now in the main project | 5.0, banking | Austrian foodcoops have used the fork until now |

Several links on this page lead to sections that don't exist, because those sections were reverted.

## Written for Foodsoft 5, but reverted

Commit [`ff2d93c`](https://github.com/foodcoops/user-docs/commit/ff2d93c) contained the page above and updates to 19 existing pages.

**What the Git history shows** (2026-12-26, Vienna time):

1. 11:17: Martin Ortbauer commits the Foodsoft 5 texts to the `v5` branch.
2. 11:35: The new wiki exports all its pages to the same branch. For the 19 pages, it still has the old text, which replaces the new one.
3. The export doesn't touch the new page, because the old wiki has no page of that name.

**Reason:** according to Florian, Martin had generated the texts with AI, didn't like the result much and reverted them. The history fits that: only pages that existed before were reset, so the new page was left behind. It is the only leftover; the commit changed nothing outside these 20 German pages, and the other 19 have their old text again.

The updates fall into three groups:

**Units and articles**

| Page | Reverted content |
| --- | --- |
| `admin/suppliers` | By far the largest part (+215/−60 lines): the new unit fields with examples, minimum order quantity per article, article versions, new import file format, sharing and synchronising articles, managing units, order methods including FTP |
| `admin/orders` | Quantities in the supplier and billing unit, converting units on receipt, what "Globalen Preis aktualisieren" affects, new example for goods sold by weight |
| `usage/order` | Order steps, converting units, when the tolerance field appears, minimum order quantity, ordering on a smartphone, "Selbstbedienung" |
| `admin/storage` | Stock articles have only one unit |
| `admin/terms-definitions` | Terms for the new units |
| `admin/finances/deposits` | Deposit applies per supplier unit |
| `tutorials/toleranz` | Note on what changes in Foodsoft 5 |

**Banking and invoices**

| Page | Reverted content |
| --- | --- |
| `admin/finances/bank-accounts` | Start date for imports, setting up the bank connection again, expired links |
| `admin/finances/invoices` | Paying invoices through the bank connection, several attachments per invoice |

**Other version 5.0 content**

| Page | Reverted content |
| --- | --- |
| `admin/settings` | New settings, settings only available on the server |
| `admin/datenbank` | Changed tables, with a sample query |
| `admin/setting-javascripts` | Example script adapted to Foodsoft 5 |
| `admin/users` | Attachments for users, permission for article units |
| `admin/general` | Menu entry for article units, "Selbstbedienung", link to the upgrade page |
| `development/first-steps` | List of plugins, API V1 and V2, new tables |
| `usage/navigation`, `usage/profile-ordergroup` | Menu entry "Selbstbedienung", default visibility of profile data |
| `admin`, `home` | Links to the upgrade page; `home` also states that the docs describe Foodsoft 5 |

In a trial run on a copy of `doc/user/de`, most of these changes applied automatically. 8 places need manual work: 4 in `admin/suppliers`, 2 in `admin/orders` and 2 in `usage/order`. The texts themselves mention that screenshots for Foodsoft 5 are still missing.
