---
title: Guide to the Foodsoft documentation
description: How to edit the pages of this Foodsoft documentation
---

This guide applies to all parts of the documentation. It should help to achieve a consistent standard of wording and layout.

# Contributing

The documentation is on GitHub together with the source code of Foodsoft, in the folder [doc/user](https://github.com/foodcoops/foodsoft/tree/master/doc/user). Each page is a text file there in the format [Markdown](https://vitepress.dev/guide/markdown). To change something, you need a free [GitHub](https://github.com/signup) account.

> Do you only want to point out a mistake or a missing description? Then create an [issue](https://github.com/foodcoops/foodsoft/issues) on GitHub.
{.is-info}

## Editing a page in the web browser

1. On GitHub, open the folder [doc/user/en](https://github.com/foodcoops/foodsoft/tree/master/doc/user/en) and the file of the page in it. The path of the file corresponds to the address of the page: you can find `/en/documentation/usage/order` in `en/documentation/usage/order.md`.
1. Click the pencil at the top right (*Edit this file*). The first time, GitHub offers to create your own copy of Foodsoft (*fork*). Confirm this.
1. Edit the text. Under *Preview*, you see a preview, but without the coloured boxes.
1. Click *Commit changes...*, describe briefly what you have changed, and propose the change (*Propose changes*).
1. Create a pull request with *Create pull request*. This is how you ask for your change to be included. It is reviewed and then appears in the documentation.

## Editing the documentation on your own computer

For larger changes, it is more practical to edit the documentation on your own computer. There, you can also see exactly what it will look like later. You can find instructions in the [README file of the documentation](https://github.com/foodcoops/foodsoft/blob/master/doc/user/README.md).

# Structure

## Creating a new page

If you want to create new pages and/or move content from one page to another, please discuss this in an [issue](https://github.com/foodcoops/foodsoft/issues) beforehand.

Each file starts with the title and description of the page. The title is automatically displayed above the text and doesn't have to be repeated there:

```md
---
title: Ordering
description: Overview and instructions for ordering and picking up
---
```

So that the new page shows up in the menu, it has to be added to the file `doc/user/.vitepress/sidebar/en.json`.

# Texts

> A single line break in the text is also a line break on the page. So write each paragraph in a single line. An empty line starts a new paragraph.
{.is-info}

## References to menu items, buttons and links in Foodsoft

Write *Foodsoft menu item > submenu item* in italics

Also use this for buttons and for combinations of menu + buttons/links: *Foodsoft menu item > submenu item > name of the button*

Examples:
- *Administration > Users*
- *Administration > Users > Create new user*

## Using the boxes

A box is a quote: each line starts with `>`. The line directly below it determines the colour. Without it, it stays a simple quote:

```md
> Entering a phone number is optional.
{.is-info}
```

If the box ends with a list or a code block, it isn't coloured.

### Quote

For examples or personal recommendations.

Example:

> If you order two units, for example, and then remove one and then another one, the total value of the order is zero.

### Info

Marked with: `{.is-info}`

Example:

> Entering a phone number is optional.
{.is-info}

### Success

Marked with: `{.is-success}`

Examples:

> This function is particularly suitable for ...
{.is-success}

> This function was added to Foodsoft ...
{.is-success}

### Warning

Marked with: `{.is-warning}`

Example:

> Deleting a supplier can't be undone.
{.is-warning}

### Error

Marked with: `{.is-danger}`

- Known bugs or shortcomings of Foodsoft, ideally with a link to the corresponding GitHub issue
- Notes about parts of the documentation that are missing or have to be revised
- Change it to *Success* when it is done

Examples:

> Foodsoft doesn't have this function yet (see [GitHub issue](https://github.com/foodcoops/foodsoft/issues)).
{.is-danger}

> A description and a screenshot are still missing here.
{.is-danger}

## Links to other pages of the documentation

Enter the address without the beginning and without `.md`, if necessary with the heading after a `#`:

```md
[Settling an order](/en/documentation/admin/orders#settling-an-order)
```

If you change a heading, its address changes too. Please then adapt the links that lead there.

## Links to external pages

Possible/welcome:
- GitHub, ...

Not wanted/to be avoided:
- Pages that aren't accessible to everyone, e.g. a forum that requires a login
- Pages that are only intended for foodcoops in a certain country
- Foodcoops
- Suppliers

## Gender-neutral language

Use gender-neutral terms, and "they" for individual people. Example: *The user can change their password.*

# Images

## Folder and file names

- Please put images in the folder of the language, so `doc/user/public/uploads-en/` for English pages. A picture has the same file name in every language.
- File name: `folder-subfolder-page-image.png` or `.jpg`, in lower case and with hyphens

Examples:
- `admin-orders-bestellung-anlegen-endaktion.png`
- `usage-order-bestellen.png`

This is how you insert an image in a page, with a maximum width if necessary:

```md
![Creating an order](/uploads-en/admin-orders-bestellung-anlegen-endaktion.png){width=400}
```

## Foodsoft screenshots

Most screenshots are created by a script that fills a Foodsoft with example data. This way, all images look the same and can be repeated for other languages and new versions. You can find instructions in the [README file of the script](https://github.com/foodcoops/foodsoft/blob/master/doc/user/scripts/screenshots/README.md).

If you take a screenshot yourself, please note:

- Foodsoft instance: https://demo.foodcoops.net/
- Width of the browser window: 1000 pixels (inside)
- Names of real users and suppliers: make them unreadable (grey them out); preferably, use made-up names in the demo instance
- preferred image format: PNG (.png)
