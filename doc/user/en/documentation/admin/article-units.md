---
title: Article units
description: In which amounts articles are ordered from the supplier, ordered by the members and billed
---

Suppliers often sell their articles in different amounts than the members need: cider comes in crates, but the members want single bottles. That is why you can define separately for each article in Foodsoft

- in which unit you order it from the supplier,
- in which unit and in which steps the members order it,
- in which unit you receive and settle it,
- which unit the price refers to.

Foodsoft converts between these units.

> These units exist since Foodsoft 5. Foodsoft 4 had a free text unit and a unit quantity instead. See [Migrating old articles](#migrating-old-articles) for how to migrate your old articles, and [Upgrading to Foodsoft 5](/en/documentation/upgrade-5) for what else has changed.
{.is-info}

# Types of units

- **Standardised units** such as kilogram, gram or litre: Foodsoft knows how they relate to each other, for example that 1 kilogram has 1000 grams.
- **Piece units** such as piece, bottle, package or crate: Foodsoft doesn't know how much is in them. You specify this under *Contents*.
- **Custom units**: a text of your choice with at most 15 characters.

> Only use custom units if no other unit fits. Foodsoft can't calculate with them.
{.is-warning}

For the supplier unit, the type makes an important difference:

| | Piece unit | Standardised unit |
| --- | --- | --- |
| **Example** | Potatoes in a 25 kg sack | Carrots by the kilogram |
| **Order from the supplier** | only whole sacks | any amount, e.g. 5.5 kg |
| **23 kg have been ordered** | 2 kg are missing to fill the sack | 23 kg are ordered |
| **[Tolerance](/en/tutorials/toleranz)** | possible | not necessary, the field is missing |

# Fields

You can find these fields when you [create or edit an article](/en/documentation/admin/suppliers#creating-articles) under *Articles > Suppliers/articles*.

## Orderable from supplier in

The unit in which you order from the supplier, e.g. *Crate* or *kilogram*. In the article list, it is in the column *Sup. unit*.

To use a name of your own, choose *Custom* and type it in next to it.

## Contents

What one supplier unit contains, e.g. 6 bottles in a crate. To enter this, click *Add contents*.

You can add several rows. Each one refers to the row before it, e.g. *6 Bottle per Crate* and then *1 litre per Bottle*.

Standardised units usually don't need any contents.

## Minimum order quantity

How much of this article you have to order at least, in supplier units. Example: the brewery only sells beer from 2 crates. Leave the field empty if there is no minimum quantity.

> You can set a minimum order value for the whole order in the [supplier's details](/en/documentation/admin/suppliers#minimum-order-value).
{.is-info}

## Billed by

In this unit, you enter how much was delivered when you [receive](/en/documentation/admin/orders#receiving-orders) and settle an order.

For articles that are sold by weight, a unit of weight is best, even if the members order them by the piece. See the [example of a cabbage](#ordering-by-the-piece-billing-by-weight).

## Orderable for members in

Here you enter a number and a unit. The number is the step in which the members can order:

- *1 × Bottle*: 1, 2, 3 … bottles
- *0.5 × kilogram*: 0.5 kg, 1 kg, 1.5 kg …

> If you choose *gram* as the unit, the members see the price for a single gram, which is usually rounded to €0.00. It is better to choose *kilogram* with a small step, e.g. 0.1.
{.is-warning}

## Net price per

Next to the net price, you choose which unit it refers to, e.g. €15 per crate or €2.50 per bottle. Use the unit from the supplier's price list.

> The deposit always refers to the supplier unit, even if you choose a different unit for the price. So for a crate of 6 bottles with a deposit of €0.30 each, enter €1.80.
{.is-warning}

# Examples

## Whole crate, single bottles

The apple farm delivers cider in crates of 6 bottles with 1 litre each. A crate costs €15 plus a deposit of €1.80. The members order bottles.

![Editing the article cider](/uploads-de/admin-article-units-kiste.png)

The members see the price for one bottle: €2.80. Only whole crates are ordered from the supplier.

## Any amount by weight

The apple farm weighs out apples as requested. One kilogram costs €2.40. The members order in steps of half a kilogram.

![Editing the article apples](/uploads-de/admin-article-units-gewicht.png)

Here, all units are *kilogram*. Exactly as much is ordered as the members want in total.

## Large sack to divide up

Potatoes come in a 25 kg sack for €35. The members fill their own bags with the amount they ordered.

![Editing the article potatoes](/uploads-de/admin-article-units-sack.png)

The members order by the kilogram, at €1.40 per kilogram. To help fill the sack, they can enter a [tolerance](/en/tutorials/toleranz).

## Ordering by the piece, billing by weight

Cabbages are ordered by the piece, but their weight varies. An average cabbage weighs 2 kg and costs €3.

![Editing the article cabbage](/uploads-de/admin-article-units-stueck.png)

Because it is billed by *kilogram*, you enter the actual weight after the delivery, e.g. 4.3 kg for 2 cabbages. You can also enter the weight for each ordergroup.

# Editing several articles at once

Under *Articles > Suppliers/articles > articles > Edit all*, each row contains the supplier unit. You can open the other units with the cogwheel next to it.

![Editing all articles of a supplier](/uploads-de/admin-article-units-alle-bearbeiten.png)

# Choosing which units are available

*Articles > Article units*

> You need the [permission](/en/documentation/admin/users) "Article database" for this.
{.is-info}

Foodsoft knows a great many units. To keep the selection manageable when editing articles, it only contains the most common ones. On this page, you can add units to the selection or remove them from it.

![List of article units](/uploads-de/admin-article-units-liste.png)

Search for the name or symbol of the unit. If you can't find it, untick *Only recommended*. All units are then searched.

If you remove a unit, articles that already use it stay unchanged.

# Migrating old articles

When you upgrade to Foodsoft 5, all articles are kept automatically. Their unit and unit quantity become a custom unit:

| | Foodsoft 4 | Foodsoft 5 after the upgrade |
| --- | --- | --- |
| **Unit** | 500 g | Orderable from supplier in: 10x500 g |
| **Unit quantity** | 10 | Contents: 10 Piece |
| **Order by the members** | 500 g | 1 Piece |
| **Net price** | €1.50 | €15 |

You can continue to work with this as before. But Foodsoft can only convert amounts once you have migrated to the new units. A wizard helps you with this. You start it separately for each supplier:

1. Open *Articles > Suppliers/articles* and click *articles* next to the supplier.
2. Click *Migrate old articles*.
3. Click *Download articles backup* and keep the file.
4. Click *Next step*.
5. Check the suggestions and adapt them if necessary. Untick units that should stay as they are.
6. Click *Migrate now*.
7. Check the units and prices in the article list.

![Suggestions for new units](/uploads-de/admin-article-units-migration.png)

Each row applies to all articles that have the same old unit. Units that the wizard doesn't recognise, e.g. `Bottle 0,5l`, are missing from the list. Edit these articles yourself afterwards.

> The price stays the same during the migration. So choose a supplier unit that means the same amount as before. For an article with the unit `500 g`, this is *Piece* with 500 grams as its contents. With *kilogram*, a price of €1.50 for 500 g would become €1.50 for 1 kg.
{.is-danger}

The button disappears when the migration is complete. If you need it again, tick *Re-enable the migration of article units.* when [uploading an article list](/en/documentation/admin/suppliers#importing-articles).
