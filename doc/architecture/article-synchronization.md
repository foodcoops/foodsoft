# Synchronizing articles

How a supplier's articles get into Foodsoft from another Foodsoft, from a server or from a file. For the article fields themselves, see [Articles, versions and units](articles-and-units.md).

## Overview

```mermaid
flowchart LR
    other["Other Foodsoft<br>(share link)"] -->|HTTP| compare
    server["JSON file<br>on a server"] -->|HTTP or FTP| compare
    file["Uploaded file<br>(e.g. CSV)"] --> compare
    compare["Compare with<br>existing articles<br>(Supplier)"] --> preview["User checks<br>and corrects"]
    preview --> save["Save<br>(SupplierSyncService)"]
    compare -->|"daily, without check"| save
```

All sources go through the same comparison and the same saving. Data is only ever pulled: the receiving foodcoop fetches it, and nothing is sent back.

Sharing between Foodsofts replaces [sharedlists](https://github.com/foodcoops/sharedlists), a separate application. It had to be connected to the same database server, and every change to the article fields had to be made in both applications.

## Fields in `suppliers`

Foodcoop that shares:

| Field | Meaning |
| --- | --- |
| `external_uuid` | Part of the share link. Set while the supplier is shared, otherwise empty. Sharing again creates a new one, so old links stay invalid. |

Foodcoop that receives:

| Field | Meaning |
| --- | --- |
| `supplier_remote_source` | Address the articles are fetched from: a share link, or a JSON file with the same structure (`http`, `https` or `ftp`). |
| `shared_sync_method` | What happens with articles that don't exist here yet, see below. Required if there is a `supplier_remote_source`. |
| `remote_auto_sync` | Synchronize daily without a check by a user. |

`remote_order_method` and `remote_order_url` have nothing to do with this, despite their names. They determine how orders are sent to the supplier.

### `shared_sync_method`

| Value | New articles |
| --- | --- |
| `all_available` | are added and can be ordered immediately. |
| `all_unavailable` | are added, but have to be made available first. |
| `import` | are only added if a user picks them in the search. Synchronizing manually then only requests the order numbers that already exist here. Careful: `remote_auto_sync` doesn't do that yet and treats all others as new articles. |

`import` is meant for wholesalers with thousands of articles. The other two fetch everything at once. So that this doesn't get too slow, synchronizing manually is refused if there are more articles than `shared_supplier_article_sync_limit` (default: 200).

## Sharing

The articles are provided by the API at `/<foodcoop>/api/v2/shared_suppliers/{uuid}/articles`, see `Api::V2::ArticlesController`.

- **There is no login.** Whoever knows the link can read all of the supplier's articles, including those that are unavailable. Stock articles aren't included.
- **No ids are sent**, as they mean nothing in another database. This is also why the category is missing: each foodcoop has its own.

## Comparing

`Supplier#sync_from_remote` and `Supplier#sync_from_file` return the changed, removed and new articles. They don't save anything.

- **Articles are matched by `order_number`.** From a remote source, articles without one are skipped. If the number changes, the article counts as new. In an uploaded file, the article id is used instead if the file was exported from the same Foodsoft.
- **The source wins.** Changes made by the receiving foodcoop are overwritten if the field is compared.
- **Only the fields in `Article#unequal_attributes` are compared.** `availability` and the category aren't: each foodcoop decides on them for itself once the article exists.
- **Articles missing in the source are kept.** Only when uploading a file, the user can choose to have them deleted.

## Saving

`SupplierSyncService#persist` saves everything in one transaction: if one article is invalid, nothing is saved. The usual [versioning rules](articles-and-units.md#article-versioning) apply, so orders that have ended keep their data.

- **Manually:** the user sees all changes in a form first, can correct them and choose the missing categories.
- **Daily:** the task `foodsoft:remote_sync_suppliers` (scheduled in `config/schedule.rb`) saves without asking. As an article needs a category, a new article from another Foodsoft makes the whole synchronization of this supplier fail, until somebody synchronizes manually.

## When you add a field to `article_versions`

- The API sends all columns of `article_versions` automatically, unless their name ends in `_id`. So check whether the field may be public.
- **A Foodsoft that doesn't know the field yet can't synchronize any more**, as it tries to assign everything it receives.
- Add the field to `Article#unequal_attributes`, otherwise it is only set for new articles and never updated.
- Add it to the import and export of files (`FoodsoftFile`, `ArticlesCsv`) and to `ExternalArticle` in `spec/swagger_helper.rb`.

## Leftovers from sharedlists

`Article#shared_article`, `articles.shared_updated_on` and the setting `shared_lists` no longer have any function. Don't use them.
