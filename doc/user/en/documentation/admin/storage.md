---
title: Stock
description: "Managing the foodcoop's stock and stocktaking (menu: \"Articles\" > \"Stock\")"
---

# How the stock works

The stock is for managing articles that the foodcoop buys in advance and keeps in its storage room. Just like orders from suppliers, you can create separate stock orders, in which the foodcoop's ordergroups can order articles from the stock. Foodsoft keeps track of the quantity of these articles in stock and reduces it accordingly when they are ordered. If an article is out of stock, it can no longer be ordered. You can order stock articles either directly from the producer without Foodsoft, or as part of a normal Foodsoft order in addition to the members' orders (restocking order).

> Don't confuse these two types of orders:
> (1) **Restocking order**: fills up the stock with articles from the supplier
> (2) **Stock order**: lets members order and take articles from the stock
{.is-info}

The stock has its own article list. You can add suppliers' articles to it, or create stock articles that are independent of the suppliers' articles.

Stock articles always need a supplier in Foodsoft too. However, a supplier can have both stock articles and articles for the members' direct orders. For example, extra articles that are needed to fill up packs in an order can be added to the stock:

> Example: 6 pieces per pack, 10 pieces ordered by members, so 2 x 6 = 12 have to be ordered from the supplier. 10 of them go directly to the members, 2 to the stock.

With the function "Delivery", you can
- create new stock articles or copy them from the supplier's article list (only necessary once, or when something changes), and
- add stock articles to the stock in Foodsoft by entering how many pieces of which article are being added.

With stock orders, members can take stock articles. The quantity in stock is reduced accordingly: as long as the stock order hasn't been settled, only the "available quantity"; once it has been settled, also the actual quantity in stock.

> It is important that members only take articles from the foodcoop's stock that they have ordered beforehand. Otherwise, other members who have already ordered articles but want to pick them up later may find that there are none left.
{.is-warning}

## Process

The process for stock articles is as follows:

1. Create the supplier if it doesn't exist yet (once), see [Suppliers](/en/documentation/admin/suppliers)
2. Create the articles (once, or if they are new), see [Suppliers](/en/documentation/admin/suppliers)
3. Create stock deliveries for suppliers to add articles to the stock. You normally do this when suppliers' deliveries have arrived in the storage room, or at the beginning, when you set up the stock in Foodsoft and there are already articles in the storage room.
   1. For this, either copy the supplier's articles as stock articles (once)
   2. or create new ones.
   3. Create an invoice for the delivery in Foodsoft, based on the supplier's invoice
