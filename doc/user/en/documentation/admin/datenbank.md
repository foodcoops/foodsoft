---
title: Database - phpMyAdmin
description: Which hidden features access to the Foodsoft database offers
---

# Database access via phpMyAdmin

> With the tool phpMyAdmin, you can easily access the database of your Foodsoft instance in the browser, and read or change data.
{.is-success}

> For some hidden features that don't have a menu in the Foodsoft user interface yet, this is the only way to activate them.
In other cases, it can simply be much more practical than, for example, editing or looking up a lot of data by hand in the Foodsoft user interface.
{.is-info}

> For many purposes, you don't need any special knowledge of SQL.
{.is-success}

> But be extremely careful, because you can destroy your Foodsoft instance or break a lot in it with this tool!
So use phpMyAdmin with caution.
{.is-warning}

> First, you have to ask the host of your Foodsoft instance for access to your Foodsoft database.
After that, you can open phpMyAdmin in the browser (the address depends on the installation).
{.is-info}

# Introduction to phpMyAdmin
## Navigation

In the sidebar on the left, you see the Foodsoft instances you have access to.

![Databases in the sidebar](/grafik.png)

A number of tables is stored for each Foodsoft instance:

![Tables of a database](/db-tabellen.png)

Each table contains a number of records, for example all articles from all suppliers.

![Records in a table](/db-datensaetze.png)

## Editing records

To edit a value in a record, simply double-click the value:

![Editing a value directly in the table](/db-inline.png)

However, it can be tedious to edit values with several lines "inline". Click "Edit" on the left for this. On the next page, you can edit the values in a larger field.

![Editing a record](/db-bearbeiten.png)

After that, you still have to save the changes to the record by clicking "Go" at the bottom:

![Saving a record](/db-speichern.png)

Or simply click Back in the browser or Browse in the bar at the top to cancel editing.

> Don't change the `id` of a record: other records refer to it by this ID, and two records in a table mustn't have the same `id`.
{.is-warning}

## Other functions

If you have the necessary knowledge, you can also use SQL commands and many other functions. But you don't need these for the following instructions.

# Custom fields

