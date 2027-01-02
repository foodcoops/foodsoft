# Distributing articles

How Foodsoft decides how much is ordered from the supplier, and how much of it each ordergroup gets.

## Overview

```mermaid
erDiagram
    orders ||--|{ order_articles : "contains"
    orders ||--o{ group_orders : "has one per ordergroup"
    group_orders ||--o{ group_order_articles : "contains"
    order_articles ||--o{ group_order_articles : "is ordered by groups in"
    group_order_articles ||--o{ group_order_article_quantities : "was built up in these steps"
```

| Table | Contains |
| --- | --- |
| `order_articles` | The sums of all ordergroups for one article, and how much is ordered from the supplier. |
| `group_order_articles` | What one ordergroup wants of one article, and what it gets. |
| `group_order_article_quantities` | When the ordergroup ordered how much of it. Needed because the distribution depends on the time. |

- `quantity` is what an ordergroup wants in any case.
- `tolerance` is what it would take on top of that, if it helps to fill a unit.

See [Which quantity is in which unit?](../articles/versions-and-units.md#which-quantity-is-in-which-unit) for the units.

## 1. An ordergroup orders

`GroupOrderArticle#update_quantities` keeps track of the time. Increasing and decreasing work differently, so that nobody gains an advantage by changing their order:

- **Increase:** a new row with only the difference and the current time is added. The ordergroup keeps its place for what it ordered before, but has to queue again for the rest.
- **Decrease:** the amount is taken off the newest rows first. Rows that become empty are deleted.

Example, with quantity and tolerance written as `2 (3)`:

| Time | What happens | Rows afterwards |
| --- | --- | --- |
| 17:00 | A orders 2 (3) | A 17:00: 2 (3) |
| 18:00 | B orders 2 (0) | A 17:00: 2 (3)<br>B 18:00: 2 (0) |
| 19:00 | A changes to 4 (1) | A 17:00: 2 (1)<br>B 18:00: 2 (0)<br>A 19:00: 2 (0) |

## 2. Foodsoft calculates how much to order

With every change, `OrderArticle#update_results!` updates the sums and `units_to_order`. If only whole units can be ordered, the tolerance of all ordergroups is used to fill the last one. A unit is never filled with tolerance alone.

In the example, 6 (1) are wanted in total. With 5 pieces per unit, 1 unit is ordered: for a second one, 6 + 1 pieces aren't enough.

## 3. The articles are distributed

`GroupOrderArticle#calculate_result` goes through the rows of **all** ordergroups, starting with the oldest:

1. First it distributes the quantities, until nothing is left.
2. If something is left after that, it distributes it to the tolerances, again starting with the oldest.

In the example, 5 pieces are distributed:

| Row | Gets |
| --- | --- |
| A 17:00: 2 (1) | 2 |
| B 18:00: 2 (0) | 2 |
| A 19:00: 2 (0) | 1, as nothing is left after that |

So A gets 3 and B gets 2.

### `distribution_strategy`

The steps above apply to the setting `first_order_first_serve` (default). With `no_automatic_distribution`, step 1 gives all ordergroups the full quantity they ordered, **even if that is more than there is**: A gets 4 and B gets 2, although only 5 pieces were ordered. The foodcoop then decides for itself who gets less. Tolerances are still distributed as in step 2.

## When is the result saved?

While an order is open, the result is calculated each time it is needed. It is saved in `group_order_articles`:

- when the order ends (`Order#finish!`),
- when the received amounts are entered (`OrderArticle#redistribute`). The articles are then distributed again, based on what was actually delivered.

There are two fields for it:

| Field | Meaning |
| --- | --- |
| `result` | What the ordergroup gets and pays for. Can be changed by hand, e.g. when balancing. |
| `result_computed` | What Foodsoft calculated. Only used to recognise changes made by hand. |
