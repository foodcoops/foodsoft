---
title: Foodsoft accounts for members' credit
description: >-
  Managing the credit accounts of all foodcoop members and their transactions
  (menu "Finances" > "Manage accounts")
---

Each ordergroup automatically has a virtual account in Foodsoft, which holds the ordergroup's credit. Users with finance permissions can change the credit manually in Foodsoft (e.g. because of incoming payments they see in the online banking of the foodcoop's bank account), or it can be changed automatically by linking Foodsoft to the foodcoop's bank account. Foodsoft can deduct the costs of orders and membership fees from this credit.

The foodcoop itself also has an account, to which the membership fees deducted from the ordergroups can be credited, for example.

# Financial transaction classes and types

## Introduction
In short:
* **Financial transaction classes:** main categories for transaction types
* **Financial transaction types:** make it possible to categorise transactions (Foodsoft and bank) and thus to have separate accounts (comparable to accounts in bookkeeping)

With **transaction classes**, the credit in the Foodsoft accounts of the ordergroups can be divided into several parts, for example for orders and for membership fees. These can be topped up separately (see also the payment reference calculator), and members also see a separate balance for each of them. In the transaction lists (Foodsoft account statements), each class has its own column.

**Transaction types** complement the description ("Note") of transactions. While you can enter any text as the note, you can only choose transaction types that have been created before. This makes it possible to group similar transactions and calculate their balance separately, see the examples below. Each transaction type belongs to a transaction class, so the class is selected automatically by choosing the type.

You have to choose a transaction type for the following functions in Foodsoft:
- Finances \> Manage accounts
  - New transaction
  - Add new transactions
- Finances \> Settle orders \> Settle
- Finances \> Bank accounts \> Assign transactions (selected automatically based on the payment references)
- Finances \> Bank accounts \> Add link \> Add financial transaction

When a new foodcoop is set up, there is a class "Other" with a financial transaction type "**Foodcoop**" by default. This is the minimum that the system needs for its basic functions (and is therefore created automatically). As all foodcoops are organised and work very differently, there is no guide to "the right setup": approaches, needs and therefore settings differ from foodcoop to foodcoop. If you create some additional financial transaction types and link the association's bank account, Foodsoft offers simplified (double-entry) bookkeeping in addition to ordering.

## Recommended transaction classes and types

### Transaction class "Order credit"
- Transaction type **Credit transfer**, short name G, for credit that members top up
- Transaction type **Foodsoft** for amounts that the foodcoop deducts for orders
- Suggestions for further transaction types (it is important that their first letters come after F in the alphabet, so that "Foodsoft" is the first entry in selection lists and thus the default):
    - **Gift**: if members of the foodcoop donate an amount, which is deducted from the member and credited to the foodcoop
    - **Goods delivered**: if a foodcoop member delivers goods they have paid for themselves and is paid with Foodsoft credit
    - **Travel allowance**
    - **Purchase expenses** (e.g. a member buys light bulbs for the storage room out of their own pocket and gets the amount credited in Foodsoft)
    - **Returned deposit** (see also [Deposit](/en/documentation/admin/finances/deposits))
    - **Temporary credit** (for emergencies when the bank transaction takes too long; the transaction should be deleted again when the payment arrives. Advantage: you can search for these transactions in the exported account file and check whether they have all been cancelled.)

### Transaction class "Membership fee credit"
  - Transaction type **Membership fee transfer**, short name M, for credit for membership fees that members top up
  - Transaction type **Membership fee** for deducting the membership fee by the foodcoop
    - The option *Ignore for account balance* should be ticked for this class, so that the credit for membership fees isn't added to the available credit for orders.

On the page *Finances \> Manage accounts*, the transaction classes are shown as columns and give you an overview of payments that may still be missing (e.g. membership fees).

## Creating and editing financial transaction classes and types

You can view, add, change or delete the financial transaction classes and types in the administration:

-> Menu: **Administration > Finances**

### Financial transaction class

The blue button "Add new financial transaction class" (top right) opens a dialog:

![Creating a financial transaction class](/uploads-en/admin-finances-accounts-transaktionsklasse-erstellen.png){.align-center}

* **Name:** name of the transaction class
* **Ignore for account balance:** see below

### Financial transaction type

Click the green button "Add new financial transaction type" next to the transaction class in which you want to create a new type. The following dialog opens:

![Creating a financial transaction type](/uploads-en/admin-finances-accounts-kontotransaktionstyp-erstellen.png){.align-center}

* **Name (required):** name of the financial transaction type
* **Financial transaction class (required):** the class in which the type is created
* **Short name:** abbreviation of the financial transaction type (required for automatic bank transactions)
* **Bank account:** target account for bank transfers

## Excluding transaction classes from the available credit (*Ignore for account balance*)

