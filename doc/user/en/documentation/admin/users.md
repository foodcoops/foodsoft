---
title: Managing users
description: >-
  Managing all members, their Foodsoft accounts and ordergroups (menu
  "Administration" > "Users", "Ordergroups", "Workgroups", "Message groups")
---

# Overview

Menu *Administration > Overview*

## Newest users

> A text is still missing here.
{.is-danger}

## Newest groups

> A text is still missing here.
{.is-danger}

# Users

Menu *Administration > Users*

## Viewing the list: managing users

> Descriptions are still missing here.
{.is-danger}

### Name

### Email
Users log in to Foodsoft with their email address and password, as long as the [setting](/en/documentation/admin/settings) *Use usernames* isn't active. The email address is also used for sending Foodsoft messages by email (see [Profile settings: notifications](/en/documentation/usage/profile-ordergroup#messages-notifications), [Messages](/en/documentation/usage/communication)).

### Access to

### Last activity

### Actions

  - Edit
  - Delete

### Search field

Only show users whose name contains the text entered.

> You can't search for email addresses or ordergroups.
{.is-warning}

### Show deleted users

> A description is still missing here.
{.is-danger}

## Creating a new user

Link *Here you can **create** ... users*, or the blue button *Create new user*.

> A description is still missing here.
{.is-danger}

## Viewing details

Click the user's name.

### Person (grey box)
- Member since
- Name
- Email
- Phone
- Attachments: files stored with the user, e.g. a signed membership form
- Last login
- Last activity
- **Access to**: permissions that the member has because of their workgroups (see the section Permissions).

### Settings (grey box)

- Language
- Phone number is visible to other members.
- Email is visible to other members.

### Group subscriptions

- Name and link to the ordergroup
- Names and links of other workgroups (if a member)

### Possible actions
  - **Edit** (see below)
  - **Delete** (see below)
  - **[Send message](/en/documentation/usage/communication)**
  - **Take on identity**: log in as this user. As an administrator, you can put yourself in the user's position, as if you had logged in to Foodsoft with their username and password. To stop, log out of Foodsoft and log in again as an administrator.

## Editing a user

Click *Edit* in the column Actions, or *view the details (click the name) > Edit*.

You can also upload **attachments** here and delete them again. Images (JPEG, PNG) and PDF files are possible.

> A description is still missing here.
{.is-danger}

## Forgotten password

Even Foodsoft administrators can't look up users' passwords if they have forgotten them (unless the administrator set the password themselves and can still remember it), because Foodsoft only stores the passwords in encrypted form. In this case, administrators can only **set a new password**.

## Deleting a user

> A description is still missing here.
{.is-danger}

## CSV export
Export the list of all users in the [CSV table format](/en/documentation/admin/lists).

# Ordergroups

## Creating and editing an ordergroup

> A text is still missing here.
{.is-danger}

