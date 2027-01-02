---
title: Orders
description: >-
  Managing orders and invoices (Foodsoft menu: "Orders" > "Order management"
  and "Pickup days"; "Finances" > "Settle orders")
---

# Introduction

## Life cycle of orders

An order is always assigned to exactly one [supplier](/en/documentation/admin/suppliers). Any number of orders can be active at the same time, from different suppliers, but also from the same one. The latter makes sense, for example, if you order articles with different delivery dates from one supplier: you can create a separate order with the corresponding articles for each pickup date, but keep them open at the same time, so that members can order in all of them simultaneously.

Orders usually go through the following stages, and can mostly only move forwards:

1. The order isn't open yet, because it starts in the future (optional). At this stage, only administrators can see it.
2. The order is **open**: ordergroups ([definition of ordergroup](/en/documentation/usage/profile-ordergroup), [administration](/en/documentation/admin/users)) can create and edit their orders.
3. The order is **closed**: ordergroups can no longer edit their orders, and orders are sent to suppliers. The order can't be reopened for the ordergroups to edit. After the delivery, the order can generally only be adjusted with special permissions (e.g. if not everything that was ordered was delivered).
3. The order has been **received**: the ordered amounts have been adjusted to the amounts actually delivered. This can be done several times, as long as the order hasn't been settled yet.
4. The order is **settled**: the order can no longer be changed, and the amounts have finally been deducted from the ordergroups' Foodsoft accounts.

The following sketch shows this life cycle. The blue arrow in the middle is the time axis:

![Life cycle of an order](/uploads-en/admin-orders-bestellung.png){width=400}

The following table shows what happens or is possible at which stage of the order.

Order status: | open  | closed | settled
--------------|----------|---------|------------
Members can edit their order | yes | -- | -- |
Admins can change the end time of the order  | yes | -- | -- |
Admins can change the pickup date | yes | (yes) | -- |
Admins can adjust the members' orders | --  | yes | --
Members' available credit is reduced | yes | yes | --
Members' account balance is reduced | -- | -- | yes

## Settling orders and creating invoices

When ordergroups order, the amounts aren't deducted from their accounts yet. At first, only their available credit is reduced. Only when an order is settled are the amounts for this order deducted from the ordergroups' Foodsoft accounts. You can only make adjustments before that, e.g. if the delivery differs from the order. You should also create the producer's invoice and link it to the order, so that you can compare whether the amounts of the invoice and the order match.

> Please keep to the right sequence: once an order is settled, it can no longer be adjusted.
{.is-warning}

So you should strictly follow this sequence:

1. Adjust the order to the articles actually delivered
2. Create an invoice for the order in Foodsoft (for details, see below). If the producers issue one invoice for several orders, wait until the invoice arrives and create one joint invoice for these orders in Foodsoft.
3. Enter the data from the producer's invoice in Foodsoft and check it: do the amounts of the order/delivery ("Total") and of the invoice adjusted for deposit match?
4. Pay the invoice by bank transfer from the foodcoop's bank account
5. Import and assign the bank data: the invoice is marked as paid in Foodsoft
6. Settle the order

## Permissions needed for managing orders

- Creating, editing, closing and adjusting orders, receiving deliveries, creating invoices: **Orders**. Users who only have this permission can only edit orders and invoices that they created themselves.
- Creating stock orders: **Suppliers** or **Article database**
- Settling orders: **Finances**

See [Managing users](/en/documentation/admin/users) for how to grant permissions.

# Creating orders

There are two types of orders, which are created in different places:

- The foodcoop members (ordergroups) order from a supplier: "order"
   - optional: (in addition to the ordergroups) the foodcoop orders articles for the stock from the supplier: "restocking order"
- The foodcoop members (ordergroups) order from the stock: "stock order"

![Types of orders](/uploads-en/admin-orders-lagerbestellung3.png){width=400}

> In German, both a stock order and a restocking order used to be called "Lagerbestellung". You may still come across this in older texts.
{.is-info}

## Order from a supplier