A member's available credit determines whether they can place further orders: if it would fall below zero, they can no longer order. The available credit of each ordergroup is calculated with the formula `(sum of the credit in all transaction classes) MINUS (orders that haven't been settled yet)`. The option *Ignore for account balance* means that the transaction class isn't used to calculate the available credit. This makes sense for the transaction class of the membership fees, for example.

# Viewing account statements

*Finances \> Manage accounts*
- List of ordergroups: Account statement \> view the ordergroup's account statement
  - deleted ordergroups can't be selected
- **All transactions**: displays all transactions of all ordergroups, including deleted ones (marked with †)
  - To reconstruct the account statement of a deleted ordergroup: find a transaction of the ordergroup and click the link in the column "Ordergroup". All its transactions and the final balance are displayed.
- **Foodcoop transactions**: Foodsoft's own account for the foodcoop, to which membership fees can be credited, for example, see *Several transactions at once*.
- **New financial link**: ...

## Finding out the sum of all credit

> A detailed description is still missing here.
{.is-info}

# Creating transactions

## Single transactions

Finances \> Manage accounts
- Find the ordergroup with the search field, by browsing the pages or by increasing the number of entries displayed
- Click *New transaction* next to the ordergroup
- **Financial transaction type**: choose the right one. By default, the first one in alphabetical order is selected.
- **Amount**:
   - Positive amount: the credit increases; negative amount: the credit decreases.
   - Enter cents with a comma or full stop as the decimal separator: both 1,25 and 1.25 are possible.
- Note: enter a text that describes the transaction in addition to the financial transaction type.

Examples:
- Order credit: €100, manual transaction because of a wrong payment reference
- Travel allowance: €10, apple farm 3 May
- Order credit: -€10, converting order credit into membership fee
- Membership fee credit: €10, converting order credit into membership fee

## Automatic transactions

To top up an ordergroup's credit when a payment arrives in the foodcoop's bank account, see [Linking a bank account to Foodsoft](/en/documentation/admin/finances/bank-accounts).

If the plugin for the payment service [Mollie](https://www.mollie.com/) is set up on your server, members can also top up their credit with an online payment. It is then credited automatically.

## Several transactions at once

Use this if you want to add or deduct different amounts for several ordergroups, but with the same text and the same transaction type. For deducting membership fees in particular, see the separate section below.

*Finances \> Manage accounts \> Add new transactions*
- **Cents: use a full stop, not a comma**, as the decimal separator! For example, **1.25** for €1.25 = 1 euro 25 cents. Otherwise, the cents are cut off, i.e. 1,25 becomes €1.00.
- Create a foodcoop transaction: the sum of all amounts entered is booked to the Foodsoft account "Foodcoop" with the opposite sign (see [Viewing account statements](#viewing-account-statements)).
- Create a financial link: ...

## Charging for orders

See [Settling an order](/en/documentation/admin/orders#settling-an-order) for how to deduct the credit for orders from members.

## Deducting membership fees

Recommended procedure:
- Administration \> Finances: create transaction classes as described above:
  - Members can top up their credit for membership fees and orders themselves with payment references.
  - Every month, the membership fee is deducted from the "membership fee credit" of all ordergroups at once, as described below.
  - The balance of all transaction classes affects the available credit for orders, unless the option *Ignore for account balance* is ticked for a transaction class. So you should tick this option for the transaction class of the membership fees (new in March 2021).

### Activation and preparation

> There is currently (2022-03) no admin interface yet for activating the function *Add all ordergroups with Membership fee* (see below). It is only possible by [changing the database directly](/en/documentation/admin/datenbank#activating-the-collective-deduction-of-membership-fees).
{.is-danger}

In the database table `settings`, add the following to `foodcoop.(foodcoop name).custom_fields`:
```
ordergroup:
  - name: membership_fee
    label: Membership fee
    financial_transaction_source: true
    hint: Enter as a negative number, e.g. -10, no space between the minus and the number!
    placeholder: '-10'
```

- Administration \> Configuration \> ...*(to be added once the interface has been implemented)*
- Required once: edit each ordergroup under *Administration \> Ordergroups* and enter the membership fee with a minus, e.g. `-10` for a membership fee of €10
- When you create new ordergroups: enter the membership fee!

> Spaces between the minus and the amount, such as `- 10`, aren't allowed: the amount is then read as 0.
{.is-warning}

### Deducting the membership fees

- Finances \> Manage accounts \> Add new transactions
- Financial transaction type: we recommend creating and choosing a type "Membership fee" as described above
- Note: we recommend entering the period for which the membership fee is deducted, e.g. "July 2020"
- *Add all ordergroups with Membership fee*
- Create a foodcoop transaction: the sum of all membership fees collected is credited to the Foodsoft account "Foodcoop". This shows you how much the foodcoop receives in membership fees.
