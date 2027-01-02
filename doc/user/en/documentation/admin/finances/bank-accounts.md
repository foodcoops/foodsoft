---
title: Linking a bank account to Foodsoft
description: >-
  Automatically recording new and existing bank transfers (menu:
  "Finances" > "Bank accounts")
---

# Introduction

## What does the bank connection make possible?

Foodsoft can optionally be connected to a bank. Once this is set up, Foodsoft can import the transactions of the association's bank accounts, pay invoices and mark them as paid.

This has the following advantages:
- Foodsoft can automatically recognise **members' transfers** to the association's bank account by their payment references and assign them to the ordergroups. So you no longer have to credit order credit or membership fees, for example, to the ordergroups in Foodsoft by hand.
- You can pay **invoices** directly from Foodsoft. Foodsoft recognises transfers that you make in your online banking, assigns them to the invoice and marks it as paid.
- Internal cross-references called **financial links** are created (partly) automatically. They link transactions to each other, so that you can trace them at any time. If all bank transactions, financial transactions and invoices are linked with a financial link, you have traceable (simple) double-entry bookkeeping.
    - This saves you external accounting software or writing everything down twice.
    - Together with separate financial transaction types, such as trust and association, this makes clean bookkeeping possible with only one bank account.
- **Several bank accounts** are supported too.

> Foodsoft is connected to the bank by separate software outside of Foodsoft. It is called **Bankproxy**, and you can view and develop it here:
> https://github.com/bankproxy/bankproxy
{.is-info}

## Supported banks

Depending on the bank and on how well the bank connection supports it, the bank transactions are imported manually/semi-automatically or automatically.

> As there is still no common standard for communicating with online banking systems, and with few exceptions the communication isn't documented or public, the bank connection has to be adapted for each bank. This is usually done by "listening in" on the communication between the web browser and the online banking server and requires quite some expert knowledge.
{.is-info}

