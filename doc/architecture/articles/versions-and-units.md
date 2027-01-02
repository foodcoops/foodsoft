# Articles, versions and units

How articles are stored, why they have versions, and how their units relate to each other.

## Overview

```mermaid
erDiagram
    articles ||--|{ article_versions : "has (the latest one is current)"
    article_versions ||--o{ article_unit_ratios : "has"
    article_versions ||--o{ order_articles : "is ordered as"
    orders ||--|{ order_articles : "contains"
    order_articles ||--o{ group_order_articles : "is ordered by groups in"
```

- `articles` only holds the identity of an article. Everything that can be edited is in `article_versions`.
- `order_articles` refer to a **version**, never to the article. So an old order keeps the name, price and units it was made with, even if the article changes later.
- The current version is the one with the latest `created_at`: `Article#latest_article_version`.

## Fields

Only fields whose meaning isn't obvious from their name are listed.

### `articles`

| Field | Meaning |
| --- | --- |
| `type` | `StockArticle` for articles in stock, otherwise empty (single-table inheritance). |
| `quantity` | Quantity in stock, the sum of all `stock_changes`. Only used by `StockArticle`. |
| `deleted_at` | Articles are never removed from the database, only marked as deleted, as old orders still need them. |
| `shared_updated_on` | No longer used. |