To create an order from a supplier: **Orders > Order management > Create new order** > choose the supplier (requires the permission Orders)

![Creating an order](/uploads-en/admin-orders-bestellung-anlegen1.png)

> *Copy* saves you work with regular orders. However, only the articles of the copied order are included at first.
{.is-info}

> Foodsoft can't create orders automatically yet. Even if an order is exactly the same every week, for example, you still have to create it anew every week.
{.is-info}

## Order from the stock

To create an order for foodcoop members from the foodcoop's [stock](/en/documentation/admin/storage):
**Articles > Stock > Put stock order online** (requires the permission Suppliers or Article database)

![Creating a stock order](/uploads-en/admin-orders-lagerbestellung.png)

## Details of the order

![Details of a new order](/uploads-en/admin-orders-neu-details.png)

### Order period: "Starts at", "Ends at"

An order is "open" during this period, i.e. ordergroups can order or change their order.
- Start date and time ("Starts at"): current date and time, can be edited
- End date and time ("Ends at"): empty, or the date and time of the next weekday that was set as the default order end under *Administration > Configuration > Finances*.

Once an order is closed,

- the ordergroups can no longer change their order. This is usually necessary because the orders are then sent to the suppliers, so changes could no longer be taken into account.
- the pickup date can no longer be changed

### Pickup

The pickup date is important if you create pickup lists with the function *Orders \> Pickup days*, so that all orders of a pickup day are on the lists together. It can't be changed or set after the order is closed. So we recommend only setting an end date or closing orders once the pickup date is certain too.

### End action: options for what happens when the order ends

![End action](/uploads-en/admin-orders-bestellung-anlegen-endaktion.png)