With this feature, you can create additional fields for
- Users
- Ordergroups
- Workgroups
- Suppliers (saving doesn't work)
- Invoices

in which data can then be entered in the user interface.

> The custom fields aren't listed on the pages for viewing, but only on the pages for editing and creating.
{.is-danger}

Custom fields are displayed together with the standard fields:

![Custom field of an ordergroup](/cf-bestellgruppe.drawio.png)

> Custom fields for suppliers are displayed, but what you enter isn't saved: [Issue 952](https://github.com/foodcoops/foodsoft/issues/952)
{.is-danger}

## Configuring fields

### Opening the settings table

The configuration of the custom fields is stored in a single record in the table `settings`.

![The settings table](/db-settings.png)

### Finding the record for custom fields

Set the number of rows to the maximum and enter `.custom` in "Filter rows". A record with `var` = `foodcoop.<name>.custom_fields` should then appear. If nothing appears, try going to page 2, 3 ... until it does. If it doesn't exist, you have to create a new record.

![Finding the custom fields](/db-customfields.png)

### Editing

Click **Edit** and change the value under value. Example:

![Editing the custom fields](/db-cf-bearbeiten.png)

### Syntax: fields for different objects

This is how you can configure any number of fields each for users, ordergroups, workgroups, suppliers and invoices.

```
--- !ruby/hash:ActiveSupport::HashWithIndifferentAccess
user:
  - name: user_field
    label: User field
ordergroup:
  - name: ordergroup_field
    label: Ordergroup field
workgroup:
  - name: workgroup_field
    label: Workgroup field
supplier:
  - name: supplier_field
    label: Supplier field
invoice:
  - name: invoice_field
    label: Invoice field
```

### Syntax: further options

There are other helpful options for fields:

```
--- !ruby/hash:ActiveSupport::HashWithIndifferentAccess
user:
  - name: test_field
    label: Test field
    hint: A hint that is displayed below the input field.
    placeholder: 'Hint inside the input field'
  - name: text_field
    label: Text field
    as: text
  - name: password_field
    label: Password field
    as: password
  - name: float_number_field
    label: Decimal number
    as: float
  - name: date_field
    label: Date field
    as: date
    html5: true
```

This is what it looks like:

![Examples of custom fields](/cf-beispiel.png)

> You can find a list of possible options [here](https://github.com/heartcombo/simple_form#available-input-types-and-defaults-for-each-column-type), but not all of these data types work without further effort (e.g. what you enter isn't saved).
The data types listed above have been tested successfully.
{.is-info}

## Activating the collective deduction of membership fees

```
--- !ruby/hash:ActiveSupport::HashWithIndifferentAccess
ordergroup:
  - name: membership_fee
    label: Membership fee
    hint: Enter as a negative number (e.g. -4 or -4,5 or -4.5)
    financial_transaction_source: true
```

Because of the last line, the following button appears on the page `Add new transactions`:

![Button for adding all ordergroups with their membership fee](/mb-hinzufuegen.png)

> It adds the ordergroups and directly inserts the value stored as the membership fee of each of them as the amount.
{.is-success}

> As a positive amount is credited to the ordergroup, you have to enter a negative number in this field to collect membership fees. As this is counterintuitive, it is advisable to point it out with a hint.
{.is-warning}

> This way, you can set the membership fee for each ordergroup individually - e.g. depending on how many people are in an ordergroup, or on their income.
{.is-success}

> You can also define several custom fields as financial_transaction_source. Several of these buttons ("Add all ordergroups with ...") then appear next to each other.
{.is-success}

So the recommended procedure for managing membership fees with Foodsoft is:
1. Configure the membership fee field
2. Think about the amount of the membership fee or how to calculate it, and about the period it covers
3. Enter the membership fee for each ordergroup (please note that this is only possible in the administration, so not all ordergroups can do it themselves)
4. [Set up a financial transaction class and type for the membership fee](/en/documentation/admin/finances/accounts) (you can also do this earlier)
5. Ordergroups top up their membership fee (like order credit), so they can pay as far in advance as they like or only for the next collection
6. A member collects the membership fee, e.g. every month/quarter. It may happen that the "membership fee credit" of ordergroups becomes negative, and they have to be reminded to pay again.

# Examples of database operations
## Finding invoices without an attachment

Foodcoops with digital bookkeeping (i.e. all invoices are stored digitally in Foodsoft) were looking for a way to find out which invoices have no attachment, e.g. because someone forgot to upload it when creating the invoice. In Foodsoft, you would have to click each invoice individually, because the list of invoices doesn't show whether there is an attachment.

With access to the database (phpMyAdmin), you can find this out with an SQL query.

To do this, choose your Foodsoft from the list of databases and then click the SQL tab:
![The SQL tab](/sql-reiter.png)

Copy the following SQL query and paste it:

```
SELECT i.id, i.number, i.date, i.paid_on, i.amount
FROM   `invoices` i LEFT OUTER JOIN `active_storage_attachments` a
       ON i.id = a.record_id AND a.record_type = 'Invoice'
WHERE  a.record_id IS NULL
ORDER  BY i.id DESC;
```

To save the query in phpMyAdmin, give it a name:
![Saving an SQL query](/sql-abfrage-speichern.png)

Click the button **Go** to run the query.

The invoices without an attachment are then listed (most recently created first).

To find an invoice in Foodsoft, open any invoice there and replace the number after the last `/` with the corresponding `id`, e.g.:
`.../your-foodcoop/finance/invoices/123`

## Deactivating financial links of transactions and invoices

Ideally, every Foodsoft transaction should be linked to another transaction, e.g. a credit top-up to the bank transaction, or a deduction for an order to a foodcoop transaction. If this wasn't done from the beginning, there are many transactions that aren't linked. The selection lists for creating a financial link display all those that nothing is assigned to, and these are often very, very many. So that the old ones are no longer displayed, you can change the financial link ID of older transactions from NULL to -1:

```
UPDATE `financial_transactions` 
SET `financial_link_id`=-1 
WHERE `financial_link_id` IS NULL 
AND `note` LIKE 'Order:%';
```

This sets the financial link IDs to -1 for all settled orders that aren't linked yet, for example - in earlier versions of Foodsoft, the transactions for settling orders weren't linked with a financial link yet. The notes of these transactions start with `Order:` if Foodsoft was used in English when the orders were settled.

```
UPDATE `invoices` 
SET `financial_link_id`=-1 
WHERE `financial_link_id` IS NULL 
AND `id`<= 1782;
```

This sets the financial link ID to -1 for all invoices without a financial link with an ID <= 1782. These invoices then no longer show up when you add an invoice to a financial link.

## Deleting financial transactions

This deletes transactions that were created temporarily because the automatic import of the bank data didn't work for a while from 2025-09-15 on. In the example, the text `Import currently not possible ...` was used consistently as the note of the transactions. The `%` is a placeholder for any text. For testing, replace `DELETE` in the first line with `SELECT *`.

```
DELETE FROM `financial_transactions` 
WHERE note LIKE 'Import currently not possible%' 
AND created_on > '2025-09-15' 
AND financial_link_id IS NULL;
```

> Transactions deleted by mistake can't easily be restored - it is best to back up (export) the table beforehand. It is safer to delete the transactions individually in Foodsoft, because they aren't really deleted then: only a reverse transaction is created.
{.is-warning}

> This doesn't automatically update the account balances of the ordergroups concerned (and thus their available credit), because these are stored as a calculated value in `groups/account_balance` and only updated when a new transaction is created. So a simple solution is to create transactions with the amount 0 for all ordergroups (or all those concerned) at once. The account balances are then recalculated from all transactions ever made. After that, you can delete these €0 transactions again.
{.is-warning}

## Removing unused stock articles
"Delete" all stock articles whose quantity in stock is 0:

```
UPDATE `articles` 
SET `deleted_at` = '2025-08-12 11:00:00' 
WHERE type="StockArticle"  
AND quantity=0 
AND deleted_at IS NULL;
```
The articles aren't deleted. Only a date is entered in the field *deleted_at*, so that the articles no longer show up in Foodsoft. If you enter NULL again instead of the date, the article is visible again. The same happens when you delete an article in Foodsoft: it is still in the database.

## Changing the status of orders

Meaning of the field *state* in the table *orders*:
- `open`: people can order
- `finished`: people can no longer order, but the order hasn't been settled yet
- `received`: the same, but the order has been received
- `closed`: the order has been settled

> Please note that the names in the database differ from those in the Foodsoft user interface: an order that is *closed* in Foodsoft is `finished` in the database, and an order that is *settled* in Foodsoft is `closed` in the database.
{.is-warning}

> If you change the status of an order in the database, the actions that take place in Foodsoft when it changes aren't carried out or undone. For example: if an order that has already been closed and sent to the supplier is opened again and then closed again, it also contains what has already been ordered from the supplier; if the status is changed from `open` to `finished` in the database, the order isn't sent automatically; if an order has already been settled, the corresponding financial transactions aren't automatically undone when the status is changed from `closed` to `finished` (you have to do this by hand if you want it); if the status of an order is changed from `finished` to `closed`, the corresponding financial transactions aren't carried out, unlike when settling in Foodsoft.
{.is-warning}

Example: change the status of the orders up to ID 999 from *closed* to *settled* (without carrying out the corresponding transactions):
```
UPDATE `orders` 
SET state = 'closed' 
WHERE id <= 999; 
```

Example: change the status of the orders with certain IDs from *settled* back to *closed* (without undoing the corresponding transactions):
```
UPDATE `orders` 
SET state = 'finished' 
WHERE id IN (1775, 1781, 1801, 1811, 1805, 1816, 1821, 1828, 1825, 1832); 
```
