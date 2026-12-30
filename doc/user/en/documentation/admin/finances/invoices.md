---
title: Invoices
description: >-
  Storing suppliers' invoices digitally, linking them to orders and marking
  them as paid
---

With the "Invoice" function, you can transfer producers' invoices to Foodsoft (creating a digital copy of the invoice, so to speak) and link them to the corresponding deliveries and orders. This allows you to
- collect the invoice data digitally in Foodsoft and look it up at any time (instead of or in addition to a folder of paper invoices)
- compare whether the amount deducted from the ordergroups' accounts is the same as the amount of the invoice - the only way to balance the books exactly;
- divide the processing of invoices between different people, into the steps *entering invoice data* and *paying the invoice*.

The producers' invoices can be on paper or digital, as a PDF or JPG. In Foodsoft, invoices first show up in the list of *unpaid invoices*. They are marked as paid as soon as there is a corresponding outgoing payment on the foodcoop's bank account, if the [bank account is linked to Foodsoft](/en/documentation/admin/finances/bank-accounts). This makes it possible for several people in the foodcoop to prepare invoices, so that a person with access to the bank account, for example, has less work paying them. At the same time, everyone involved (permission *Finances*) can see in Foodsoft at any time which invoices still have to be paid.

> With a suitable [bank connection](/en/documentation/admin/finances/bank-accounts), you can also pay invoices directly from Foodsoft, see [Paying invoices](#paying-invoices).
{.is-info}

# Permissions needed

With the permission **Invoices**, users can
- create invoices and
- see all invoices, but
- only edit the invoices they created themselves, as long as the invoice hasn't been paid yet

With the permission **Finances**, users can
- edit all invoices, no matter who created them
- edit invoices even if they have already been paid.

# Creating an invoice

You can create a new invoice under
- *Finances \> Invoices \> Create new invoice*
- *Finances \> Settle orders \> choose the order \> create new invoice*
- *Order management \> choose a closed order \> Add invoice*
- *Articles \> supplier \> order \> Add invoice*
- *Articles \> supplier \> Recent deliveries \> Add invoice*
- *Articles \> Stock \> New delivery ... > Add invoice*

> Recommendation: invoices on paper are easier to enter with a smartphone or tablet with a camera. Once you have entered an invoice date, you can stop at any time, save the unfinished invoice and continue on another device. It is important that you enter the date of the invoice (or at least the current date) under **Invoice date** before saving, because otherwise the invoice is hard to find.
{.is-info}

Here is an example of an invoice in Foodsoft. The fields are described in detail below.

![Example of an invoice in Foodsoft](/uploads-en/admin-finances-invoices-rechnung-beispiel-fs.png)

Enter the following in the new invoice:

## Supplier

Choose the supplier.

> If the list of suppliers is quite long, you can type the first letter of the supplier to find it more quickly.
{.is-info}

## Linking orders and deliveries to the invoice

In the fields **Stock delivery** and **Order**, you should choose the stock deliveries and/or orders for which the invoice was issued. This makes it clear whether the supplier has issued an invoice for a delivery/order, and the invoice amount can be compared with the credit deducted from the members (or with the value of the goods added to the stock). This is the only real way to check that the foodcoop doesn't make a loss, but also no unwanted profit - so this step is very important.

![Choosing orders and deliveries](/uploads-en/admin-finances-invoices-rechnung-bestellung-lieferung.png){width=400}

- **[Stock delivery](/en/documentation/admin/storage)**: **leave this empty for an invoice for an order**. If [stock articles](/en/documentation/admin/storage) from this producer were added with the function *Articles > Stock > New delivery* and haven't been assigned to an invoice yet, you can choose them here. You can choose several deliveries for one joint invoice.
- **[Order](/en/documentation/admin/orders)**: if there are closed orders from this producer that haven't been settled yet and haven't been assigned to an invoice yet, you can choose them here. You can choose several orders for one joint invoice.

> The **amount** displayed for orders and deliveries is the gross amount (including VAT and deposit)
{.is-info}

> The **date** displayed for orders and stock deliveries is the one on which the order ended (not the delivery or pickup date\!)
{.is-info}

> You can choose several orders and/or stock deliveries if the supplier issued one joint invoice for them.
{.is-info}

> **At most 25** unassigned **orders** or stock deliveries(?) are displayed **to choose from**. If you don't see older orders in the list, start by creating invoices for newer orders. Once these have been assigned, there is room in the list again, and the older ones "move up".
{.is-warning}

> An order or stock delivery can **only be assigned to one invoice**: once an order or delivery has been assigned to an invoice, it can no longer be chosen for other invoices. So if an invoice has already been created and orders and/or stock deliveries have been assigned to it, make sure to find it (see Invoice date) and edit it, instead of creating it again. If an order or delivery was assigned to the wrong invoice by mistake, you can edit that invoice and remove the order or delivery there. After that, you should be able to choose it for the right invoice.
{.is-warning}

> An order that has already been **settled** can be assigned to an invoice too. But we recommend creating the invoice first, comparing it with the order, and only then settling the order.
{.is-success}

> If an order contains a **restocking order** in addition to the foodcoop members' orders, and these stock articles are then added to the stock with a delivery, and both the order and the delivery are correctly assigned to the invoice, they would be counted twice in the invoice balance - see [Stock](/en/documentation/admin/storage). This proposed change to Foodsoft should fix this: https://github.com/foodcoops/foodsoft/pull/1075
{.is-danger}

## Number

Copy the invoice number from the invoice. Foodsoft (or the person in the foodcoop who pays the invoices manually in the online banking) enters the invoice number as the payment reference of the bank transfer. Both Foodsoft and the supplier use it to identify the invoice.

> The field *Number* is a text field and can contain letters and spaces as well as numbers.
{.is-success}

> The *payment reference* field in bank transfers, which is filled with the invoice number in automated transfers, only allows upper and lower case letters, the characters `, & - / + * $ %`, `ÄÖÜß` and the digits `0-9`, but no other special characters (such as `# ; _ €`). If the invoice number contains characters that aren't allowed, the bank's app may refuse the transfer when you pay the invoice.
{.is-warning}

> If there is no invoice number on the invoice, make one up that is unique for this supplier, e.g. from the date: `20210527`, `2021-05-27`, `270521` or `27.5.2021`. Unlike in the field *Invoice date*, the date format doesn't matter here, because the invoice number is just a text field and Foodsoft doesn't interpret it as a date.
{.is-info}

> If the supplier needs a certain **payment reference**, e.g. for **payment in advance**, enter it as the invoice number.
{.is-info}

> If the invoice is paid by **direct debit**, enter the payment reference of the transaction as the invoice number after the amount has been debited from the foodcoop's bank account (afterwards, if necessary), so that the transaction is assigned to the invoice and the invoice is marked as paid.
{.is-info}

## Invoice date

Copy it from the invoice. If you don't know it, enter the date of the delivery (you can find it out from the selected order, for example) or the current date.

There are two ways to enter the date:

![Entering the invoice date](/uploads-en/admin-finances-invoices-date.png)

1. With the **calendar**: click the field. A calendar appears, with the current date highlighted in yellow. Click the date you want, which then turns blue and appears in the field. This is often difficult on mobile devices because of the small display.
1. **By typing it in the text field in exactly this format**: `2021-09-30` (i.e. first the year with 4 digits, hyphen, then the month with two digits and a leading zero if necessary, hyphen, and finally the day with two digits and a leading zero if necessary).

> If you enter the date in the wrong format, Foodsoft misinterprets the date and especially the year. The invoice then seems to have disappeared, because the invoices are sorted by date (newest first). Entering `30.9.2021`, for example, results in `36-03-13`, i.e. 13 March of the year 36 AD, and the invoice ends up at the very end of the list.
{.is-warning}

> If you leave this field empty, the invoice also appears at the very end of the list of invoices, instead of at the beginning, where new invoices usually are.
{.is-warning}

## Paid on

### Invoice not paid yet

**Leave this empty** if the invoice hasn't been paid yet. The invoice shows up in the list "Unpaid invoices" in Foodsoft. The person in your foodcoop who has access to the bank account and pays the invoices then knows that this invoice has to be paid. If the foodcoop's bank account is linked to Foodsoft, Foodsoft automatically enters the date of the outgoing payment here, and the invoice is thus marked as paid.

### Invoice already paid

If the invoice has already been paid, enter the date on which this was done. The invoice then does **not** show up under "Unpaid invoices". The person in your foodcoop who has access to the bank account and pays the invoices then knows that this invoice no longer has to be paid.

## Amount

Copy the invoice amount (including [VAT](/en/documentation/admin/finances/value-added-tax)) from the invoice. You can use a comma or a full stop as the decimal separator, i.e. either `1257,87` or `1257.87` for an invoice total of €1,257.87. The amount is then displayed with a full stop as the decimal separator.

## Deposit charged

Leave this empty if a deposit is already included in the articles in Foodsoft, because orders and deliveries aren't adjusted for deposit. If the deposit in Foodsoft and on the producer's invoice differ, you can enter the difference here:
- `total deposit producer` - `total deposit Foodsoft`.

### Examples

For 3 bottles and a deposit of 50 cents per bottle:
- Foodsoft article includes a deposit of 50 cents per bottle, producer also charges 50 cents per bottle, difference = 3 \* 0.50 - 3 \* 0.50 = **€0**
- Foodsoft article includes a deposit of 50 cents per bottle, producer only charges 10 cents per bottle, difference = 3 \* 0.10 - 3 \* 0.50 = 3 \* (0.10-0.50) = **-€1.20**
- Foodsoft article includes a deposit of 50 cents per bottle, producer charges no deposit, difference = 0 - 3 \* 0.50 = **-€1.50**
- Foodsoft article includes no deposit, producer charges 50 cents per bottle, difference = 3 \* 0.50 - 0 = **+€1.50**

> For general information about deposits, see [Deposit](/en/documentation/admin/finances/deposits)
{.is-info}

## Deposit returned

Enter the producer's gross deposit refund (including VAT) **as a positive value**, as stated on the invoice, if it is included in the final amount of the invoice.

> Some suppliers state the net amount of the deposit refund. In this case, you still have to add the VAT.
{.is-warning}

> You can also use this for other credits (e.g. cash discounts) that aren't included in the Foodsoft orders.
{.is-info}

## Attachment

Upload a photo of the paper invoice (JPEG or PNG) or a PDF file. You can choose several files, e.g. if the invoice has several pages.

When you edit the invoice, you see the existing attachments. You can add more or delete individual ones.

> On smartphones or tablets, you can often choose the camera of the device directly, take a photo of the invoice and upload it.
{.is-info}

## Note

You can enter any text here as a comment on the invoice. This text is displayed (in brackets) in the list of unpaid invoices.

We recommend commenting on the status of the invoice here (*"can be paid"*, or *"still waiting for the order to be adjusted to the delivery"*), and documenting and explaining any differences between order and invoice (suggestion: *"Difference of X.XX euros in favour of/at the expense of the foodcoop because of ..."*).

> You can leave the field empty at first and edit it later.
{.is-info}

## Creating the invoice

After you click *Create Invoice*, a summary of everything you entered is displayed. Check the invoice date again: this is your last chance to correct it before the invoice "disappears" in the list of invoices because of a wrong date. The meaning of the other data displayed is explained below under *Checking an invoice*.

# Special cases

## Transport costs

If transport costs are listed separately on the invoice, they can be added to the order, so that each ordergroup also pays its share of the transport costs. See [Orders > transport costs](/en/documentation/admin/orders#adding-transport-costs).

## Different amount
If the amount to be paid differs from the one on the invoice, enter this different amount under *Amount*. This can happen, for example, if the supplier made a mistake in the invoice and there is a credit note in addition to the invoice. In this case, both the invoice and the credit note should be uploaded as attachments to the invoice.

## Several invoices for one order
If several invoices are issued for one order, it makes sense to create only one joint invoice in Foodsoft.
- Under *Number*, enter all the numbers of the individual invoices (e.g. `20210045, 20210046`),
- under *Amount*, the sum of the invoices,
- under *Attachment*, the files of all the individual invoices

## Payment by direct debit (SEPA)

Some suppliers collect their invoice amounts from the foodcoop's bank account themselves by direct debit. You should create invoices in Foodsoft for these payments too. In the *Note*, you can mention that these invoices shouldn't be paid by bank transfer, because they are paid automatically. The *Number* in Foodsoft has to be adapted to the payment reference of the direct debit, so that a financial link between the transaction and the invoice is created and the invoice is marked as paid (see [Linking a bank account to Foodsoft](/en/documentation/admin/finances/bank-accounts)).

> You can create the invoice in Foodsoft before or after the amount has been debited from the bank account. Often, invoice data such as the amount and invoice number are only known after that. You can still create the invoice beforehand with preliminary data, and adjust it after the debit. After the first debit, you may have to adapt the supplier's IBAN in Foodsoft to the IBAN of the transaction.
{.is-info}

# Viewing and editing an invoice

## Viewing an invoice
To view an invoice that has already been created:
- *Finances \> Invoices*: the invoices are sorted by invoice date, starting with the most recent ones. You should find the invoice here even if it has already been marked as paid (= date entered under "Paid on").

> If a wrong date in the past was entered, the invoice may be very far back in the list. The next section describes how to find it again in this case to correct the date.
{.is-warning}

- *Finances \> Overview \> Unpaid invoices*: the invoice only shows up here if no date was entered under "Paid on", regardless of whether the invoice has really been paid\!

You can view the details of an invoice with the link in the first column with the invoice number ("invoice view").

## Finding and restoring a lost invoice

If an invoice that has already been created doesn't show up in the list of invoices where it should be, there are the following ways to find it again:

1. Go to the last page of the list of invoices with the button `>>`. You should find it there if no date was entered in the invoice, or a wrong date with a year before the first correctly created invoice.
1. Go to *Finances \> Overview \> Unpaid invoices*, where you find the invoice if it hasn't been paid yet (i.e. if no date has been entered under *Paid on*). Sometimes people enter the invoice date under "Paid on" by mistake and leave the invoice date empty. Then the invoice doesn't show up among the unpaid ones either, although it hasn't been paid at all.
1. If the invoice has already been linked to an order: go to the order under *Finances > Settle orders* (permission required) and click *Invoice > Edit invoice*.
1. [Export the list of invoices to a file with the *CSV* button](/en/documentation/admin/lists), and search for the invoice in this file. For example, you can use a filter in a spreadsheet program, as described under the link, to display only the invoices of one supplier.

> When you have found the invoice, please enter the right date, and make sure that the date format is correct, as described above under *Creating an invoice*.
{.is-info}

## Editing an invoice

To edit an invoice that has already been created, view it as described above and then choose "Edit". You can also go to *Finances \> Settle orders \> choose the order \> Edit invoice*.

> Users without the permission *Finances* can only edit invoices that they created themselves and that haven't been paid yet.
{.is-warning}

# Checking an invoice

## Detailed view of an invoice

![Detailed view of an invoice](/uploads-en/admin-finances-invoices-anzeigen.png)

In the detailed view, right after creating the invoice or with *Finances > Invoices > click the number or invoice date*, you can see the following details:
- **Amount adjusted for deposit** = invoice amount - deposit charged + deposit returned
- **Total sum** = gross sum of the orders and stock deliveries (including deposit and VAT, i.e. not adjusted for deposit\!). New since 2021-01: including transport costs (displayed as an additional plus amount next to the order; for how to add transport costs, see [Orders](/en/documentation/admin/orders#adding-transport-costs); for an example of how they are displayed, see below).

> **Amount adjusted for deposit** and **Total sum** should match.
{.is-warning}

If they don't, this means:
- **Amount adjusted for deposit** greater than **Total sum**: the supplier charges more than is deducted from the foodcoop members' credit. The foodcoop makes a loss.
- **Amount adjusted for deposit** less than **Total sum**: the supplier charges less than is deducted from the foodcoop members' credit. The foodcoop makes a "profit".

> Stock deliveries are correctly included in **Total sum**, which wasn't the case in older versions of Foodsoft.
{.is-info}

> If the orders contain restocking orders for the [stock](/en/documentation/admin/storage), these are also added to **Total sum**. If you then create a corresponding stock delivery for these articles and enter it in the invoice, the stock articles are counted twice in **Total sum**. This proposed change to Foodsoft should fix this: https://github.com/foodcoops/foodsoft/pull/1075
{.is-danger}

## Unpaid invoices
You can open the page *Unpaid invoices* from *Finances > Overview* or *Finances > Invoices*. It lists all unpaid invoices (no date entered under *Paid on*), grouped by producer:

![Unpaid invoices](/uploads-en/admin-finances-order-transportkosten-unbezahlte-rechnungen.png)

* Invoice date, invoice number, invoice amount, foodcoop profit
* IBAN, if stored for the [supplier](/en/documentation/admin/suppliers)
* Payment reference: the invoice number, or a list of the invoice numbers separated by commas if several unpaid invoices are listed for the same supplier
* Total sum: the invoice amount, or the sum of the invoice amounts if several unpaid invoices are listed for the same supplier.

> **Payment reference and total sum** are intended for paying several invoices together in a single transfer, see *Paying invoices*.
{.is-info}

> **Foodcoop profit** is the difference between the income from the members for their orders and the expenses for the invoice. Plus amounts mean a profit for the foodcoop and are green, minus amounts mean a loss and are red. If no difference is displayed, the amounts match exactly (the difference is zero).
{.is-info}

> If the orders contain restocking orders for the [stock](/en/documentation/admin/storage), these are also added to the income from the members for their orders, although the foodcoop itself has to pay for them. Stock deliveries aren't included (unlike in the invoice view). This proposed change to Foodsoft should fix this: https://github.com/foodcoops/foodsoft/pull/1075
{.is-danger}

## Invoice balance when settling an order

Under *Finances > Settle orders*, you also find a comparison of order and invoice. However, it is only useful if exactly one order is assigned to the invoice. If several orders are assigned, only the current order is compared with the whole invoice.

## Causes of differences

Foodcoops generally shouldn't make a profit or a loss. It is up to the foodcoop from which difference on it makes sense to investigate. Spending hours looking for a mistake because of a difference of a few euros can easily be out of all proportion. Random one-off mistakes are more tolerable than systematic mistakes that happen again and again, e.g. because article prices are wrong in Foodsoft.

Possible causes of differences are:
- **Rounding differences**: different ways of [calculating VAT](/en/documentation/admin/finances/value-added-tax) combined with rounding can lead to small differences of up to about 1 cent per article. Remedy: raise the article prices by 1 cent if the foodcoop regularly makes a loss.
- **Mistakes in the supplier's invoice**. Remedy: check the invoice and complain to the supplier.
- Different **article price** in order and invoice. Remedy: correct the price in Foodsoft, or complain to the supplier
- Different **article amounts** in order and invoice. Remedy: [adjust the order](/en/documentation/admin/orders#adjusting-orders-to-the-delivery) in Foodsoft to the amounts that were delivered, or complain to the supplier. Articles can also get "lost" or end up with the wrong members by mistake when they are picked up or divided up. Investigating this usually takes a lot of time and is rarely successful. Even if the association has to cover the costs of the missing articles for better or worse if this isn't cleared up, it is definitely the way that saves more time.
- **Varying weight** of articles that are ordered by the piece, while the supplier charges for the weight actually delivered. Remedy: [adjust the order](/en/documentation/admin/orders#adjusting-orders-to-the-delivery) in Foodsoft to the amounts that were delivered, and perhaps raise the basic price of articles with varying weight in Foodsoft, so that it corresponds to a greater article weight.
- The supplier charges **additional costs**, such as transport costs or returnable packaging. Remedy: enter transport costs and deposits in Foodsoft as described, so that they are included in the balance.
- **Wrong balance calculated by Foodsoft** in connection with restocking orders and stock deliveries, see above under *Checking an invoice* and *Unpaid invoices*.

## Transport costs in invoices
Example:
- 44.76 euros order amount
- 10 euros transport costs
- 55.36 euros invoice amount (including transport costs)

> If you choose an order when creating or editing the invoice, the amount shown there doesn't include transport costs, even if they have already been [added to the order](/en/documentation/admin/orders#adding-transport-costs).
{.is-warning}

> Under *Finances > Settle orders*, the transport costs are in the list, but they aren't taken into account in the profit in the summary:
>
> ![Transport costs when settling an order](/uploads-en/admin-finances-order-transportkosten-bestellung-abrechnen.png)
{.is-warning}

> Transport costs are taken into account in the order amount of the invoice balance under *Detailed view of an invoice* and *Unpaid invoices*:
>
> ![Transport costs in an invoice](/uploads-en/admin-finances-order-transportkosten-rechnung.png)
> ![Transport costs in the unpaid invoices](/uploads-en/admin-finances-order-transportkosten-unbezahlte-rechnungen.png)
{.is-success}

> If transport costs are created but not distributed among the ordergroups, the foodcoop has to pay for them. This currently doesn't show up in the balances: it looks as if the ordergroups were paying for them. Likewise, if the transport costs are distributed among the ordergroups but the order includes a restocking order, the foodcoop has to pay the transport costs of the restocking order. This proposed change to Foodsoft should take this into account correctly: https://github.com/foodcoops/foodsoft/pull/1075
{.is-danger}

## Approving the invoice for payment

> Recommendation: write "pay" in the note field if other people are responsible for paying invoices.
{.is-info}

# Paying invoices

There are the following ways to pay invoices:
- **Manual transfer in the online banking** by a foodcoop member with access to the bank account. You can copy the data for the transfer (recipient, IBAN, amount, payment reference: invoice number(s)) from Foodsoft, from the overview *Finances > Invoices > Show unpaid invoices* or *Finances > Overview > Unpaid invoices > show all*.
- **Transfer from Foodsoft with the bank connection**: under *Unpaid invoices*, tick the invoices that you want to pay, and click *Pay selected invoices*. Then confirm the transfers with the bank. This requires a bank account with a [bank gateway](/en/documentation/admin/finances/bank-accounts) that is assigned to the supplier's category, and the supplier's IBAN.
- **By direct debit**: some suppliers collect the invoice amounts from the foodcoop's bank account themselves.

As soon as an invoice has really been paid (e.g. with a transfer in the online banking), it should also be marked as paid in Foodsoft by entering the date of the payment under *Paid on*. If Foodsoft is [linked to the bank account](/en/documentation/admin/finances/bank-accounts), this happens automatically the next time the bank data is imported.

> Paid invoices no longer show up under *Finances > Invoices > Show unpaid invoices* and *Finances > Overview > Unpaid invoices*.
{.is-success}

# Exporting invoices

*Finances > Invoices: [CSV](/en/documentation/admin/lists)*

The following data is exported for all invoices created so far (newest first), with one row per invoice:

| Created at|Created by|Invoice date|Supplier|Number|Amount|Total sum|Deposit charged|Deposit returned|Paid on|Note |
| -----|-----|-----|-----|-----|-----|-----|-----|-----|-----|----- |
| 2021-11-19 15:48:00 +0100|Anna |44517|Vegetable farm|21551|74.01|103.2|0|0||Note the delivery note |
| 2021-11-16 16:38:22 +0100|Franz |44516|Cheese dairy|K-20212460|520|520|0|0|44516|please pay |
| 2021-11-17 15:37:02 +0100|Susi |44515|Bakery|178380|82.39|82.67|0|0||Please pay, has been checked! Thanks :-) |

> If the table is cut off on the right, you can reduce the zoom level in your browser, often with Ctrl and minus.
{.is-info}
