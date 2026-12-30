---
title: Suppliers and articles
description: Managing suppliers and articles (Foodsoft menu "Articles")
---

In Foodsoft, producers and suppliers are generally called "suppliers", and products are called "articles". Articles can be assigned to categories (e.g. vegetables, juice, fruit, ...), which apply to all suppliers.

# Suppliers

"Suppliers" can be producers, but also retailers or wholesalers, for example.

## Creating a supplier

Articles \> Suppliers/articles \> Create new supplier

See "Editing a supplier" for more information.

> Since a supplier is difficult to delete again (see below), please only create suppliers if you really need them. To try things out, it is best to use a [Foodsoft demo version](/en/documentation/admin/foodsoft-demo).
{.is-warning}

![New supplier](/uploads-de/admin-suppliers-lieferantin-neu.png)

## Editing a supplier

Articles \> Suppliers/articles \> click the name

### Name

> Recommendation: put the proper name first, regardless of the official name, e.g. "Adam organic farm" instead of "Organic farm Adam". This makes it easier to find suppliers in alphabetically sorted lists later.
{.is-info}

### Address

The supplier's postal address: street, house number, postcode, town.

### Phone, phone 2 and fax

The supplier's phone number(s) and, if there is one, [fax](https://en.wikipedia.org/wiki/Fax) number

### Homepage

URL (link) of the supplier's homepage, starting with `http://` or `https://`. It is only visible with the corresponding permission, so it isn't suitable as general information for the members.

### Supplier category

- **Consumption**: suppliers whose invoices are paid from the members' order credit, e.g. vegetable farmer, cheese dairy, …
- **Running costs**: suppliers whose invoices are paid by the association or from the membership fees, e.g. rent for the storage room, electricity, …
- **Other**: purchases of the association, such as cleaning products, equipment for the storage room, …

The category only affects how the balance is shown in the accounts (Finances \> Overview \> Create report).

### IBAN

You have to enter the IBAN of the supplier's bank account if the [foodcoop's bank account is linked to Foodsoft](/en/documentation/admin/finances/bank-accounts) and you want to pay invoices from Foodsoft or have them marked as paid automatically.

- The IBAN field has to be activated once under Administration \> Configuration \> Finances \> Use IBAN
- Supplier: the IBAN must be entered without spaces
- The IBAN isn't checked, so it is possible to enter an invalid one. So we recommend checking the IBAN, e.g. at [*https://www.iban-bic-rechner.at/iban-validator.php*](https://www.iban-bic-rechner.at/iban-validator.php) (copy and paste; in German)

### Minimum order value

You can use this field in two ways:
- as a text that is displayed when ordering
- as a number for an amount of money that is the minimum order value. When ordering, this value and the current order value of all ordergroups are then displayed. When creating the order, you can choose the option that it is only sent to the supplier if the minimum order value has been reached.

> If you enter a number, you can add a currency or currency symbol after it, e.g. `40 €`. Decimals must be separated by a full stop: `39.90`. If you use a comma as the decimal separator, everything from the comma on is ignored, so `39,90` => 39.
{.is-success}