The [Bankproxy documentation](https://bankproxy.github.io/connectors/) lists the supported banks. So far, they are mostly Austrian. If your bank isn't among them, [a connection has to be created for it first](#how-can-a-connection-for-a-new-bank-be-created).

Depending on the bank, the import works in one of two ways:

- **Fully automatic**: Foodsoft regularly imports the transactions in the background. The connection to the bank has to be [confirmed again](#automatic-import) from time to time.
- **Semi-automatic**: a member with finance permissions starts the import with *Finances > Bank accounts > Import*. This usually requires two-factor authentication.

### Implementation with Bankproxy

Foodsoft is connected to banks by independent software called *Bankproxy*, which can in principle also be used by other systems (e.g. ordering software other than Foodsoft).

The adaptations for each bank are in the Bankproxy subdirectory `tasks`:

https://github.com/bankproxy/bankproxy/tree/main/src/tasks

### How can a connection for a new bank be created?
Bankproxy imitates the communication between the online banking and the bank server. If someone has access to the online banking, they can follow and analyse this communication (HTTPS GET/POST requests) with the network analysis in the browser's developer tools. From this, a TypeScript script can be created that carries out the steps needed for the bank connection (authentication, fetching new transactions, making transfers). It helps to install Foodsoft and Bankproxy locally for this.

## Financial links

Bank transactions can be linked to
- [Foodsoft account transactions](/en/documentation/admin/finances/accounts)
- [Invoices](/en/documentation/admin/finances/invoices)
- other bank transactions

Foodsoft creates most of these links automatically. In some cases, it can be useful or necessary to create or edit them by hand.

## Payment references

If a payment reference is entered in the field *payment reference* or *description* of a bank transfer, Foodsoft can automatically assign the incoming payments to the members' accounts after importing the bank transactions, and create the corresponding transactions.

> Using payment references saves your foodcoop a lot of work!
{.is-success}

Each member can find their payment reference calculator in the [dropdown menu of the profile name](/en/documentation/usage/profile-ordergroup).

> The menu item *Payment reference calculator* is only displayed once [*financial transaction classes and types*](/en/documentation/admin/finances/accounts) with at least one short name of a transaction type have been created, at least one bank account has been added, and you have logged out of Foodsoft and logged in again after that.
{.is-info}

More information about payment references:
- [Payment reference calculator](/en/documentation/usage/profile-ordergroup#payment-reference-calculator) How members can create their payment references, examples, common mistakes
- [Transaction classes](/en/documentation/admin/finances/accounts) What has to be set up so that payment references can be used
- [Adding the recipient name of the foodcoop's bank account and a QR code](/en/documentation/admin/setting-javascripts) Since 2025, the name of the recipient has to be verified for bank transfers. With this extension, you can add the name. You can also display a QR code to scan with the online banking app, so that the details of the transfer (recipient, IBAN, amount, payment reference) are filled in automatically.
{.links-list}

# Setting up a bank account in Foodsoft

Setting up a bank account in Foodsoft takes the following steps:
1. Create a bankproxy
1. Create a bank gateway
1. Create a bank account

These steps have to be carried out for each bank account, as described below.

> You can also set up several bank accounts.
{.is-info}

> If the IBAN of a bank account changes, you have to set up a new bankproxy!
{.is-warning}

## Creating a bankproxy

1. Open the admin page of your Bankproxy, e.g. `https://bankproxy.example.org/admin`. If you don't run it yourselves, the operator of your Foodsoft server can give you the address.
1. Click *Authorize*
1. Under *Create*, enter a name (e.g. Foodcoop XY current account) and choose the type that matches your bank.
1. Depending on the type, you then have to fill in the additional fields. They are documented at https://bankproxy.github.io/connectors/.
1. After you click *Create*, the credentials are displayed. You need the part next to *Authorization:* in Foodsoft. It starts with *Basic*, followed by a space and a string of letters and numbers with an = at the end. You can copy it to the clipboard right away.

## Creating a bank gateway
Now you have to create a new bank gateway in Foodsoft under *Administration > Finances*.
- Choose any *Name* (e.g. current account).
- As the *URL*, enter the address of your Bankproxy, e.g. `https://bankproxy.example.org`, and
- under *Authorization-Header*, paste the text you copied to the clipboard in the previous step.
- If an automatic import is possible (this depends on the bank), you can enter the user who configures the access under *User for the automatic import*. They also get an email if an automatic import fails. Otherwise, you can leave the field empty.

## Creating a bank account

To create a bank account, you need administrator permissions. Choose *Administration > Finances > Add new bank account*. A dialog opens with the following self-explanatory fields:
- Name\*,
- IBAN\*,
- Description
- Balance: enter the current balance of the bank account here once. Foodsoft needs it to calculate and display the current balance from future transactions.
- Bank gateway: choose the bank gateway you created before.
- Import start date: from when on the bank should send transactions. If you leave the field empty, it is the last 12 months. It only has an effect as long as nothing has been imported yet.

![Creating a bank account](/uploads-en/admin-finances-bank-accounts-konto-anlegen.png)

*Create Bank account* creates the bank account in Foodsoft.

> You don't have to enter the online banking login details for the bank account until you import the bank data, see below.
{.is-info}

> If you haven't done so yet, you should also set up [transaction classes and types](/en/documentation/admin/finances/accounts), so that you can use payment references.
{.is-info}

## Setting up the payment of invoices

So that you can [pay invoices from Foodsoft](#paying-invoices), Foodsoft has to know from which bank account they are paid:

1. Under *Administration > Finances*, edit the category in the supplier categories, e.g. *Consumption*, and choose the bank account.
2. Enter the category and the IBAN for each [supplier](/en/documentation/admin/suppliers#iban).

## Special cases

### Linking another Foodsoft instance

You can also create a dummy bank connection to link another Foodsoft instance, e.g. that of an umbrella organisation with which your foodcoop has credit:

#### 1. Getting the OAuth data of the Foodsoft to be linked

> For this, you need admin permissions for the Foodsoft that you want to link.
{.is-warning}

In the Foodsoft that you want to link, click Administration -> Configuration -> Apps (top right). Create a new application\* or open an existing Foodsoft application, if there is one (click its name). You need the **application ID** and **secret** for the next step.

\* Example data for a new application:
- Name: `Foodsoft`
- Redirect URI:
  `https://foodsoft.example.org/`
  `https://bankproxy.example.org/callback`
- Confidential: false (not ticked)
- Scopes: leave empty

#### 2. Configuring Bankproxy

Open the Bankproxy admin interface (e.g. `https://bankproxy.example.org/admin`) and click `Authorize`. Under *Create*, enter any name and choose `net.foodcoops.foodsoft` as the *Type*. Additional fields then appear, which you fill in as follows:
- IBAN: a dummy IBAN, e.g. `ZZ75FOODSOFT`
- InstanceURL: e.g. `https://foodsoft.example.org/umbrella`
- OAuthClientId: application ID from the step above
- OAuthClientSecret: secret from the step above

After you click Create, the Bankproxy credentials appear below. Copy the text next to *Authorization*, because you need it in Foodsoft.

#### 3. Creating a bank gateway in your Foodsoft

Open your Foodsoft and click Administration → Finances. Click *Add new bank gateway* at the top right and enter the following data:
- Name: e.g. umbrella organisation
- URL: e.g. `https://bankproxy.example.org`
- Authorization-Header: the text copied above, starting with (and including) *Basic*
- User for the automatic import: the person who will later click "Import" (usually yourself).

#### 4. Creating a dummy bank account in your Foodsoft

Also under Administration → Finances: click *Add new bank account* at the top right.
- Name: e.g. umbrella organisation credit/membership fee
- IBAN: `ZZ75FOODSOFT` (or similar, dummy)
- Bank gateway: choose the gateway you have just created.

#### 5. Importing transactions and balance

Under Finances → Bank accounts, you should now see several bank accounts, if you have also connected your own bank account to Foodsoft. Choose the new one and click Import at the top right. Confirm with *Get Access*. The transactions and the balance should now be imported.

> If there are several financial transaction classes in the linked Foodsoft (e.g. order credit and membership fee credit), the "balances" of these classes are added up during the import, even if the membership fee shouldn't actually count as credit.
{.is-warning}

> The import probably doesn't run automatically every day, so you have to click Import by hand.
{.is-info}

#### 6. Using it

Now you can, for example, link the outgoing membership fee transfers from your bank account to the corresponding incoming payment in your account with the umbrella organisation, and do the same for credit transfers.

Your credit with the umbrella organisation now also shows up in the financial report, which you can generate under Finances → Overview → Create report (top right).

# Importing and processing bank transactions

## Import

![Bank transactions of a bank account](/uploads-en/admin-finances-bank-accounts-bankkonto.png)

With most bank connections, the transactions aren't imported automatically. You have to do this in Foodsoft every time there are new bank transactions. Only the transactions that have been added since the last import are imported.

1. *Finances \> Bank accounts \> choose the bank account \> Import*: enter the online banking login details (which ones depends on the bank). With the option "Remember", the browser remembers your login details, and you don't have to enter them again next time.
2. A request for approval should appear in your bank's app on your smartphone, depending on the bank with a code that is also displayed in Foodsoft. Please give this approval in the bank's app with your PIN, fingerprint or similar.
3. New transactions are imported into Foodsoft, and the number of transactions is displayed. The transactions aren't processed yet: during the import, no Foodsoft transactions are created for members, no invoices are marked as paid, and no financial links are created. You can tell by the green buttons *Add link* in the column Financial link.
4. *Finances > Bank accounts > Assign transactions*: this function creates Foodsoft transactions based on the payment references in the transfers, marks invoices as paid, and assigns the newly imported transactions to the corresponding transactions and invoices with financial links, as described below.

### Automatic import

If your bank supports it and a *User for the automatic import* is set for the bank gateway, Foodsoft imports the transactions itself. If this fails, e.g. because the bank's approval has expired, this user gets an email. They then click the arrow next to *Import* for the bank account and *Reconfigure and import*, and approve the connection again. Administrators can do this too.

## Paying invoices

1. Open *Finances > Invoices > Show unpaid invoices*
2. Tick the invoices that you want to pay. The checkbox is only there if [payment has been set up](#setting-up-the-payment-of-invoices).
3. Click *Pay selected invoices*
4. Approve the transfers with the bank

Pay invoices separately if they are paid through different bank gateways. They are marked as paid as soon as the transfer has been imported and assigned to the invoice with *Assign transactions*.

## Assigning transactions

The function *Finances \> Bank accounts \> Assign transactions* does the following:

- Creates financial links automatically
- Tops up credit
- Marks invoices as paid

In the following cases, the function "Assign transactions" creates a financial link for bank transactions:
- The transaction contains a **payment reference**: a corresponding Foodsoft account transaction is created, which credits the amount(s) to the ordergroup
- The transaction can be assigned to an invoice: the **invoice is marked as paid**, see below.

If a transaction isn't recognised (e.g. because the payment reference is wrong or the invoice data doesn't match), nothing happens, and the green button *Add link* stays under Financial link. In this case, you should create a financial link by hand, see below.

> Payment references can *not* be used for refunds. For example, if a member should get back a membership fee of 10 euros that they transferred by mistake, and `FS123.456M-10` is used as the payment reference (the member used the code `FS123.456M10` for their transfer), this transaction is unfortunately **not** assigned, and no 10 euros are deducted from the member's credit. But assigning it by hand as described below is quite quick.
{.is-warning}

## Foodsoft invoices

Automatically with *Finances > Bank accounts > Import > Assign transactions*:
- The bank transaction is linked to the [invoice](/en/documentation/admin/finances/invoices) with a financial link.
- The invoice is marked as paid with the corresponding date and thus disappears from the list *Finances > Overview > Unpaid invoices*.

### Criteria for the assignment

What exactly is checked and has to be identical so that the transfer is assigned to a Foodsoft invoice:

1. The supplier's **IBAN** is used to find open invoices. The IBAN has to be entered in Foodsoft under [*Articles > Suppliers*](/en/documentation/admin/suppliers), with *Edit* in the field *IBAN* of the supplier.
2. For each **invoice number** of the [invoices](/en/documentation/admin/finances/invoices), Foodsoft checks whether it occurs in the payment reference.
3. The sum of the invoices that "match" by their invoice numbers in step 2 has to equal the **amount transferred**.

If all three criteria are met, a financial link is created and the invoice(s) are marked as paid.

> **Spaces** in the invoice number shouldn't be a problem, e.g. invoice number "2020-1 to 3" in Foodsoft and a transfer with the payment reference "Invoices 2020-1 to 3" is OK.
{.is-info}

> If there are **several unpaid invoices from the same producer**, the sum of the invoices is displayed. You can pay this sum with a single transfer, stating all the invoice numbers in the payment reference. The invoices are marked as paid and all assigned to the joint transfer.
{.is-info}

### Examples of the automatic recognition of invoice numbers

Suppose there are invoices with the following invoice numbers:

+ a. "1"
+ b. "3"
+ c. "2020-10"
+ d. "#789"

The following invoices would be assigned to these payment references:

- "1" (a)
- "Invoice 1" (a)
- "Inv. no. \#1" (a)
- "Something 123" (a) and (b)
- "InvNo: 1, 3" (a) and (b)
- "No. 333" (b)
- "2020-10" (a) and (c)
- "#789" (d)
- "789" nothing

### Assigning invoices by hand

If the automatic assignment didn't work because one or more of the criteria above weren't met, you should assign the invoice by hand instead:

1. *Finances \> Bank accounts \> transaction for the invoice \> Add link \> Add invoice* \> choose the corresponding invoice from the list (you may have to enlarge the window or switch to full screen with F11 to see the "Save" button). Repeat this step if you want to link several invoices.
2. *Show financial link \> choose the invoice \> Edit, Paid on*: enter the current date
3. *Finances \> Overview \> Unpaid invoices*: check that the invoice you marked as paid by hand no longer shows up there

## Creating or editing financial links by hand

If a transaction has no payment reference or a [wrong one](/en/documentation/usage/profile-ordergroup) (e.g. typing error, code changed by the member in an invalid way, transfer with a paper form, new member without a Foodsoft login yet, ...), you have to create a financial link and a Foodsoft account transaction (crediting the amount to the ordergroup's Foodsoft account) by hand.

The assignment can also fail for invoices, e.g. because of a different invoice amount, IBAN or payment reference, so that you have to create a financial link and mark the invoice as paid by hand.

You can also extend an existing financial link to assign several bank transactions to an invoice, e.g.
- if an invoice was paid with several transfers
- if the supplier transferred a refund afterwards

The following functions are available under *Finances > Bank accounts* in the column *Financial link* with the button *Add link* (or, if a link has already been created, with the link *Show*):

![Functions of a financial link](/uploads-en/admin-finances-bank-accounts-neue-kontotransaktion0.png)

### Add bank transaction

Links another bank transaction, e.g. if an invoice was paid in several instalments.

### Add financial transaction

Choose one from the list of financial transactions. It may take a little longer to load the list if the foodcoop already has many transactions.

### Creating a new financial transaction with a financial link

*New financial transaction* (part of *Add financial transaction*): creates a Foodsoft account transaction and its financial link. This is much more convenient than creating a financial transaction first and then adding it to the financial link. You can use it, for example, if there is a bank transfer for credit without a payment reference or with a wrong one.

![Creating a new financial transaction, step 1](/uploads-en/admin-finances-bank-accounts-neue-kontotransaktion1.png)

![Creating a new financial transaction, step 2](/uploads-en/admin-finances-bank-accounts-neue-kontotransaktion2.png)

If possible, the ordergroup is preselected based on the IBAN, if there has been an assignment before. You can also create several transactions one after the other, e.g. for different transaction classes for order credit/membership fee. For each further transaction, the rest of the transferred amount that hasn't been booked yet appears automatically.

### Add invoice

Choose one from the list of invoices.

## Showing incomplete financial links

The Foodsoft link `.../finance/links/incomplete` displays a list of incomplete financial links, i.e. those whose balance isn't zero. You can't reach this page through a menu item or a link on another page.

## Other bank transactions

In addition to the bank transactions mentioned so far, there are some that are neither credit top-ups nor invoices from producers, for example:

- Bank charges
- Storage room: rent, electricity, heating, internet, insurance, …
- Purchases: equipment, consumables such as light bulbs, etc.
- …

These are often direct debits, i.e. fixed amounts are collected from the foodcoop's bank account every month, quarter or year. So that you can also assign invoices to these transactions with financial links for correct bookkeeping, it makes sense to create suppliers and invoices for them too, e.g.

- Housing cooperative: collection of the monthly rent for the storage room
- Electricity supplier for the storage room: monthly collection of the instalment
- Bank, for the quarterly account management fees
- Miscellaneous, for irregular expenses

### Example

The housing cooperative that rents out the storage room collects 200 euros of rent from the foodcoop's bank account every month.

1. Create a **supplier** "Housing cooperative" in Foodsoft with the category "Operating costs".
2. After a year, the foodcoop creates a (fictitious) annual **invoice** in Foodsoft for the supplier "Housing cooperative" for 12 x 200 = 2,400 euros, with invoice date = paid-on date = end date of the billing period, and an invoice subject, e.g. for the period: `October 2019 to September 2020`. It would be even better to use the annual statement and its period.
3. Under *Finances \> Bank accounts*, click "Add link" for one of the 12 debits (still without a financial link), add an invoice and choose the invoice you have just created, then
4. use *Add bank transaction* to **assign** the other 11 debits **to the same financial link** too.
