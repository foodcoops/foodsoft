---
title: Glossary
description: Definitions and meanings of terms in Foodsoft
---

Some terms in Foodsoft have special or even several meanings:

## Order
[Order](/en/documentation/admin/orders) (and the corresponding delivery of the articles) from a [supplier](/en/documentation/admin/suppliers) to ordergroups

## Minimum order value and minimum order quantity
The minimum order value of a [supplier](/en/documentation/admin/suppliers) is an amount of money for a whole order. The minimum order quantity of an [article](/en/documentation/admin/article-units#minimum-order-quantity) is an amount of this article.

When creating an [order](/en/documentation/admin/orders), you can choose as an action that the order list is only emailed to the supplier if the supplier's minimum order value has been reached. However, you should then still inform the people who ordered that the order didn't go ahead, and set all received amounts to zero with *Receive order*, so that nothing is deducted from their credit when the order is settled.

## Unit
An article has several [units](/en/documentation/admin/article-units):
- Supplier unit: in this unit, the foodcoop orders from the supplier, e.g. crate
- Member unit: in this unit, the ordergroups order, e.g. bottle
- Billing unit: in this unit, the delivered amount is entered, e.g. kg
- Price unit: the net price refers to this unit

## Pack
A supplier unit that can only be ordered as a whole, e.g. a crate of 6 bottles. The ordergroups divide it among themselves.

## Tolerance
Amount that an ordergroup would additionally take so that a pack gets full. See [Tolerance](/en/tutorials/toleranz).

## Delivery
Meanings:
- Adding stock articles to the [stock](/en/documentation/admin/storage)
- An [order](/en/documentation/admin/orders) that has arrived at the foodcoop (delivered order)

## Stock order and restocking order
- Restocking order: the foodcoop orders stock articles from a supplier with a Foodsoft order
- Stock order: an order in which the foodcoop's ordergroups can order articles from the stock

See [Orders](/en/documentation/admin/orders) and [Stock](/en/documentation/admin/storage).

## Settling an order
This consists of two steps:
1. Adjusting the order to the delivery and thus preparing it for settling (can be edited as often as you like)
2. Deducting the order amounts from the ordergroups' accounts (final, can no longer be edited afterwards)

See [Orders](/en/documentation/admin/orders).

## Account, accounts
Meanings:
1. [Foodsoft accounts](/en/documentation/admin/finances/accounts): credit of the ordergroups
2. [Bank account(s)](/en/documentation/admin/finances/bank-accounts) of the foodcoop

## Transactions
Changes to the balance of [Foodsoft accounts](/en/documentation/admin/finances/accounts) (credit of the ordergroups)

## Invoice
A digital version of a supplier's [invoice](/en/documentation/admin/finances/invoices) in Foodsoft

## Stocktaking
Adjusting the stock in Foodsoft to the actual stock in the foodcoop's storage room, see [Stock](/en/documentation/admin/storage)

## Gross, net
See [VAT](/en/documentation/admin/finances/value-added-tax).

## Deposit
See [Suppliers](/en/documentation/admin/suppliers) and [Deposit](/en/documentation/admin/finances/deposits).