> You can set a minimum quantity for an individual article [in the article](/en/documentation/admin/article-units#minimum-order-quantity).
{.is-info}

### Synchronisation

With *Synchronisation source*, *Synchronisation method* and *Synchronise automatically (daily)*, you can import the articles from another Foodsoft. See [Sharing suppliers with other foodcoops](/en/documentation/admin/shared-suppliers).

### Order method

How Foodsoft sends the order to the supplier. Normally, you can only choose *Email*.

## Deleting a supplier

> Please be particularly careful with the "Delete" function! It is better to rename suppliers than to create new ones and delete old ones.
{.is-warning}

Since orders and invoices can be linked to a supplier, a supplier isn't really deleted. It is kept in the database and only disappears from the supplier lists, except for the list under Finances \> Create new invoice, where the supplier remains visible with a †. The supplier can no longer be edited, and you can't create a new supplier with the same name or IBAN.

> You can rename suppliers from whom you don't order at the moment (or any more), e.g. with "ZZ" at the beginning, so that they are at the very end of the lists and it is clear that they are inactive. This way they aren't so much in the way, and you can still edit or reactivate them.
{.is-info}

> [*https://github.com/foodcoops/foodsoft/issues/832*](https://github.com/foodcoops/foodsoft/issues/832)
{.is-danger}

# Articles

## Article fields (master data)

Every article in Foodsoft has the following fields. The required ones are marked with \*:

* \***Is article available?** (Yes/No)
* \***Name** (text of your choice)
* \***Units**: Orderable from supplier in, Contents, Minimum order quantity, Billed by, Orderable for members in
* **Note** (text of your choice)
* \***Category** (name of an existing category)
* \***Net price** (decimal number) with the unit it refers to, and **VAT** (per cent)
* **Deposit** (decimal number)
* **Foodcoop price** (is calculated)
* **Origin** (text)
* **Producer** (text)
* **Order number** (text)

The following sections explain the fields in detail, with notes on how to use them and current technical limitations.

### Is article available?

Untick this if the article isn't available, e.g. because it is out of season. The article is then grey in the article list and isn't included in orders.

### Name

The name of the article must have 4 to 60 characters.

> A supplier can't have **two articles with the same name**. If the same article exists in different sizes, for example, each must have a different name, e.g. "Rye small" for 1 kg and "Rye large" for 5 kg. This doesn't apply to suppliers whose articles are all [imported from another Foodsoft](/en/documentation/admin/shared-suppliers).
{.is-warning}

### Units

You define separately in which amounts you order from the supplier, in which amounts the members order, and what is used for billing. For example, you order cider in crates, but the members order single bottles.

The fields and examples are on the page [Article units](/en/documentation/admin/article-units).

### Note

Is displayed when ordering ... (screenshot)

### Category

Here you can choose one of the existing article categories (see separate section below). If there is no suitable category, choose any one, save the article, create the category, edit the article and choose the new category.

### Net price and VAT

There are generally two ways to enter prices:
1. as a gross price: net price = price including VAT, combined with 0% VAT
2. as a net price: net price = price excluding VAT, combined with a VAT rate > 0

To the right of the net price, you choose which unit it refers to, e.g. a crate or a bottle.

It is up to you which of the two you choose. It is easiest to go by the supplier's price list:
- if it contains net prices, use them and enter the VAT percentage. Foodsoft automatically calculates the gross price and immediately shows the result under "Foodcoop price".
- if it contains gross prices, use them and enter 0 for VAT. The "Foodcoop price" is then the same as the net price.

> See also the basic information about [VAT](/en/documentation/admin/finances/value-added-tax).
{.is-info}

> When the foodcoop members order in Foodsoft, they see the gross price. The order lists for the suppliers contain the net prices, however.
{.is-warning}

> The VAT rate can also be "misused" to add a percentage markup or discount to the net price. For example, `-50`% VAT and a net price of €3.00 result in a gross price of €1.50. But the order lists for the suppliers contain the net price of €3.00!
{.is-info}

> You can change the default VAT rate that is filled in for new articles in the configuration.
{.is-info}

### Deposit

The [deposit](/en/documentation/admin/finances/deposits) is included in the order price, and members can't see it separately when ordering. So we recommend adding it to the article name, e.g.: **Yoghurt in a jar (incl. 50 ct deposit)**.

> For more on how a foodcoop can handle deposits, see [Deposit](/en/documentation/admin/finances/deposits).
{.is-info}

> In the order lists that Foodsoft creates for the producers, the prices don't include the deposit. Some producers don't write their own invoices, but use these order lists as invoices. If the producers credit you with the deposit for returned empties, the deposit has to be included in the order lists: add the deposit to the net price of the articles and set the deposit to 0.
{.is-warning}

> There is a draft of how the deposit could also be displayed when ordering: https://github.com/foodcoops/foodsoft/pull/1076
{.is-danger}

> Always enter the deposit for a whole supplier unit, e.g. for the crate and not for the single bottle, even if the net price refers to the bottle.
{.is-warning}

### Foodcoop price

The foodcoop price is displayed when ordering in Foodsoft and is deducted from the Foodsoft accounts when the orders are settled.

**Foodcoop price = (net price + deposit) \* (100% + VAT)**

> So if you enter a net price and VAT \> 0, you also have to enter the deposit as a net amount, because VAT is added to it too. If you only know the gross deposit, you can calculate the net amount as follows:
>
> Net deposit = gross deposit / (100% + VAT)
{.is-warning}

### Origin

Origin of the article. The more precise it is, the better the members can see how regional the article is.

### Producer

If the supplier offers products of different producers, otherwise leave it empty.

### Order number

You can use the supplier's number, choose your own or leave it empty. It is a text field, so you can use not only digits but also upper and lower case letters and other characters such as `-` or ` ` (space).

> Tip: if you choose the order numbers yourself, it is good not to start at 1 but at 1000, for example. This makes it less likely that they are confused with the number of items in the order lists for the supplier. Or you can choose a unique abbreviation, such as `Oy` for yellow onions and `Or` for red onions.
{.is-info}

> When you import a supplier's article lists repeatedly, Foodsoft recognises existing articles by their order number. Without order numbers, this only works with a list that was [exported](#exporting-articles) from the same Foodsoft. You also need order numbers for [sharing with other foodcoops](/en/documentation/admin/shared-suppliers).
{.is-warning}

## Creating articles

1. Choose the supplier under "Articles > Suppliers/articles"
1. Click the supplier's name and then "Articles", or directly "articles" in the corresponding row
1. Click "New article"
1. See "Editing articles" for more information

![New article](/uploads-de/admin-suppliers-neuer-artikel.png)

If the window isn't high enough, scroll down to the other fields.

> If you click the dark area outside the form, this has the same effect as clicking "Close", and all changes are lost.
{.is-warning}

> If you want to create a similar article, click *Copy* next to an existing one. All details including the units are copied, and you only have to change the name.
{.is-success}

## Editing articles

1. Choose the supplier under "Articles > Suppliers/articles"
1. Click the supplier's name and then "Articles", or directly "articles" in the corresponding row
1. Click "Edit" in the row of the article

![Editing an article](/uploads-de/admin-suppliers-prod-artikel-bearbeiten.png)

In the list, *Unit* is what the members order, and *Sup. unit* is what you order from the supplier. The net price applies to the supplier unit, so in this case to the crate.

With *Edit all*, you can change all articles of the supplier at once.

## Updating articles

Details of articles such as price, name or amount can change over time. This section describes how to make these changes, and how they affect orders that are already closed or still open.

| Order | What happens when you change an article |
| --- | --- |
| **open** | The name, units, price and all other details also change in the order. |
| **closed or settled** | Nothing. The order keeps the details that the article had when the order was closed. |

> Inform the members if you change units or prices while an order is open. They may already have entered their amounts.
{.is-warning}

If a price in a closed order is no longer correct, you can change it [when settling the order](/en/documentation/admin/orders#adjusting-article-details).

This is how to proceed:

- **Editing articles**: individually with *Edit*, or all of them with *Edit all*.

- **Removing an existing article from an open order (no longer available)**: *either*
     1. first edit the open order under *Orders > Order management > order ... Edit*, untick the article there and then click *Update Order*. If the article has already been ordered, a warning is displayed. Choose *Ignore warnings* and click *Update Order* again. This deletes the ordergroups' orders for this article! Only then edit the article under *Articles > Suppliers/articles > supplier > Articles* and mark it as unavailable. If you do this the other way round, the article no longer shows up when you edit the open order, so you can't remove it, although it is still there when ordering. *Or:*
     2. first view the open order under *Orders > Order management > order ... Show* to check whether the article has already been ordered and by whom, in case you want to inform the ordergroups affected. Then edit the article under *Articles > Suppliers/articles > supplier > Articles* and mark it as unavailable. Edit the open order under *Orders > Order management > order ... Edit* and then click *Update Order*. If the article has already been ordered, a warning is displayed. Choose *Ignore warnings* and click *Update Order* again. This deletes the ordergroups' orders for this article!

- **Adding a new article to an open order:** Create the new article under *Articles > Suppliers/articles > supplier > Articles*. Then edit the open order under *Orders > Order management > order ... Edit*, tick the new article and finally click *Update Order*.

- **Uploading an updated list**: see [Importing articles](#importing-articles).

- **Synchronising articles** that are maintained in another Foodsoft: see [Sharing suppliers with other foodcoops](/en/documentation/admin/shared-suppliers).

## Importing articles

*Articles \> Suppliers/articles \> articles \> Upload articles*

You can upload spreadsheets in .xlsx, .xls, .ods or .csv format. Only the first sheet is imported, and the columns must be in the right order.

> Spreadsheets from Foodsoft 4 have different columns and can no longer be uploaded. [Export](#exporting-articles) the articles again.
{.is-warning}

![Page for uploading articles](/uploads-de/admin-suppliers-artikel-hochladen.png)

### Preparing the spreadsheet

The easiest way is to first create one article with the right units in Foodsoft, [export](#exporting-articles) the list and use this file as a template. The row of this article shows you how to fill in the others.

You can also rearrange the supplier's price list:

1. Open the price list in a spreadsheet program (Excel, LibreOffice or OpenOffice)
2. Select the first row (click row number 1 on the left edge) and insert a row with Ctrl+Plus
3. On the upload page, copy the heading row of the sample table and paste it into the empty first row as unformatted text with Ctrl+Alt+V (Excel) or Ctrl+Shift+V (LibreOffice/OpenOffice)
4. Rearrange the columns of the price list so that they match the heading row. To do this, select the contents of a column from the second row on and drag them to the right position with Ctrl+Alt.
5. Enter the units (see below)
6. Save the spreadsheet and upload it to Foodsoft

The first row is always skipped when uploading.

### Columns

| Column | Contents |
| --- | --- |
| **A: avail.** | `Yes` if the article is available. Only applies to new articles; for existing ones, the availability stays the same. |
| **B: Order number** | Foodsoft uses it to recognise existing articles. |
| **C: Name** | Rows without a name are skipped. |
| **D: Orderable from supplier in (unit)** | Name of the [unit](/en/documentation/admin/article-units), e.g. `Crate` |
| **E: Custom unit** | your own text instead of column D. Only fill in one of the two columns. |
| **F: Contents** | e.g. `6 Bottle, 1 litre` for 6 bottles with 1 litre each |
| **G: Minimum order quantity** | can be left empty |
| **H: Billed by (unit)** | Name of the unit, can be left empty |
| **I: Orderable for members in (amount)** | the step in which the members order, e.g. `1` or `0.5`. Must not be empty. |
| **J: Orderable for members in (unit)** | Name of the unit, can be left empty |
| **K: Net price** | |
| **L: per (price unit)** | Name of the unit that the price refers to. May only be empty for custom units. |
| **M: VAT** | Percentage without `%`. If empty, the value from the configuration applies. |
| **N: Deposit** | |
| **O: Note** | |
| **P: Category** | is compared with the names and keywords of your [categories](#import-names) |
| **Q: Origin** | |
| **R: Producer** | |
| **S** | Internal number of the article. It is only in exported files. Leave it unchanged. |

> You have to write **units** exactly as they are called in Foodsoft, and in the language that you have set in your profile: `kilogram`, not `kg`. If Foodsoft doesn't know a unit, it displays a message with the unit and the article, and nothing is imported.
{.is-warning}

> **Decimal numbers:** Use a full stop in columns F, G and I, i.e. `0.5` and not `0,5`. For prices and deposits, both work.
{.is-warning}

Order numbers that you assign yourself can be 1001, 1002 …, for example. On the list for the supplier, they are next to the amount, and large numbers aren't confused with it so easily.

### Uploading and checking

After you have uploaded the file, Foodsoft shows you new and changed articles. For changed ones, you also see the old values. You can still adapt everything here. Nothing is saved until you click *Synchronise all*.

You can tick these options when uploading:

- **Delete unavailable articles.**: deletes existing articles that don't have `Yes` in column A.
- **Delete articles not in uploaded file.**: for complete new price lists. Articles without an order number are kept.
- **Re-enable the migration of article units.**: see [Migrating old articles](/en/documentation/admin/article-units#migrating-old-articles).

> If only the category of an article has changed, Foodsoft doesn't notice this. Change it in the article itself.
{.is-info}

## Exporting articles

*Articles \> Suppliers/articles \> articles \> Download articles*

All articles of the supplier are saved to a [text file in CSV format](/en/documentation/admin/lists). You can edit it with a spreadsheet program such as Excel or Calc (LibreOffice) and import it again. This also works with a different supplier or in the Foodsoft of another foodcoop. There, however, the articles are only recognised by their order number.

> If several foodcoops use the same articles, you can also [share](/en/documentation/admin/shared-suppliers) them permanently.
{.is-success}

## Deleting articles

> It is better to mark articles that are unavailable for the season or for a while as unavailable than to delete them. You can then make them available again at any time.
{.is-info}

> Articles can't be deleted while they are part of an open order.
{.is-warning}

Closed or settled orders keep the displayed details of the article, such as name, unit and price, even if the article is deleted.

### Deleting all articles of a supplier

Increase the number of displayed articles so that all of them are displayed, choose "Select all" at the end of the list, and then "Delete article" to the right of it.

> Only the articles that are visible in the current view are selected and deleted.
{.is-warning}

# Categories

Categories allow you to group articles. When ordering, there is a heading for each category, followed by the articles of this category. Categories are global, i.e. every category is valid and available for all suppliers.

At first, a new Foodsoft instance only has the category "other". You can rename it, e.g. to "Miscellaneous". You have to create other categories for your foodcoop yourselves.

## Examples

### Example: vegetable supplier

Categories
- Vegetables
- Juices
- Oils
- Vinegar
- Preserves
- Plants
- Fruit

The order list then looks like this, for example (displayed categories: preserves, vinegar and vegetables):

![Order with categories](/uploads-de/admin-suppliers-bestellung-kategorien.png)

### Example: wine supplier
- Red wine
- White wine
- Sparkling wine and prosecco

Since the names of the wines often don't show whether they are white or red, the category makes this clear:

- **Red wine**
   - Zweigelt
   - St. Laurent
- **White wine**
   - Gemischter Satz
   - Muscat
- **Sparkling wine and prosecco**
   - Riesling
   - Zweigelt rosé

## Viewing categories

Articles > Categories

## Creating a new category

Articles > Categories > Add new category

### Name
A concise name for the category that is as self-explanatory as possible.

> When ordering, the articles are grouped by category and sorted alphabetically within each category.
>
> The categories are also sorted alphabetically.
{.is-info}

> Tip: To display the categories in a certain order when ordering, e.g. with fresh produce at the top, add a prefix to the category names.
>
> Example:
>
> (a) Fruit vegetables
>
> (a) Root vegetables
>
> (c) Eggs
>
> (m) Cereal products
>
> etc.
{.is-info}

### Import names

You can use this optional field either to describe the category (this is only displayed in the list of categories, not when ordering), or as a comma-separated list of keywords for the [import from CSV/Excel lists](/en/documentation/admin/suppliers#importing-articles), so that new articles are automatically assigned to certain categories.

> The contents of the "Category" column in the CSV file are compared with both the category names and the keywords from this field. If the category in the CSV file is part of a category name or exactly matches a keyword (regardless of upper and lower case), the category that matches most closely is preselected.
>
> You can still change the category of the article manually on the page that follows, or have to choose one if no match was found.
{.is-info}

> Example:
>
> Category "(a) Fruit vegetables"
>
> Import names "Courgettes, Tomatoes, Peppers"
>
> -> Articles with the category "Peppers" or "Fruit" in the CSV file are assigned to the category "(a) Fruit vegetables", but articles with the category "Peppers green" or "Various fruit vegetables" aren't.
>
> Import names "Courgettes, Tomatoes, Peppers green"
>
> -> Articles with the category "Peppers green" in the CSV file are assigned to the category "(a) Fruit vegetables", but articles with the category "Peppers" aren't.
{.is-info}

> This field can have at most 255 characters.
{.is-warning}

## Editing a category

Here you can change the name and the import names of a category. Internally, articles and categories are linked by an ID (a unique number that Foodsoft automatically assigns to every new category), so the links are kept even if you change the name of the category.

## Deleting a category

> You can't delete a category while articles are assigned to it. An error message is displayed in this case.
>
> You first have to find the articles concerned and either delete them or assign them to other categories. After that, you can delete the category.
{.is-warning}
