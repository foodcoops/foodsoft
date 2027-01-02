---
title: Sharing suppliers with other foodcoops
description: Sharing and synchronising article lists between several Foodsofts
---

If several foodcoops order from the same supplier, only one of them has to maintain the articles. The others import them into their Foodsoft with a link. A supplier with their own Foodsoft or suitable software can also provide their articles this way.

> This function exists since Foodsoft 5. It replaces the program `sharedlists`.
{.is-info}

# Sharing your own articles

> Give all articles that you want to share an [order number](/en/documentation/admin/suppliers#order-number). The other Foodsofts can't import articles without an order number.
{.is-warning}

1. Under *Articles > Suppliers/articles*, click the name of the supplier.
2. Click *Share*. This creates a link.
3. Send the link to the other foodcoops.

![Page of a supplier with the share link](/uploads-en/admin-shared-suppliers-teilen.png)

> Anyone who knows the link can read this supplier's articles and prices without logging in. Nobody can use it to change anything.
{.is-info}

*Stop sharing* makes the link invalid. If you share the supplier again later, a new link is created, which you have to send to everyone again.

# Importing articles

## Setting up the supplier

1. [Create the supplier](/en/documentation/admin/suppliers#creating-a-supplier) if you don't have it yet.
2. Edit the supplier and paste the link you received into *Synchronisation source*.
3. Choose a synchronisation method (see below) and save.

![Fields for synchronising](/uploads-en/admin-shared-suppliers-quelle.png)

| Method | What happens | Suitable for |
| --- | --- | --- |
| **All articles (new are available)** | All articles are imported. New ones can be ordered immediately. | small suppliers whose entire range you order |
| **All articles (new are unavailable)** | All articles are imported. New ones can only be ordered once you have set them to available. | small suppliers from whom you choose a selection |
| **Choose articles to import** | You pick individual articles. Only these are updated. | wholesalers with many articles |

> The first two methods can import at most 200 articles, unless your server is configured differently. For longer lists, use the third one.
{.is-info}

## Synchronising

Open the supplier's article list and click *Synchronise*. Foodsoft compares the articles by their order number and shows you what is new and what has changed. Nothing is imported until you click *Synchronise all*.

![New articles before importing](/uploads-en/admin-shared-suppliers-synchronisieren.png)

- Categories aren't included. Choose them yourself for new articles.
- Articles that no longer exist in the source are kept in your Foodsoft. Delete them yourself or set them to unavailable.
- Your own changes to imported articles are overwritten the next time.

## Choosing individual articles

With the method *Choose articles to import*, the article list has the button *Import article*. Search by name and click *import* next to the articles you want. After that, *Synchronise* only updates the articles that you have imported.

## Synchronising daily

If you tick *Synchronise automatically (daily)*, changes are imported every day without anyone checking them.

> The first time, synchronise manually and check the articles. Only then turn on daily synchronisation.
{.is-success}

See [Updating articles](/en/documentation/admin/suppliers#updating-articles) for what happens to open and closed orders when an article changes.

# Articles from other software

The source doesn't have to be a Foodsoft. It can also be a file in JSON format on a web or FTP server, with the same structure as the data behind a share link. The address then starts with `https://` or `ftp://`.

> The method *Choose articles to import* only works if the server also supports searching.
{.is-info}
