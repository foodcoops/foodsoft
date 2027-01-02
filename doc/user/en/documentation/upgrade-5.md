---
title: Upgrading to Foodsoft 5
description: What changes with Foodsoft 5, and what to do before and after the upgrade
---

This page is for foodcoops that have been using Foodsoft 4.9. It has three parts:

- [For members](#for-members): what is different when ordering and picking up
- [For administrators](#for-administrators): what you have to prepare, and what to migrate afterwards
- [For server operators](#for-server-operators): what to keep in mind when installing the new version

# For members

Orders, credit, messages and your login are kept. You log in as before.

- **New look**: Foodsoft looks slightly different. But almost all menu items are where they were.
- **Typing amounts**: When [ordering](/en/documentation/usage/order#editing-orders), you can type the amount directly into the field instead of clicking + many times.
- **Partial amounts**: For some articles, you can also order amounts such as 0.5 kg.
- **Converting**: A button next to the amount [converts between units](/en/documentation/usage/order#converting-amounts), e.g. from kilograms to pieces.
- **Tolerance**: The field now only exists for articles for which the [tolerance](/en/tutorials/toleranz) is relevant.
- **Self-service**: If your foodcoop wants this, you enter [what you have taken](/en/documentation/usage/order#self-service) yourself when you pick up your order.

> Pay attention to the *Unit* column in your first orders. If your foodcoop has migrated an article, an amount of 1 may mean something different than before, e.g. 1 kg instead of 500 g.
{.is-warning}

# For administrators

## What changes

| Area | Before | Foodsoft 5 | More information |
| --- | --- | --- | --- |
| **Articles** | Unit as free text, and unit quantity | Separate units for supplier, members, billing and price | [Article units](/en/documentation/admin/article-units) |
| **Receiving** | Number of packs | Amount in the unit used for billing, e.g. bottles or kilograms | [Receiving orders](/en/documentation/admin/orders#receiving-orders) |
| **Changing articles** | Changes also affect old orders | Settled orders stay as they were | [Updating articles](/en/documentation/admin/suppliers#updating-articles) |
| **Uploading articles** | Spreadsheet with the old columns | Spreadsheet with new columns, old files no longer fit | [Importing articles](/en/documentation/admin/suppliers#importing-articles) |
| **Maintaining articles together** | separate program `sharedlists` | Share suppliers directly between Foodsofts | [Sharing suppliers](/en/documentation/admin/shared-suppliers) |
| **Differences when picking up** | on paper, then transferred to Foodsoft | by the members themselves, if you like | [Self-service](/en/documentation/usage/order#self-service) |

> *Receiving* is where mistakes happen most easily: if 2 crates with 6 bottles each arrive, you now enter **12** and no longer 2. Tell everyone in your foodcoop who receives orders.
{.is-danger}

## Before the upgrade

1. Agree with the operators of your server on a time when as few orders as possible are open.
2. Receive delivered orders and [settle them](/en/documentation/admin/orders#settling-an-order) as far as possible.
3. Export your article lists, so that you can compare prices and units later.
4. Copy the contents of *Custom CSS* and *Page footer* from *Administration > Configuration > Layout*, if you have entered anything there.
5. Inform your members. You can link to the [part for members](#for-members).

## After the upgrade

### Immediately

1. Open an order and compare a few articles and prices with the exported lists. In the article list, the price now applies to the whole pack, e.g. €15 for 10 × 500 g instead of €1.50.
2. Check whether all pages look right if you use your own CSS or JavaScript. Because of the new look, either may no longer fit. New versions of the examples are on the page about [JavaScripts](/en/documentation/admin/setting-javascripts).
3. Have a look at the new [settings](/en/documentation/admin/settings) and decide whether you want to use self-service.

### In your own time: migrating articles

Old articles continue to work. But for Foodsoft to be able to convert them, you have to migrate them to the new units. You can do this for each supplier separately, so you don't have to do everything at once:

1. Start with a small supplier that has no open order at the moment. Changes to articles also apply to open orders.
2. Follow the instructions under [Migrating old articles](/en/documentation/admin/article-units#migrating-old-articles).
3. Check the prices afterwards.
4. Create an order and look at it from a member's point of view.

> The wizard doesn't convert the prices. If `500 g` becomes the unit *kilogram*, the price is wrong afterwards.
{.is-danger}

### If needed

- **Spreadsheets for uploading**: Export the articles again once and use this file as a template.
- **`sharedlists`**: This connection no longer exists, nor does importing article lists by email. Your articles are kept. To continue maintaining them together, [share the supplier](/en/documentation/admin/shared-suppliers) in one of the Foodsofts and enter the link in the others.
- **Bank account**: Depending on your bank, Foodsoft can fetch transactions and pay invoices through a gateway, see [Bank account](/en/documentation/admin/finances/bank-accounts).

# For server operators

## Before the update

1. **Back up the database and the uploaded files.** The update restructures the article tables. This backup is the safe way back to Foodsoft 4.
2. Try out the update with a copy of the database first. It may take longer if there are many articles and orders.
3. Check `attachment_retention_days` in `config/app_config.yml` (see below).
4. Let the foodcoops on your server know when you will upgrade, and point them to the [part for administrators](#for-administrators).

> Because of a bug in the supplied cron job, the setting `attachment_retention_days` wasn't applied in Foodsoft 4.9. Now it works. If it is set, **all** older files are deleted: attachments of invoices, messages and users, and also the files under *Foodcoop > Documents*. Remove it if you don't want this.
{.is-danger}

## Performing the update

1. Stop the web server, workers and cron jobs.
2. Install the new version. With [Docker](https://github.com/foodcoops/foodsoft/blob/master/doc/SETUP_PRODUCTION.md), the image contains everything you need. Without Docker, you need Ruby 3.4 and then have to run `bundle install` and `rake assets:precompile`.
3. Update the database with `bundle exec rake db:migrate`. If there are several foodcoops on one server: `bundle exec rake multicoops:run TASK=db:migrate`
4. Update the cron jobs (see below) and start everything again.

## Cron jobs

With Docker, the cron jobs are adapted automatically. Otherwise, regenerate them with `bundle exec whenever`. These are new:

| Task | When | What for |
| --- | --- | --- |
| `foodsoft:remote_sync_suppliers` | daily | [Synchronising suppliers](/en/documentation/admin/shared-suppliers#synchronising-daily) |
| `foodsoft:prune_bank_gateway_callbacks` | weekly | cleaning up old data of the bank connection |

## Configuration

- `shared_lists`: This entry no longer has any effect and can be removed. The program `sharedlists` is no longer needed.
- `shared_supplier_article_sync_limit`: This setting now applies to [shared suppliers](/en/documentation/admin/shared-suppliers). If it isn't set, at most 200 articles can be imported at once.
- `discourse_redirect_hosts`: Only needed if members use Foodsoft to log in to several Discourse forums. Enter the addresses of the additional forums there. See the [plugin's README file](https://github.com/foodcoops/foodsoft/blob/master/plugins/discourse/README.md) for details.

## Your own programs and database queries

- **Database**: The table `article_prices` is now called `article_versions`. It also contains the name, unit, category and other fields that used to be in `articles`. Adapt your own queries.
- **API**: Version 1 still exists. The new units are only available in [version 2](/en/documentation/development/first-steps#api).
- **Your own plugins**: Test them with Rails 7.2 and Bootstrap 3.
