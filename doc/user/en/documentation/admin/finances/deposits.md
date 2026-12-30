---
title: Deposit
description: How foodcoops can handle deposits and record them in Foodsoft
---

# Deposits in the foodcoop

Many producers take back empty containers in order to reuse them. Some charge a deposit to cover the cost of lost containers and to encourage people to return them. Others find this too much effort and trust that the empties will come back even without a deposit.

There are different philosophies on how a foodcoop can handle deposits, as explained below.

> All of these options require trust in the members of the foodcoop, so that the foodcoop doesn't lose money. So it is important to inform the members well. The simpler the system, the better the chances that it works and that nobody ends up paying extra.
{.is-warning}

## Passing on the producer's deposit
Passing on the producer's deposit 1:1 is the safest option for the foodcoop, but means more work when refunding deposits (how much deposit do I get back for which container?).

Advantages:
- it doesn't matter if members return empties that they bought elsewhere.
- easier when settling orders

Disadvantages:
- Complicated for the members: many different deposits depending on the type of container and the supplier
- There is less motivation to bring back empties that are taken back but have no deposit.

Possible sources of errors:
- The member is credited with the wrong deposit.
- The member is credited with a deposit when returning empties, although no deposit was paid for them and the supplier doesn't refund one.

## Uniform foodcoop deposit
All empties that should go back to the producers have a uniform deposit, e.g. 50 cents, regardless of the deposit that the producer charges, or whether they charge one at all.

Advantages:
- Easy for members: when returning empties, they don't need to spend time finding out how much deposit they get back;
- It motivates people to reuse containers, which makes ecological sense, even if the producer charges no deposit or only a very low one.

Disadvantages:
- Settling is a bit more complicated if the supplier and the foodcoop charge different deposits.

Possible sources of errors:
- Members are credited with a deposit for empties that have none, because they aren't taken back at all.
- Members are credited with a deposit for empties that were bought elsewhere, so that the supplier credits the foodcoop with no deposit or a lower one.

## No deposit in the foodcoop
The foodcoop covers the cost of the deposits and trusts the members to bring back all empties.

Possible sources of errors:
- Empties aren't returned, or are returned elsewhere (e.g. in a shop). The deposit that the foodcoop paid to the supplier then doesn't come back to the foodcoop. Instead, the member keeps it in the form of empties (although they belong to the foodcoop), for example because *"the jars are so good for storing food"*. Or, if the empties are returned elsewhere for a deposit, the member makes a "profit", as long as they don't pass on that deposit to the foodcoop.

> Sometimes it isn't possible or desired to bring back a returnable container, for example because a jar broke, or because someone wants to keep it or has given it away. For such cases, there can be a "deposit not returned" list in the foodcoop, so that the member can pay for the deposit. However, foodcoops report that this only works in part, and that it still adds up to a considerable loss for the foodcoop.
{.is-info}

# Deposits in Foodsoft

## Including the deposit in the price of articles
See [Suppliers](/en/documentation/admin/suppliers) > creating/editing articles: enter the deposit for the article.
The deposit is included in the article price and isn't shown separately when ordering.

Enter the deposit for a whole [supplier unit](/en/documentation/admin/article-units), e.g. €1.80 for a crate of 6 bottles at €0.30 each. Foodsoft divides it among the bottles that the members order.

## Deposits on suppliers' invoices
See [Invoices](/en/documentation/admin/finances/invoices): taking into account refunded deposits, and different deposits of foodcoop and supplier

## Refunding deposits when members return empties to the foodcoop

### With a paper list
[Crediting deposits](/en/documentation/admin/finances/accounts): You can use Foodsoft account transactions to credit members with the deposit for returned empties, which the members enter in a paper list in the storage room, for example. If you use a separate transaction class for these transactions (*Deposit refund* or similar), you can easily filter and add up these transactions in the Foodsoft account statement. The function "Add new transactions" makes it easier to enter several refunds at once.

## Deposit balance
It is important for the foodcoop not to make a loss (or profit) with deposits. This is the case
- if exactly the deposits that were deducted from the members with their orders have been credited to the members again, and
- if the deposits that the suppliers charged the foodcoop on their invoices have been credited to the foodcoop again accordingly.

> As long as members have returnable containers at home and there are returnable containers in the foodcoop's storage room, this would have to be taken into account. Since that is hardly possible, this balance will never add up exactly in the day-to-day business of a foodcoop.
{.is-warning}

> Unfortunately, Foodsoft doesn't have a function yet that calculates all deposits charged to the members over a certain period, e.g. to compare them with the corresponding sum of the refunded deposits. It is also not possible to check directly whether the deposits charged by the suppliers have been refunded.
{.is-danger}

# Ecological background

Deposits are a valuable way of giving empty containers a value and encouraging their reuse. Glass containers only make ecological sense if they are really used many times. Disposable glass containers have a similarly bad environmental footprint to aluminium cans, even if they are recycled: melting down the used glass takes an enormous amount of energy. So foodcoops, as flagship projects, should pay particular attention to returnable packaging.

A deposit should be at least as high as the cost of producing the container. But it is often lower, e.g. for beer bottles. The price of products in disposable containers naturally includes the cost of the container.

> Because they are in direct contact with the producers, foodcoops can work out concepts for returnable packaging together with them. Customers of a supermarket, for example, don't usually have this option.
{.is-success}

## Links
- https://www.umweltberatung.at/welche-getraenkeverpackung-ist-umweltfreundlich (in German)