**Deprecated:** `Article` still passes reading and writing of nearly all `article_versions` fields on to its latest version, so `article.price` is the same as `article.latest_article_version.price`. This is used all over the code, but should be removed at some point, see [#1109](https://github.com/foodcoops/foodsoft/issues/1109). In new code, use the version directly.

### `article_versions`

Units:

| Field | Meaning |
| --- | --- |
| `supplier_order_unit` | The unit the foodcoop orders from the supplier in, e.g. crate. **All other units, ratios and the price are based on it.** |
| `group_order_unit` | The unit members order in, e.g. bottle. |
| `billing_unit` | The unit used when receiving and balancing an order, and in the order's lists and PDFs. Only for display and input. |
| `price_unit` | The unit the price is shown and entered in, e.g. litre. Only for display and input, see `price`. |
| `unit` | A custom unit as free text, e.g. "bunch", for everything that doesn't fit a standardised unit. Replaces `supplier_order_unit`: exactly one of the two is set. Custom units have no conversion factor, so they can only be converted through ratios. |

Quantities:

| Field | Meaning |
| --- | --- |
| `group_order_granularity` | The steps members can order in, in `group_order_unit`. With `0.5` they can order 0.5, 1, 1.5, … |
| `minimum_order_quantity` | The article is only ordered if all members together reach this quantity. Meant in `supplier_order_unit`, which is how the validation and `GroupOrder` treat it. Careful: `OrderArticle#calculate_units_to_order` compares it with quantities in `group_order_unit` without converting it. |

Prices:

| Field | Meaning |
| --- | --- |
| `price` | Net price of **one `supplier_order_unit`**, whatever the `price_unit` is. |
| `deposit` | Net deposit, also per `supplier_order_unit`. |
| `tax` | VAT in percent: `10.0` means 10 %. It applies to price and deposit. |

Gross price and foodcoop price (gross price plus the foodcoop's `price_markup`) aren't stored, but calculated in `PriceCalculation`.

Others:

| Field | Meaning |
| --- | --- |
| `order_number` | The supplier's number for the article. Used to recognise articles when importing a file. |
| `availability` | Whether the article can be ordered at the moment. |

**Deprecated:** `unit_quantity` is no longer a column, even though some older comments still describe it as one. The method of that name in `PriceCalculation` returns the quantity of the first ratio, or 1 if there is none. Don't use it in new code, and rewrite existing code to use the ratios or `convert_quantity` instead.

### `article_unit_ratios`

They describe what one `supplier_order_unit` contains.

| Field | Meaning |
| --- | --- |
| `quantity` | How many `unit` there are in **one `supplier_order_unit`**. |
| `unit` | Code of the unit. |
| `sort` | Position in the form, starting at 1. |

In the article form and in CSV files, each ratio refers to the one before it instead ("20 bottles per crate, 0.5 litres per bottle"). This is converted when saving or importing. The database always refers to the `supplier_order_unit`.

## UNECE units

Units are stored as codes from two lists of the United Nations Economic Commission for Europe (UNECE). They were chosen because they are standardised, so that units can be converted and exchanged with other systems.

| | Recommendation 20 | Recommendation 21 |
| --- | --- | --- |
| Contains | mostly measurements | types of packages |
| Examples | `KGM` (kilogram), `LTR` (litre) | `XCR` (crate), `XBO` (bottle), `XPP` (piece) |
| Conversion | most have a `baseUnit` and a `conversionFactor` | none, a crate has no fixed size |
| Code | as in the list | as in the list, but prefixed with `X` |
| File in `config/units-of-measure` | `un-ece-20-remastered.yml` | `un-ece-21.yml` |

- **References:** the unit fields contain the code as a plain string. There is no table with all units and no foreign key. `ArticleUnitsLib.units` returns the whole list.
- **The table `article_units`** only contains the units that are offered for selection in this foodcoop. Articles can also use units that aren't in it.
- **Names** are translated in `config/units-of-measure/locales`. CSV files contain these names, not the codes.
- **Generated files:** files that start with "This file has been autogenerated" must not be edited by hand. They are created by the tasks in `lib/tasks/units.rake`.

### Converting

Always convert with `convert_quantity(quantity, input_unit, output_unit)` from `PriceCalculation`, or with `UnitsConverter` in JavaScript. Both must behave the same. They go through the `supplier_order_unit`, using the ratios and the conversion factors. If there is no connection between two units, they raise an error.

`ArticleUnitsLib.unit_is_si_convertible` tells whether a unit can be converted to other units with the same SI base unit, e.g. `LBR` (pound) to `KGM`. This isn't possible for units such as `XPK` (package) and `XPP` (piece): they can only be converted for a specific article, if its `article_unit_ratios` allow it.

#### Whole units and fractions

Among other things, `unit_is_si_convertible` decides how an article can be ordered from the supplier:

- **SI-convertible** `supplier_order_unit` (kilogram, litre): any fraction can be ordered.
- **Others** (crate, piece, all custom units): only whole ones. Members' orders are collected until a whole unit is full. This is also where members' tolerance comes in.

### Example

Juice in crates of 20 bottles with 0.5 litres each, 30 € per crate. Members order bottles, the price is shown per litre:

| `article_versions` | |
| --- | --- |
| `supplier_order_unit` | `XCR` |
| `group_order_unit` | `XBO` |
| `price_unit` | `LTR` |
| `price` | `30.0` |

| `article_unit_ratios.sort` | `quantity` | `unit` |
| --- | --- | --- |
| 1 | 20 | `XBO` |
| 2 | 10 (not 0.5!) | `LTR` |

This results in:

- 5 bottles are 5 / 20 = 0.25 crates.
- 1 bottle is 1 / 20 × 10 = 0.5 litres. It is also 500 millilitres (`MLT`), as litres and millilitres have the same base unit.
- The price is 30 € / 20 = 1.50 € per bottle and 30 € / 10 = 3 € per litre.

### Migration from text units

Before version 5, every unit was free text in `unit`, and `unit_quantity` was the number of them in a pack. Many foodcoops still have such articles:

- **The database migration** only kept them working. 10 × "100g" became the custom unit "10x100g" with a ratio of 10 `XPP` (piece). Price and deposit were multiplied by 10, as they now refer to the whole pack. Members still order, and the price is still shown, per piece.
- **Users convert them to UNECE units** themselves. They can edit the articles one by one, or convert a whole supplier semi-automatically (`ArticlesController#migrate_units`). For the latter, `ArticleUnitsLib.convert_old_unit` suggests units, which users can correct. `suppliers.unit_migration_completed` contains the time when this was done. As long as it is empty, the article list offers the semi-automatic migration.
- Past orders aren't affected, as the usual [versioning rules](#article-versioning) apply.

So code must always be able to handle articles without a `supplier_order_unit`.

### Which quantity is in which unit?

| Field | Unit |
| --- | --- |
| `group_order_articles`: `quantity`, `tolerance`, `result`, `result_computed` | `group_order_unit` |
| `order_articles`: `quantity`, `tolerance` | `group_order_unit` |
| `order_articles`: `units_to_order`, `units_billed`, `units_received` | `supplier_order_unit` |

## Article versioning

Changing an article doesn't always create a new version. This only happens if the current version is used in an order that has ended (`finished`, `received` or `closed`). Otherwise the version is changed in place.

- **Editing an article:** `Article` takes care of this before saving. The new version gets a copy of the ratios, and open orders switch to it. So members see changes to an article in orders that are still open.
- **Editing an article while balancing an order:** `OrderArticle#update_handling_versioning!` takes care of this. Usually the change only applies to this order. For later orders the previous data is kept, if necessary as another, newer version. Only if the user chooses to update the price for future orders as well, the change becomes the current version.

## Pitfalls

- **Save through `Article`** or `OrderArticle#update_handling_versioning!`. Calling `update` on an `ArticleVersion` skips the rules above and changes past orders.
- **Article ids and version ids are different**, even if they happen to be the same in a small test database.
- **`article.price` and the like return the latest version's data** (see [`articles`](#articles)). For an article in an order, use `order_article.article_version` instead. Even `article.created_at` returns the date of the latest version.