**Membership fee**: enter a negative number. See [Deducting membership fees](/en/documentation/admin/finances/accounts#deducting-membership-fees).

**(Last) break from/until**: this is only a note, i.e. you can enter a date in each field, but it doesn't change anything for the member (e.g. the member can still top up their credit and order during the break, and they are charged a membership fee, unless it is set to 0 by hand during the break).

### Removing members from an ordergroup
1. Write down the username(s)
2. Remove the users from the ordergroup
3. Delete the users you wrote down

## Viewing the details of an ordergroup

With
- Administration > Ordergroups > name of the ordergroup
- Administration > Users > user > Group subscriptions

Only the following information is displayed:
- Description:
- Contact:
- Address:
- Members: without links to the individual members. You have to open them with *Administration > Users*.

The fields *Membership fee* and *(Last) break* are only displayed under *Edit*.

Possible actions:
- Edit (see above)
- Delete (see below)
- [Send message](/en/documentation/usage/communication)

## Deleting an ordergroup

> If you aren't sure, it is better not to delete it - there is no undo function!
{.is-danger}

> A text is still missing here.
{.is-danger}

To view the account statement and balance of a deleted ordergroup, see [*Viewing account statements*](/en/documentation/admin/finances/accounts#viewing-account-statements).

# Permissions

## Granting permissions

You can grant permissions either with *Administration \> Workgroups* or for all members at once with *Administration \> Configuration \> Security \> Access to*. It isn't possible to grant permissions only to individual members. Instead, you always have to create a workgroup, give it permissions and then assign members to it. A workgroup can have no members, one member or any number of members. Members can be in any number of workgroups. For examples, see below.

## Viewing permissions

- Choose *Administration \> Workgroups \> workgroup* to view its members
- *Administration \> Users*: the permissions of each user are shown with symbols. To find out what a symbol means, move the mouse over it, and the corresponding text is displayed.

## Types of permissions

### Suppliers

The menu *Articles* is displayed. Members can view and edit suppliers, the stock and stock articles, but not view the suppliers' articles: there is a link to the articles next to the suppliers, but when you click it, a message says that you don't have permission.

### Article database (Articles)

Displayed as the permission "Articles", but called "Article database" when you grant it. The menu *Articles* is displayed, and all its items can be viewed and edited, including *Suppliers* (includes the permission Suppliers).

...

### Order management (Orders)

Displayed as the permission "Orders", but called "Order management" when you grant it.

Allows members to create, edit and receive orders.

Please note that creating a stock order requires at least the permission "Suppliers", or "Article database".

### Pickup days

Members with the permission "Pickup days" see the menu item *Orders > Pickup days*. There, they can click *Download* next to the order and choose *Group PDF*, for example.

Activating the function Pickup days:
- Under *Administration > Workgroups*, you can give the permission "Pickup days" to one or more workgroups.
- Alternatively, you can also grant the permission to all members at once under *Administration > Configuration > Security > By default every member of the foodcoop has access to the following areas*.

### Finances

Displays the whole menu *Finances*, including the submenu *Invoices*.

Allows members to:
- Create Foodsoft transactions
- View the imported bank account
- Settle orders

### Invoices

Displays the menu item *Finances > Invoices*. Without the additional permission "Finances", no other item of the Finances menu is displayed.

Members can create invoices for orders, but they can't adjust or settle orders.

### Administration

Displays the menu "Administration".

Allows members to:
- Manage members
  - Create and delete members
  - View the members' phone numbers and email addresses under *Foodcoop \> Members*, even if they haven't made them visible in the privacy settings of their profile
  - Create and delete ordergroups
  - Create and edit workgroups
  - Create and edit message groups

- Change settings in Foodsoft
  - Finances: create and edit transaction classes and types
  - Links
  - Configuration

> This permission should be split into "Member management" and "Configuration", see also: [https://github.com/foodcoops/foodsoft/issues/825](https://github.com/foodcoops/foodsoft/issues/825)
{.is-danger}

## Examples of typical tasks and permissions
- **Creating** regular **orders**:
  - Order management
  - For stock orders: Suppliers or Article database
- **Looking after suppliers** by foodcoop members: creating/updating the supplier and articles, creating and receiving orders (adjusting them to the amounts actually delivered), entering the supplier's invoices in Foodsoft
  - Suppliers, Article database, Order management, Pickup days, Invoices
- **Producers** who should have access to Foodsoft themselves, to update their articles and create orders there:
  - Suppliers, Article database, Order management
- **Settling orders**: adjusting orders to the amounts actually delivered, balancing transactions for different weights/prices
  - Finances
- **Looking after members**
  - Administration: creating and managing members and ordergroups
  - Finances: topping up credit by hand for new members, emptying it when members leave, deducting membership fees
- **Finance team** with access to the foodcoop's bank account
  - Finances: importing bank account data, paying invoices, manual transactions for the ordergroups' credit

# Workgroups

- Only administrators can add members to workgroups
- Members can leave workgroups themselves ([Profile](/en/documentation/usage/profile-ordergroup))
- User rights (permissions) can only be granted to workgroups
- [Messages](/en/documentation/usage/communication) can be sent to the members

> A text is still missing here.
{.is-danger}

# Message groups

- Members can join and leave message groups themselves under [*Foodcoop > Messages > Join message groups*](/en/documentation/usage/communication)
- [Messages](/en/documentation/usage/communication) can be sent to the members

> A text is still missing here.
{.is-danger}
