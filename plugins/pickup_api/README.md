FoodsoftPickupApi
=================

JSON API used by the pickup and distribute apps. It was extracted from
`app/controllers/api/v1/pickup_controller.rb` without changing the API.

Enable it in foodsoft's Gemfile (enabled by default in this fork):

```Gemfile
gem 'foodsoft_pickup_api', path: 'plugins/pickup_api'
```

Endpoints (below `/:foodcoop/api/v1`, any valid OAuth token):

| Method | Path | Params | Response |
|---|---|---|---|
| GET | `/pickup` | `ordergroup_id` (default: own), `weeks` (default 5) | `{ group_orders: [...] }` of open orders without pickup date, open stock orders and finished orders picked up recently |
| GET | `/pickup/users` | | `{ users: [...] }` all active users with `ordergroup_id`/`ordergroup_name` |
| GET | `/pickup/orders` | `weeks` (default 5) | `{ orders: [...] }` overview of finished orders picked up recently |
| GET | `/pickup/orders` | `ids=1,2,3` | `{ orders: [...] }` those orders with articles and per-ordergroup amounts |
| PATCH/PUT | `/pickup/:order_id` | `comment`, `updates: { goa_id: { attr: value } }`, `update_result_sum` (default true) | `204`; all changes are applied in one transaction |

"Recently" means a pickup date between `weeks` weeks ago and one week from now.

Specs: `bundle exec rspec plugins/pickup_api/spec` (with `__FOODCOOPS__` in the
routes replaced by the test foodcoop, e.g. `f`, as `docker-entrypoint.sh` does).

This plugin is part of the foodsoft package and uses the AGPL-3 license (see
foodsoft's LICENSE for the full license text).
