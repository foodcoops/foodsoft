---
title: Configuration
description: >-
  Explanation of the global/administrative settings of Foodsoft (menu:
  "Administration")
---

# Users, ordergroups, workgroups and message groups

See [Managing users](/en/documentation/admin/users).

# Email problems

If emails to members or suppliers can't be delivered, Foodsoft creates an entry here.

# Finances

## Financial transaction classes and types

> A text is still missing here.
{.is-danger}

See also [Accounts](/en/documentation/admin/finances/accounts).

## Bank accounts and gateways

> A text is still missing here.
{.is-danger}

See also [Bank account](/en/documentation/admin/finances/bank-accounts).

# Links

Manage the links in the Foodsoft menu "Links".

![The menu "Links"](/uploads-de/admin-settings-links-menue.png)

## Example

![Example of links](/uploads-de/admin-settings-links-example.png)

# Configuration

> A detailed description of the individual settings is still missing here.
{.is-danger}

## Foodcoop

- Name
- Street
- Postcode
- City
- Country
- Email
- Phone
- Homepage

## Finances

- Foodcoop markup
- Default VAT

- Minimum balance: minimum available credit(?) needed to be able to order; empty = zero
- Charge members manually
- Use IBAN
- Use financial links & foodcoop transactions: see [Accounts](/en/documentation/admin/finances/accounts)
- Use self-service: when picking up, members can enter for themselves what they have taken, and create transactions for their own ordergroup, see [Self-service](/en/documentation/usage/order#self-service)
- Ordering schedule
- Box-fill phase from
- Order ends
- Box-fill phase

## Tasks

- Periodic tasks
- Apple points

## Messages

- Sending email
- From address
- Reply-to address
- Messages
- Mailing-list
- Mailing-list subscribe

## Layout

- Page footer - you can also [insert JavaScripts here that adapt the content of pages](/en/documentation/admin/setting-javascripts).
- Custom CSS
- PDF documents
  - Font size
  - Page size
  - Page breaks
  - Put each ordergroup on a separate page
  - Put each article on a separate page

## Language

- Default language
- Ignore browser language
- Time zone
- Currency
  - add space

## Security

- Access to: by default, every member of the foodcoop has access to the following areas, see [Permissions](/en/documentation/admin/users#permissions)
- API keys

## Other

- Enable polls
- Enable wiki
- Use usernames
- Profile data visible to others by default: when a new user is created, their phone number and email address are visible to other members, until they change this in their [profile](/en/documentation/usage/profile-ordergroup#privacy).
- Tolerance is costly: make the most of the tolerance to order the largest possible amounts
- Distribution strategy: what should happen if less was delivered than ordered?
  - *First distribute to those who ordered first*: Foodsoft assigns the articles in the sequence in which they were ordered. Those who ordered last get less or nothing.
  - *No automatic distribution*: the ordered amount stays entered for everyone. You agree among yourselves who gets less, and enter it afterwards, e.g. with [self-service](/en/documentation/usage/order#self-service).
- Disable invites
- Disable members list: *Foodcoop > Members* is hidden
- Documentation URL
- Tracking code
- Enable documents
  - Allowed extensions
  - Use printer

## List

All settings displayed together in one list.

## Apps

# Login page and dashboard

## Adapting the Foodsoft login page

You can adapt the login page of Foodsoft to your foodcoop by creating a wiki page with the title **Public\_frontpage**. The content of this wiki page could be, for example:

```
=== Foodcoop XY ===

Please log in with your login details
to get access to our Foodsoft.

Access is only possible for members of the foodcoop XY.

If you are not a member yet, you can become a trial member at
...(web link)... and get access that way.
```

## Adapting the dashboard (start page)

Create a wiki page with the title **Dashboard**. It is displayed as the first block on the dashboard.

So that this wiki page is easier to find and edit, you can insert the following text at the end of the page, for example (please adapt the link to your foodcoop):

```
<p style="font-size:8px">
''This text can be edited on the wiki page
[https://foodsoft.example.org/...(foodcoop name).../wiki/Dashboard Dashboard]''
</p>
```
