---
title: Gross, net, VAT
description: Recording and managing tax matters in the foodcoop
---

# VAT

> Value added tax (VAT for short) is a tax on goods and services that only end consumers actually bear. How high it is depends on the country. In many countries, there is a reduced rate besides the standard rate, e.g. for certain foods.

> This page explains how foodcoops usually handle VAT and doesn't replace tax advice. Which rules apply to your foodcoop depends on the country and on your legal form.
{.is-warning}

## How foodcoops handle VAT

In general, VAT has to be paid for all articles that a foodcoop passes on to its members. However, it is the supplier's job to calculate and pay the VAT. The foodcoop only has to make sure that the suppliers' invoices state how much VAT was charged.

> A company, such as a food shop, buys from suppliers at net prices, but has to charge its customers gross prices and pay the difference (= VAT) to the tax office. But a foodcoop isn't a company, so the supplier has to pay the VAT.
{.is-info}

Suppliers' price information, e.g. price lists, sometimes contains prices without VAT (net) and sometimes with VAT (gross). The suppliers must always charge the foodcoop gross amounts, just as the foodcoop must always charge its members gross prices. The foodcoop only passes the VAT on from its members to the suppliers, who then have to pay it to the tax office.

> You don't have to enter VAT when [creating articles in Foodsoft](/en/documentation/admin/suppliers). You can enter it if the supplier provides net prices. If the supplier provides gross prices, it is clearer not to enter any VAT (net = gross, VAT = 0%).
{.is-info}

## Net and gross amounts in Foodsoft

Foodsoft displays net and gross amounts in various places. Their meaning is generally as described above, but the deposit also plays a role, if there is one.

### Net amount

Cost of the articles without VAT and without deposit

The net price of an article refers to the unit that you choose for the article, see [Article units](/en/documentation/admin/article-units#net-price-per).

### Gross amount
Cost of the articles with VAT and with deposit. Foodsoft also adds VAT to the deposit.

> The net and gross amounts are the same if no VAT has been entered, or differ by the deposit if one has been entered for the article.
{.is-info}

## Rounding differences

VAT on orders and invoices is calculated in different ways, which can lead to differences of a few cents:
- Foodsoft: VAT is calculated for individual articles and rounded to cents. The total amount is the sum of rounded individual amounts. Example: net article price 2.34 euros, gross price with 5% VAT 2.457 = rounded 2.46 euros, 10 of them: 10 * 2.46 = 24.60 euros.
- Suppliers: net article prices are added up for the invoice amount, and the VAT percentage is added to the total. Example: net article price 2.34 euros, 10 of them: 10 * 2.34 = 23.40 euros, plus 5% VAT: 24.57 euros. Difference to the Foodsoft amount: 3 cents!

> So it is a good idea to round net prices up to the next full ten cents or so, e.g. 1.10 instead of 1.09 euros. This avoids systematic losses for the foodcoop, especially if you order many articles or units with small prices from a supplier.
{.is-info}

> The difference caused by rounding errors can't be more than 1 cent per article. So if 60 articles were ordered in total, for example, the error can only be 60 cents. A larger difference must have another cause.
{.is-info}

## VAT rates

The VAT rate of an article is usually stated on the supplier's price list or invoice. Similar articles may be taxed differently, e.g. milk and plant-based milk substitutes.