4. Create a stock order. As soon as an article is ordered, the number of available articles is reduced.
5. Adjust the stock order (if ordered articles weren't available) and settle it
6. Go back to step 3 or 4

# List of stock articles

Menu **Articles > Stock**

Articles are grouped by supplier. To find articles more quickly in longer lists, use the search function of your web browser (Ctrl+F).

> View options: Show/hide unavailable articles. By default, unavailable articles aren't displayed.
{.is-warning}

## Meaning of the columns

- **Article**: name of the article, with a link to its details
- **In stock**: the number of articles that should be in the stock if open stock orders haven't been picked up yet, and closed stock orders have been picked up and settled.
- **Ordered**: articles that were ordered and whose order hasn't been settled yet.
- **Available**: "In stock" minus "Ordered". Should be the number of articles that
  - can still be ordered at the moment
  - are currently in the stock if all stock orders have been closed and all ordered articles have been picked up.

|Status|In stock|Ordered|Available|Actual quantity | Difference actual quantity - available |
|------|:------:|:------------:|:-------:|:-------------:|:-------------------------------------:|
|10 pieces delivered                            |      10|        0|       10|            10|  0 |
|2 ordered but not picked up yet          |      10|        2|        8|            10| +2 |
|2 ordered and picked up                       |      10|        2|        8|             8|  0 |
|2 ordered, picked up + settled            |       8|        0|        8|             8|  0 |
|2 ordered and not picked up, but settled |     8|        0|        8|            10| +2 |
|nothing ordered, but 3 taken             |      10|        0|       10|             7| -3 |
|1 in stock, ordered but not settled and not picked up  |  1|  1|  0|          1| +1 |
|an article was taken without being ordered  |  1|      0|  1|          0| -1 |

> In some situations, the actual quantity in stock differs from the available quantity displayed when ordering. This can lead (or tempt) people to take articles from the stock although they aren't available. In the stock order, the available number is 0, or the article doesn't show up at all, because someone else has already ordered it but not picked it up yet. So the article is in the storage room but can't be ordered. Although it mustn't be taken in this situation, it happens anyway. Conversely, articles may be taken without having been ordered, e.g. because the order wasn't saved or a different article was taken than was ordered. Then an article that was ordered, and is available according to Foodsoft, isn't there.
{.is-warning}

## Details of a stock article

Under **Articles > Stock**, click the name of an article to view its details.

### Article information

- Supplier
- Name
- Unit
- Net price
- VAT
- Deposit
- Foodcoop price
- Category
- Note
- In stock
- Available quantity

### Editing an article

Stock articles only have a single unit, which applies to delivery, order and price, e.g. *Package* with contents of 500 grams. It can be different from the unit of the supplier's article, because members take single packages from the stock and not crates.

You can only edit the name, unit, category and note. The price, VAT and deposit can't be edited. To change them, you have to create a copy of the article, which must have a different name. For example, you can add the year and month to the new article in the form 2025-08, so that it is clear which one is current.

> The quantity of an article in stock can't be edited either, but you can adjust it with a **stocktaking**.
{.is-info}

### History of the quantity in stock

The history of the quantity in stock is displayed. It takes into account:
- Stock orders: only settled ones
- Deliveries
- Stocktakings

## Creating a new stock article

To create a supplier and articles, see [Suppliers](/en/documentation/admin/suppliers).

> You can only create stock articles, or copy them from the supplier to the list of stock articles, when there is an actual delivery, see below.
{.is-info}

## Deleting a stock article
If an article is no longer needed, because there is none left and it won't be delivered to the stock at this price again, you should delete it. It doesn't show up in stock orders, but it does in stocktakings, for example. This gets confusing over time if there are several similar articles, most of which are no longer used.

> After you delete an article, it is no longer visible in Foodsoft, but it is still in the database and can be restored from there.
{.is-warning}

> See [Database examples: removing unused stock articles](/en/documentation/admin/datenbank#removing-unused-stock-articles) for how to delete many unused articles at once.
{.is-info}

# Ordering stock articles from the supplier

## Option 1: ordering with Foodsoft

If there is an order from a supplier for the members, you can also order articles for the stock from this supplier in it:

Orders \> Order management \> Show order \> Restocking order.

You can also create an order only for restocking, to generate an order list for the supplier, and close it again right away if you don't want members to order directly from the supplier. There is currently no function that makes certain articles available only for restocking but not for members (e.g. oil supplier: large 5 l canisters only for restocking, 1 l bottles for members).

> As described under Orders, you can create an order list, e.g. as a PDF, after the order has been closed, and send it to the supplier.
The advantage is that this list also contains the prices stored in Foodsoft, and the supplier can tell you if they are wrong. This method is often easier, especially with many different articles. If foodcoop members should be able to order directly as well, it is a must.
{.is-success}

> Unfortunately, the functions for restocking orders and deliveries aren't linked in Foodsoft yet. So you always have to enter the number of delivered articles again in the function "Delivery" (see next section), even if you already entered them in a restocking order.
{.is-danger}

> If you create an invoice and assign both a joint order for ordergroups and stock and the delivery to the stock, the articles for the stock would be counted twice. So in this case, we recommend removing the articles of the stock delivery with *Receive order* after the order is closed (i.e. reducing the number of pieces of each article by the number of stock articles), and also setting the orders for the stock to 0 with *Settle order*.
{.is-danger}

## Option 2: ordering stock articles without Foodsoft

Alternatively, you can order for the stock directly from the supplier, e.g. by phone, email or in a web shop, without using Foodsoft.

> This is often the easier option, especially with only a few articles.
{.is-success}

> The next step is important in this case too: adding the articles to the stock with a delivery.
{.is-warning}

# Delivery: adding articles to the stock

**Articles \> Stock \> New delivery ... \> supplier**

1. Once, with the first delivery, if there are new articles or the price has changed:
   - Create stock articles from the supplier's articles (recommended; advantage: the supplier's article can be changed and copied to the stock again, while a stock article can only be deleted and created anew); alternatively:
   - Create new stock articles (without having created articles for the supplier before; disadvantage: when something changes, the stock article can only be deleted and created anew)
1. Select the stock articles and enter the number of pieces delivered for each
1. Enter your name in the note field
1. Create an [invoice](/en/documentation/admin/finances/invoices)

For details, see **Tutorial - Lagerartikel anlegen und einbringen.pdf** (in German)

> Recommendation: enter your name in the note field of the delivery, so that it is clear later who created it. Foodsoft doesn't show who created deliveries.
{.is-info}

> The prices of stock articles can't be changed. If a new delivery arrives with a different price, there must be none of the old articles left in stock, so that you can delete this stock article and create it again with a different price. Otherwise, you have to create another stock article with the new price and a different name for the new articles, e.g. "Raisins" (old stock) and "Raisins 2021-05" (for the new ones).
{.is-warning}

# Creating an invoice for a delivery

You can do this:
1. directly after entering the delivery, or
1. at any time (also later) with Invoices > Create new invoice > supplier > choose the delivery by its date

# Creating a stock order for members

A stock order lets the foodcoop members order articles from the stock. Members then see it among the other orders, with **Stock** as the supplier name.

**Articles \> Stock \> Put stock order online** - this requires the permission **Article database** or **Suppliers**. The order then shows up under Orders > Order management, where you can still edit it.

When you create a stock order, only those articles are included automatically whose quantity in stock in Foodsoft is greater than zero at this time. If the quantity is zero at first and increases later, e.g. because of a stocktaking or delivery, Foodsoft doesn't automatically add this article to open orders, but only to orders that are created after the change. In this case, you can edit the open stock orders and add the corresponding articles so that they are available immediately.

Tips:

- Create a stock order every week with the usual pickup day of the other orders (e.g. stock order from Sunday to Wednesday, pickup on Friday). This stock order is then included in the order lists under Orders \> Pickup days.
- Create a stock order every week for articles that members decide to take when they pick up their orders, at a different time from the first stock order (example: Wednesday to Tuesday). Members can order stock articles there before they take them. Even so, members often take articles without ordering them first (e.g. because they don't have time, or because they can't find the articles in the Foodsoft stock order). At home, they then realise that the article can't be ordered at all, usually because someone else had already ordered it but not picked it up yet.

# Creating a stocktaking

Experience shows that after some time, the actual quantities in stock often no longer match those in Foodsoft, because articles are ordered but not picked up, or vice versa. So you need to do a stocktaking from time to time, to adjust the stock in Foodsoft to the actual one, see below. But a stocktaking only makes sense if there is no open stock order at the moment, and all stock articles ordered so far have been picked up.

So we recommend the following:
- Close (and settle?) previous stock orders beforehand: no stock order may be open during the stocktaking.
- Inform the members that
  - they have to pick up all stock articles ordered so far before the stocktaking (or let you know otherwise: "I ordered article X but can't pick it up until after the stocktaking"), so that articles that haven't been picked up can be taken into account when counting the stock;
  - they can't place any stock orders during the stocktaking (nor take anything without ordering, as always).
- Don't start a new stock order until the stocktaking is complete.

Quantity in the stocktaking list = "Available" in the stock list

> Display the result of the stocktaking as an amount of money:
> [*https://github.com/foodcoops/foodsoft/issues/856*](https://github.com/foodcoops/foodsoft/issues/856)
{.is-danger}
