---
title: Overview
description: Overview of the functions and possible uses of Foodsoft
---

# Introduction
This part of the documentation describes the functions of Foodsoft that you need for setting it up and administering it. These functions are only available to Foodsoft users with the corresponding permissions (see [Managing users](/en/documentation/admin/users)).

The functions of Foodsoft are constantly being extended, so a new function may not be documented here yet. Please contribute something yourself by adding a description, or at least a heading in the right place.

# Overview of the functions - everything Foodsoft can do

## Typical processes in a foodcoop and how Foodsoft supports them

This is what a typical week could look like in a foodcoop that orders weekly:

1. Saturday:
   A member creates **orders in Foodsoft**, open from Saturday to Wednesday, and **sends a message to everyone with Foodsoft** to inform them.
2. Saturday to Wednesday:
   The members order or change their **orders in Foodsoft**. To do this, they must have topped up their credit beforehand, and can only order until it is used up. At first, the credit isn't touched but only "reserved". Foodsoft shows this as "available credit".
3. Wednesday:
   The orders are frozen, the members can no longer change them, and **Foodsoft sends lists of the orders** (which only contain the foodcoop's total number of each article) **to the suppliers**.
4. Thursday:
   A member creates **order lists with the function "Pickup days" in Foodsoft**, one sorted by ordergroup and one sorted by article, prints them and puts them in the storage room.
5. Thursday to Friday:
   The suppliers deliver the ordered articles to the storage room. A member receives the orders in **Foodsoft** and records **differences between order and delivery**.
6. Friday = **pickup day**:
   The members pick up their articles in the storage room. The printed order lists help them to collect their articles. There are paper lists in the storage room, on which the members enter the deposits for the empties they have returned, differences between what they ordered and what they got, and the actual weight or price of articles with varying weight. Instead of using paper lists, the members can also enter this information directly in Foodsoft with [self-service](/en/documentation/usage/order#self-service), if it is activated in the [configuration](/en/documentation/admin/settings).

The following also happens at the same time:

1. **Members top up their Foodsoft credit** by transferring money to the foodcoop's bank account with a payment reference code that they generated in Foodsoft.
2. A member with online banking access to the bank account regularly imports the **transactions of the bank account into Foodsoft**, e.g. once a day on weekday mornings and/or when the online banking app notifies them of new incoming payments. Thanks to the payment reference codes, the members' bank transfers are automatically credited to their Foodsoft credit.
3. A member transfers the paper lists from the storage room to Foodsoft (not necessary with self-service): they credit the deposits to the members, adjust orders to the amounts actually received, and credit or deduct the differences for articles with variable costs.
4. Suppliers send invoices to the foodcoop with their deliveries, by post or by email. Members enter these **invoices in Foodsoft**, check whether the amounts deducted from the members' credit for the orders match the invoices, and approve them for payment in Foodsoft (provided that point 2 has also been done).
5. A member with access to the online banking of the foodcoop's bank account **pays approved invoices** by choosing them from the list of unpaid invoices in Foodsoft and authorising the transactions in the online banking app.
6. A member **settles closed orders in Foodsoft** for which an invoice has already been entered and paid. The credit that was only reserved for the orders until then is now finally deducted from the members and shows up in their **account statement in Foodsoft**.
7. Once a month, a member uses **Foodsoft** to deduct the **membership fees** from the members' credit.
8. Members can communicate with **messages in Foodsoft**, which they receive by email. They can make decisions with **polls**. **Tasks** are advertised in Foodsoft, and members sign up for them.

## Ways of using Foodsoft

There are many ways of using Foodsoft, depending on which of its functions you use or don't use. To help you set up and use Foodsoft correctly in each case, we have tried to list typical ones below.

|                     |   |   |   |   |
| ------------------- | - | - | - | - |
| Function / option   | 1 | 2 | 3 | 4 |
| Ordering            | x | x | x | x |
| Credit              |   | x | x | x |
| Invoices            |   |   | x | x |
| Bank connection     |   |   |   | x |

### Option 1: only ordering

Even if you only use Foodsoft for ordering, you should definitely also settle your orders (see [Settling an order](/en/documentation/admin/orders#settling-an-order)). This tells Foodsoft that the order is only of historical interest from now on. Otherwise it shows up both under "Pickup days" and in the order management. At some point, these pages then get so long that they take ages to load.

If you don't use Foodsoft for your finances, you should

- activate *Charge members manually* under *Administration \> Configuration \> Finances*. There are then no transactions on the accounts when you settle orders.
- If you also set *Minimum balance* to e.g. *-1000*, you don't have to give anyone "starting credit".

### Option 2: orders and credit, no invoices

When orders are settled, the corresponding credit is deducted from the members' Foodsoft accounts. For this, you also have to create an invoice. The idea is to create a digital copy of the supplier's invoice in Foodsoft. This may sound like a bit of extra work, but it gives your foodcoop a better overview and makes it easier to share the work. If you still don't want to create "real" invoices, you at least have to create a pseudo invoice in order to be able to settle orders. This should:

- be assigned to the order
- have the order amount as the invoice amount
- be marked as paid by entering a date in the corresponding field

### Option 3: no bank connection

- Transfer credit manually from your online banking to Foodsoft
- Mark invoices as paid by hand

### Option 4: using everything

As described under *Overview of the functions*.

### Optional functions

Some of the following functions can also be deactivated if you don't need them, so that they don't show up at all:

* Messages
* Tasks and apple point system
* Polls
* Self-service when picking up
* Wiki
* Documents

# Menus for administration

With administration permissions, the Foodsoft menu has more items than with the default permissions (see [Managing users](/en/documentation/admin/users)):

![Menus for administration](/uploads-de/admin-general-menues-admin.png)

| Menu                | Submenu   | [Permission(s)](/en/documentation/admin/users) |
| ------------------- | --------- | --------------- |
| Orders | [Order management](/en/documentation/admin/orders) | Orders |
| Articles | [Suppliers/articles](/en/documentation/admin/suppliers) | Suppliers, Article database |
| Articles | [Stock](/en/documentation/admin/storage) | Suppliers, Article database |
| Articles | [Categories](/en/documentation/admin/suppliers) | Article database |
| Articles | [Article units](/en/documentation/admin/article-units) | Article database |
| Finances | Overview | Finances |
| Finances | [Bank accounts](/en/documentation/admin/finances/bank-accounts) | Finances |
| Finances | [Manage accounts](/en/documentation/admin/finances/accounts)| Finances |
| Finances | [Settle orders](/en/documentation/admin/orders) | Finances |
| Finances | [Invoices](/en/documentation/admin/finances) | Finances |
| Administration | [Users, Ordergroups, Workgroups, Message groups](/en/documentation/admin/users) | Admin |
| Administration | [Configuration](/en/documentation/admin/settings) | Admin |

# Setting up Foodsoft

If you are just starting a new foodcoop, you can first try out Foodsoft in the [demo instance](/en/documentation/admin/foodsoft-demo). Once you are sure that you want to use it, the following steps are necessary or recommended:

## Necessary steps

1. Install or activate a Foodsoft instance on a web server
     - [Use an existing server](/en/documentation/admin/request-foodsoftinstance) on which Foodsoft is already installed
     - On your own web server: [Foodsoft installation/setup](/en/documentation/development/first-steps)
1. [General settings](/en/documentation/admin/settings)
1. [Managing users](/en/documentation/admin/users): create users and ordergroups, set up workgroups and permissions
1. [Create suppliers, articles and categories](/en/documentation/admin/suppliers)

## Optional steps

- [Create documents, information and instructions for foodcoop members](/en/documentation/usage/sharedocuments)
- [Link a bank account to Foodsoft](/en/documentation/admin/finances/bank-accounts)
- ...

# Using Foodsoft

- [Creating users and ordergroups](/en/documentation/admin/users)
- [Creating suppliers and articles](/en/documentation/admin/suppliers)
- [Article units](/en/documentation/admin/article-units)
- [Sharing suppliers with other foodcoops](/en/documentation/admin/shared-suppliers)
- [Setting up a stock](/en/documentation/admin/storage)
- [Creating orders](/en/documentation/admin/orders)
- [Member accounts for credit](/en/documentation/admin/finances/accounts)
- [Creating invoices](/en/documentation/admin/finances/invoices)
{.links-list}

## General tips

- [Foodsoft demo installations](/en/documentation/admin/foodsoft-demo) Here you can test Foodsoft and try things out without breaking anything in your own Foodsoft
- [Glossary](/en/documentation/admin/terms-definitions) Some terms in Foodsoft have special or even several meanings
- [Gross, net and VAT](/en/documentation/admin/finances/value-added-tax) How a foodcoop should handle VAT, and how to include VAT in Foodsoft
- [Foodsoft lists](/en/documentation/admin/lists) General information about lists in Foodsoft (articles, orders, invoices, ...), which can quickly become a bit confusing
- [Database access via phpMyAdmin](/en/documentation/admin/datenbank) Making changes for which there is no user interface yet, or many changes at once
{.links-list}
