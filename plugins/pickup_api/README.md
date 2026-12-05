FoodsoftPickupApi
=================

JSON API used by the pickup and distribute apps. It was extracted from
`app/controllers/api/v1/pickup_controller.rb` without changing the API.

Two versions are served side by side:

* `Api::V1::PickupController` (`app/controllers/api/v1/pickup_controller.rb`)
  is the extracted, refactored original. It stays the stable contract.
* `Api::V2::PickupController` (`app/controllers/api/v2/pickup_controller.rb`)
  adds per-unit amounts (`grams_per_ordered_unit`,
  `milliliter_per_ordered_unit`, `price` per ordered unit, billing/group-order
  unit names) and totals (`ordered_total`, `received_total`).

Enable it in foodsoft's Gemfile (enabled by default in this fork):

```Gemfile
gem 'foodsoft_pickup_api', path: 'plugins/pickup_api'
```

Endpoints, below `/:foodcoop/api/v1` and `/:foodcoop/api/v2` (any valid OAuth
token, no scope or role check):

| Method | Path | Params | Response |
|---|---|---|---|
| GET | `/pickup` | `ordergroup_id` (default: own), `weeks` (default 5) | `{ group_orders: [...] }` of open orders without pickup date, open stock orders and finished orders picked up recently |
| GET | `/pickup/users` | | `{ users: [...] }` all active users with `ordergroup_id`/`ordergroup_name` |
| GET | `/pickup/orders` | `weeks` (default 5) | `{ orders: [...] }` overview of finished orders picked up recently |
| GET | `/pickup/orders` | `ids=1,2,3` | `{ orders: [...] }` those orders with articles and per-ordergroup amounts |
| PATCH/PUT | `/pickup/:order_id` | `comment`, `updates: { goa_id: { attr: value } }`, `update_result_sum` (default true) | `204` |

"Recently" means a pickup date between `weeks` weeks ago and one week from now.
Unknown `/pickup/:id` resources answer `204`.

Behavioural differences between the two versions, pinned by the specs:

* `weeks`: coerced with `.to_i` in both, so it behaves identically (a
  non-numeric value falls back to `0`, not to the 5-week default).
* `comment`: both accept it from the query string as well as the request body.
  v1 skips comments that fail validation (`OrderComment` requires at least
  three characters) and still applies the article updates; v2 attempts the
  create regardless, so an invalid comment aborts the request and any article
  updates sent with it. Blank comments are a no-op in both.
* PATCH transactionality: v1 applies comment and article updates in one
  transaction, so a failed article lookup rolls the comment back as well. v2
  writes the comment outside the update transaction, so a failed article lookup
  keeps the comment.

Specs: `bundle exec rspec plugins/pickup_api/spec` (with `__FOODCOOPS__` in the
routes replaced by the test foodcoop, e.g. `f`, as `docker-entrypoint.sh` does).

This plugin is part of the foodsoft package and uses the AGPL-3 license (see
foodsoft's LICENSE for the full text).

Maintainers
-----------

* Martin Ortbauer (foodcoopsat) -- https://github.com/foodcoopsat/foodsoft