- **No automatic action:** the order stays open. This makes sense if a minimum order value should be reached and you want to wait with the order until it is. Or if it isn't clear when exactly the delivery will arrive (pickup date unknown).
- **Close the order**: the order is closed automatically and can't be reopened after that.
- **Close the order and send it to the supplier:** Foodsoft automatically emails the order list as a PDF attachment to the supplier and to the Foodsoft member.
- **Close the order and send it to the supplier if the minimum order value has been reached**: you can set a minimum order value for each supplier. It is compared with the gross value of the order, which includes VAT and deposit(!). When ordering, the ordergroups see this minimum and how much of it has already been reached. If the order doesn't go ahead, you should
  - send a message to the ordergroups (option "Send to members who ordered something in an order", see [Communication](/en/documentation/usage/communication)). You can also do this directly with the letter icon when editing the order.
  - set the order to zero under *Orders \> Order management \> Closed \> order (find the row of the order concerned) … \> Receive* with *Set all to zero* and *Receive order*. Nothing is then charged, and the order lists (*Orders \> Pickup days*) show "ordered: x, received: 0" in grey instead of black. Ideally, you should do this as soon as possible after the order has failed, so that it is taken into account in the printed order lists (see below).
  - Suggestion for automating this: [*https://github.com/foodcoops/foodsoft/issues/858*](https://github.com/foodcoops/foodsoft/issues/858)

### Note

Comment on the order, which is displayed to the members when they order.

![Note of a new order](/uploads-en/admin-orders-neu-details-notiz.png)

### Choosing articles for the order

Only those articles of the supplier that are currently available are added to the order (stock: quantity in stock \> 0).

> If articles become available, are added or are delivered to the stock later, you have to edit the order and select the additional articles (or: "Select all" at the bottom of the list).
{.is-warning}

### Creating the order

"Create Order" saves the order. You can still edit it as long as it isn't closed.

# Editing orders

As long as orders aren't closed, you can edit them in any of the following ways:
- *Orders > Order management > order > Edit* (orders from suppliers and from the stock)
- *Orders > Order management > order > Show > Edit* (orders from suppliers and from the stock)
- *Articles > supplier > Recent orders > date of the order > Edit* (only the last 10 orders from the supplier)

You can edit the start and end of the order, the end action, the note and the available articles. If you change the price or units of an article while the order is open, they also apply to the order, see [Updating articles](/en/documentation/admin/suppliers#updating-articles). Changes only take effect when you finish editing with *Update Order*. If you remove articles that have already been ordered, a warning is displayed, which you have to confirm. Articles that were added or made available after the order was created have to be activated in the order; this doesn't happen automatically.

Once orders are closed, they can only be adjusted to the delivery ("Receive") and copied for a new order, but no longer edited (for how it can be done after all, see *Closing an order*).

# Viewing orders

## Overview of orders

### All orders
You can view both types of orders (from suppliers and from the stock) under *Orders > Order management > Show*. They are listed chronologically by the date on which they end, latest orders first, and divided into the following sections:

- open (even if the start date is in the future and the order isn't generally visible yet)
- closed
- settled

The *Show* button displays the details of an order.

### Orders from one supplier
You can view the last 10 orders from a supplier under *Articles > supplier > Recent orders*. There are the following links for each order:
- The **date** (starts at) opens the details of the order
- The **status** opens the corresponding page *Finances > Settle orders* of this order (requires the permission *Finances*!), see *Adjusting orders* and *Settling an order*

## Details of an order

![A closed order](/uploads-en/admin-orders-anzeigen.png)

### Default view: overview of articles
The supplier's complete article list is displayed. Articles that weren't ordered are grey. Ordered articles are green, with the amount that the members ordered in total and the full packs that are ordered from the supplier as a result.

### Sorted by groups
There is a heading for each ordergroup that has ordered something, followed by the articles that this ordergroup ordered.

### Sorted by articles
There is a heading for each article (if at least 1 unit was ordered), followed by the ordergroups and the units that each of them ordered.

## Restocking order from a supplier

In addition to the members' orders, you can add a restocking order (the foodcoop orders from the supplier to fill up its stock) to an order from a supplier, on the page with the details of the order, as long as the order is still open. These articles are then also on the order list for the supplier, but not in the settlement and when receiving the order(?). When the articles have been delivered, you also have to create a separate delivery to the stock for them, so that they are added to the stock. For the invoice, you then have to specify both the order and the (stock) delivery.

![Restocking order](/uploads-en/admin-orders-lagerbestellung2.png)

# Closing an order

An order
- ends automatically if this was set up beforehand (see above),
- has to be closed manually if no automatic closing was set up (see above),
- can also be closed manually at any time with "Close" (both after the end date, if it is still open, and early).

> The options for *what happens when the order ends* (see above), such as emailing the order to the supplier, are only carried out if the order ends automatically. They aren't carried out if you close the order early by hand.
{.is-info}

> "Close" can't be undone. The order is then locked and can no longer be changed (ordergroups can't change their orders). It isn't possible to resume ordering.
{.is-warning}

## Editing a closed order: changing the pickup date later
You can edit a closed order with the following trick:
1. view the order concerned
2. add `/edit` in the address bar of the browser

For example:
- Browser URL for viewing: `https://foodsoft.example.org/example/orders/4014`
- Browser URL for editing: `https://foodsoft.example.org/example/orders/4014/edit`

But this only really makes sense for changing or adding the **pickup date**.

> Setting *Ends at* of an order that is already closed to a date in the future doesn't change the status of the order. It stays closed, and nothing more can be ordered.
{.is-warning}

> There is a workaround that adds the corresponding links: [JavaScripts for adapting Foodsoft pages](/en/documentation/admin/setting-javascripts)
{.is-success}

![Links for editing the pickup date](/uploads-en/admin-orders-pickup-links.png)

# Order lists for suppliers

- **Automatically** by Foodsoft (see above under creating an order: End action ... send it to the supplier): Foodsoft sends an email to the supplier with an automatically created order list attached as a PDF and a CSV file, with a copy (CC) to the member who created the order.
- **Manually**:
    - With the function Order management > Show order > **Send to supplier**: ...
    - Download order lists (Orders > Order management > Show order > **Download > Fax PDF/text/CSV**) and send them by email, for example

> The "Download" function is only available for closed orders.
{.is-warning}

> The fax downloads only contain articles that were ordered, and only the total amount in the [supplier unit](/en/documentation/admin/article-units) (e.g. 2 crates), without the information which ordergroup ordered how much of it.
{.is-info}

## Sending the order to the supplier by email

> Foodsoft sends the email to the supplier and to the email address of the user (CC and reply-to), and in the name of the user who is currently logged in. However, it was also observed that the email address and name of the user who created the order were used (Mirko 2025-05 - still needs more testing!).
{.is-warning}

> According to Foodsoft's source code in `app/controllers/orders_controller.rb`, the user who is currently logged in should be used (method `send_result_to_supplier`):
> `order.send_to_supplier!(@current_user)`
{.is-danger}

The email contains:

- Subject: [*...foodcoop...*] New order for *...supplier...* (pickup: 2025-04-25)
- From: `Foodsoft <noreply@foodsoft.example.org>`
- To: *...supplier's email...*
- cc: *...user's email...*
- reply-to: *...user's email...*

> Hi!
>
> Foodcoop ... would like to place an order.
>
> Please find a PDF and spreadsheet attached.
>
> Kind regards,
> *...user's first and last name...*
> *...foodcoop...*
>
> \--
> Foodsoft: `https://foodsoft.example.org/...`
> Foodcoop: `http://www...`

## Example of the fax PDF

![Downloading an order list](/uploads-en/admin-orders-bestellung-download.png)

The list contains the order number, amount, unit, name, price per unit and sum. In this example, the articles have no order numbers, so the first column is missing.

> The supplier prints this list and notes on it by hand how much was actually delivered if there are any differences. This way, the order list becomes the delivery note and comes back to the foodcoop with the delivery.

![Fax PDF](/uploads-en/admin-orders-faxpdf.png)

> The articles are sorted alphabetically by name. Unlike in the lists for ordering, they aren't sorted by category. Watch out for similar products in different categories, e.g. lettuce (category vegetables) and lettuce (category plants).
{.is-warning}

> The options "Group/Article/Matrix PDF" contain internal information of the foodcoop (which ordergroup ordered how much of which article), which is normally not relevant for the supplier.
{.is-info}

# Order lists for the foodcoop

The foodcoop needs order lists to divide the deliveries among the ordergroups.
- For individual orders with *Orders > Order management > Show order > Download > Group/Article/Matrix PDF*
- For all orders of a pickup day, it is better to use Orders > [Pickup days](/en/documentation/usage/order)

> You need the permission for the "Pickup days" function. Please ask an administrator of your Foodsoft for it.
{.is-warning}

## Group PDF

In a group PDF, the ordered articles are grouped by ordergroup. This list is ideal for members picking up their orders.

The amounts are in the unit [used for billing](/en/documentation/admin/article-units#billed-by). The same applies to the article PDF.

![Group PDF](/uploads-en/admin-orders-gruppenpdf.png)

## Article PDF
In an article PDF, the orders are grouped by article. This list is ideal for dividing the articles among the members.

![Article PDF](/uploads-en/admin-orders-artikelpdf.png)

## Matrix PDF

The matrix combines the group and article views in a single table, with one row for each article and one column for each ordergroup. The cells contain the ordered amounts. In addition to the matrix, there is also an *Article overview*.

![Matrix PDF](/uploads-en/admin-orders-matrixpdf-2.png){.align-center}

## Fax PDF
The fax PDF is a list of the total amounts ordered, without showing which ordergroups ordered what. You can use it to send the order to the supplier again (if the original got lost), or to check the delivery.

![Fax PDF](/uploads-en/admin-orders-faxpdf.png)

# Adjusting orders to the delivery

What is delivered isn't always exactly what was ordered. Sometimes articles are no longer available or only in limited amounts, and are therefore not delivered or replaced by others. Or the supplier makes a mistake. So both more and fewer articles than ordered may be delivered.

> If you don't use Foodsoft for your accounting, you can skip this step and settle the order immediately. Settling is important so that orders count as completed and Foodsoft can also treat them that way (and no longer display them). And if you later decide to use Foodsoft for your accounting after all, you can switch over cleanly. Otherwise, you would have to settle all previous orders afterwards.
{.is-info}

Only if you also use Foodsoft for your accounting is it important to adjust the orders to the actual delivery, so that
- the supplier's invoice matches the order sum in Foodsoft, and
- the amounts deducted from the members' credit match what they actually got.

> When an order is closed, the sum of the amounts ordered by the ordergroups is calculated for each article and stored as a separate value in Foodsoft, so that it can be sent to the supplier, for example. From this point on, this total amount of an article is no longer automatically adjusted to the individual amounts of the ordergroups, or vice versa!
{.is-warning}

So for the adjustments described below, you often have to adjust both the total amount (*Receive*) and the amounts of the ordergroups, and make sure that the total always equals the sum of the individual ordergroups, because
- the **total amount** is used to calculate the value of the order, which is shown with the invoice, for example, and should match the invoice amount, and
- the **amounts of the individual ordergroups** are used to calculate how much is deducted from the ordergroups' Foodsoft accounts when the order is settled.

When settling, a red question mark shows that the total differs from the sum of the individual orders.

## Receiving orders

Under *Orders > Order management*, click *Receive* next to the closed order. For articles for which a different amount was delivered than ordered, enter the delivered amount under *Delivered*.

![Receiving an order](/uploads-en/admin-orders-empfang.png)

> Pay attention to the unit to the right of the field. It is the unit [used for billing](/en/documentation/admin/article-units#billed-by), and not always the one in which the article was ordered. In the picture, 2 packages with 10 eggs each were ordered. If both are delivered, you enter **20** pieces, not 2.
{.is-warning}

- With the button next to the field, you can **convert units**, e.g. the number of sacks to kilograms.
- You can also enter **decimal numbers**, e.g. 4.3 kg of cabbage.
- If the delivered amount equals the ordered amount, you can **leave the field empty**. But we still recommend filling in all fields, because it is then easy to see whether all amounts have been checked.
- If the whole order fell through (e.g. because the minimum order value wasn't reached), you can use the function *Set all to zero*.
- If something was delivered that nobody ordered, you can add it with *Add article*.

If more was delivered than ordered, ordergroups with a tolerance get more of it. If you don't want this, untick *consider tolerance* below the list.

Then click *Receive order*.

> After that, articles that were ordered but not delivered are only shown in the group PDF.
{.is-info}

## Restocking order

If something was also ordered for the stock in an order (see above: *Restocking order from a supplier*):
1. Create a [stock delivery](/en/documentation/admin/storage) for the corresponding articles
1. Remove the articles delivered to the stock from the order: both the total amount with *Receive order* and the *restocking order* (see *Adjusting members' orders*).

> Otherwise, the stock delivery would be counted twice in the invoice balance: once in the order value (although nobody is charged for the restocking order when the order is settled), and once in the stock delivery. This wouldn't be necessary if Foodsoft excluded the value of the restocking order when calculating the order sum. **Create an issue on GitHub or, even better, a Foodsoft pull request!**
{.is-danger}

## Adjusting members' orders

> You need the permission *Finances* for this function!
{.is-warning}

Under *Order management > Closed > Show > Sorted by groups/articles* or under *Finances > Settle orders*, you can adjust how the delivered articles are divided among the ordergroups.

In the order management:

![Adjusting members' orders](/uploads-en/admin-orders-bestellung-anpassen.png)

In the example above, 3 ordergroups ordered 5 kg of apples together. 5.4 kg were delivered. The ordergroup "Shared flat" takes the extra amount, so you enter **1.4** instead of 1 for it under *Received*.

> If your browser doesn't accept a comma as the decimal separator, use a full stop.
{.is-info}

> The changes are saved immediately.
{.is-info}

When settling, it looks like this:

![Settling an order](/uploads-en/abrechnung.png)

The red question mark shows that the delivered amount doesn't match the sum of the ordergroups yet. It disappears as soon as everything has been divided up.

The changed amounts are taken into account in the order lists (Ordered => *Received*, *Price* corresponds to the amount *Received*) if you create or print them after the adjustment:

![Article PDF after the adjustment](/uploads-en/admin-orders-bestellung-anpassen-pdf.png)

When the order is settled, the ordergroups are then charged for the amount they actually got.

You can only redistribute amounts here, so you have to follow this sequence:
1. *Receive order*: enter the total amount received for each article
2. Adjust how it is divided among the ordergroups. The total amount entered before must stay the same.

> The function *Receive* overwrites any redistribution of articles among the ordergroups that you entered before with the amounts originally ordered. After you have redistributed amounts among the ordergroups, you can only change the total amount received with *Finances > Settle orders > Edit article*.
{.is-warning}

> In the order management, you can only change the amounts of ordergroups that ordered something. Ordergroups that didn't order anything don't show up. If too much is delivered, for example, and an ordergroup that didn't order anything would like to take some of it, you can add this ordergroup under *Finances > Settle orders*.
{.is-info}

## Adjusting article details

Sometimes article prices, for example, change between order and delivery and have to be corrected in an order that is closed but not settled yet, so that they match the invoice. Under *Finances > Settle orders*, you can change each article with *Edit*:

![Editing an article when settling](/uploads-en/admin-orders-artikel-abrechnen.png)

- At first, the price, VAT, deposit and units **only apply to this order**.
- If you tick *Globally update current price*, they are also changed in the supplier's article list and in open orders.
- You can't change the name here, but only [in the article itself](/en/documentation/admin/suppliers#updating-articles).

Other closed and settled orders always stay unchanged. They keep the names, units and prices that applied when they were closed.

## Adding transport costs

> You need the permission *Finances* for this function!
{.is-warning}

Some producers charge transport costs per delivery, sometimes also depending on the order sum. You can divide the actual transport costs of each order fairly among all ordergroups afterwards:

1. *Finances > Settle orders*
2. Choose the order
3. At the top right *Add article > Edit transport costs*

![Menu item for the transport costs](/uploads-en/admin-finances-order-transportkosten-bearbeiten1.png)

4. Enter the total transport costs for the order, including VAT (producers often state the net amount on their invoices and only add VAT to the final amount). A negative amount is also possible, e.g. to deduct transport costs if too much was already included in the article prices.

![Entering the transport costs](/uploads-en/admin-finances-order-transportkosten-bearbeiten2.png)

5. Choose how to distribute the transport costs:
   1. **Do not distribute the costs**: the foodcoop pays the transport costs
   2. **Every ordergroup pays the same amount**: applies to every ordergroup that ordered something; other ordergroups aren't charged
   3. **Distribute the costs among the order sum**: the more expensive an ordergroup's order, the more it pays; other ordergroups aren't charged
   4. **Distribute the costs among the number of received articles**: the more articles an ordergroup got, the more it pays; other ordergroups aren't charged
6. Save
7. *Viewing options > Overview of groups*: shows each ordergroup's share of the transport costs
8. As long as the order hasn't been settled yet, you can repeat this from step 3 to make corrections, after setting the viewing option back to *Edit order*.

> If you change the order under *Finances > Settle orders*, you have to recalculate the transport costs, because they aren't adjusted automatically.
{.is-info}

> See [Invoices](/en/documentation/admin/finances/invoices) for how the transport costs are taken into account when viewing invoices.
{.is-info}

> Since March 2021, there was a bug that caused transport costs not to be deducted from the members' accounts when orders were settled (see https://github.com/foodcoops/foodsoft/issues/861). It was fixed on 20 October 2021. Transport costs that were created during this period have to be edited again before the order is settled, so that they are taken into account correctly. The transport costs of orders that have already been settled can only be added afterwards with manual account transactions.
{.is-success}

# Settling an order

When ordergroups order, the amounts aren't deducted from their accounts yet. At first, only their available credit is reduced. Only when an order is settled are the amounts for this order deducted from the ordergroups' Foodsoft accounts. You can only make adjustments before that, e.g. if the delivery differs from the order. You should also create the producer's invoice and link it to the order, so that you can compare whether the amounts of the invoice and the order match.

The order should only be settled once the [invoice](/en/documentation/admin/finances/invoices) has also been created and ideally paid, or at least approved for payment.

> Once an order has been settled, you can no longer create an invoice for it. You can create an invoice, but you can no longer select the settled order to link it to the invoice.
{.is-warning}

> In a test instance, it was possible to create an invoice even after the order had been settled (2 October 2021, Mirko)
{.is-success}

Settling an order in Foodsoft consists of two steps, which, somewhat confusingly, have the same name:

1. **Preparing the order for settling**: adjusting the order (articles actually received, distribution among the ordergroups that differs from the order, changed article prices, adding transport costs, ...)
2. **Settling the order for good**: on the page of step 1, there is another button *Settle order*, which finally settles the order. The corresponding amounts are then deducted from the ordergroups' credit for good, and the order can no longer be changed.

## Preparing the order for settling

In the list *Finances > Settle orders*, click *Settle* or the date link of the order concerned. In this step, you prepare the order for settling and can still make changes to it. All changes to the order are saved automatically (there is no *Cancel* function!), but the ordergroups' credit isn't charged yet. You can also come back several times and make further changes, as long as you haven't carried out step 2, *Settle order* (for good).

At first, only a list of all ordered articles and their total costs is displayed. If you click the name of an article, a list of the ordergroups that ordered this article appears or disappears, with the amount *Received* by each of them. In the first row, there is a button *Add group*, in case an ordergroup got something without having ordered anything.

You can change the amount *Received* with the +/- buttons or by entering a number. You can also enter **decimal numbers**. The amounts are in the unit [used for billing](/en/documentation/admin/article-units#billed-by). With the button next to the field, you can convert other units. At the top of the columns *Net* and *Gross* is the price for a whole supplier unit, e.g. for the crate.

Articles with varying weight are easiest to handle if they are billed by gram or kilogram:

> **Example: actual weight known**
>
> Two ordergroups have ordered 1 cabbage each. In Foodsoft, it costs €3.00 for 2 kg and is billed by kilogram. The scales show 1.8 kg and 2.5 kg.
> - Under *Receive*, you enter 4.3 kg.
> - For the ordergroups, you enter 1.8 and 2.5.
> - Foodsoft calculates 4.3 kg \* €1.50 = €6.45.

> **Example: actual costs known**
>
> 2 pieces of cheese are ordered, which cost €10.00 for 500 g in Foodsoft, i.e. €20 per kg. They are billed by kilogram. According to the labels, the pieces of cheese cost €9.50 and €9.10.
> - Conversion to kilograms: €9.50 / €20 = 0.475 kg and €9.10 / €20 = 0.455 kg
> - Foodsoft calculates 0.93 kg \* €20 = €18.60.

> If adjusting how an article is divided up changes its total, you also have to adjust the total amount so that everything adds up: either before the adjustments with *Orders > Order management > Receive order*, or afterwards with *Edit article* when settling.
{.is-warning}

## Settling the order for good

1. Menu *Finances > Settle orders*
1. Find the order in the list, and click the supplier link or "Settle" in this row
1. *Settle order*
1. Confirm (there is no going back!)

# Deleting an order

You should only delete an order if it was created by mistake and, ideally, nothing has been ordered yet.

> Is it possible to delete an open order in which something has already been ordered?
{.is-danger}

> Never delete orders that were carried out successfully. Keep them for accounting and so that you can look things up later.
{.is-warning}

> If an order is already closed but the delivery doesn't go ahead (e.g. because the minimum order value wasn't reached), it is better to use the function "Receive" to set all received amounts to zero (one click) than to delete the order. Nothing is then deducted from the members' credit, but the order lists show "ordered: X, received: 0". So the order doesn't simply "disappear", but it is clear that it didn't go ahead.
{.is-info}
