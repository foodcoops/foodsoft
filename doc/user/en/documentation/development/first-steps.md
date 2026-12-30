---
title: First steps
description: Installing and developing Foodsoft
---

Foodsoft is freely available software, written in the language Ruby and based on Rails. Its source code is publicly available on the web platform GitHub.

# GitHub repositories

On this platform, you can
- download Foodsoft to
  - install it locally on your computer, to try it out there or to change the source code and test your changes
  - install it on a web server, to make it available to the members of your foodcoop
- create issues if you have found bugs or would like new functions, and also view and comment on other people's issues (e.g. along the lines of: yes, this is relevant to me too)
- upload source code that you have changed or written, as suggestions for changes and extensions (pull requests). Hopefully, the others will approve of them, so that they are "committed" and officially become part of Foodsoft

The following links lead to the GitHub repositories:
- https://github.com/foodcoops/foodsoft – the main branch of Foodsoft. As soon as you register and make changes yourself, you should create a fork for your changes, which is then available at https://github.com/YOUR_GITHUB_USERNAME/foodsoft.
   - Documentation about developing Foodsoft: https://github.com/foodcoops/foodsoft/tree/master/doc
- https://github.com/bankproxy/bankproxy – independent program for the [bank connection](/en/documentation/admin/finances/bank-accounts)

# Installing Foodsoft

## Instructions on GitHub

> Installing it with [Docker](https://en.wikipedia.org/wiki/Docker_(software)) takes fewer steps and less previous knowledge, and is therefore easier than the manual setup.
{.is-info}

- [Manual Foodsoft setup](https://github.com/foodcoops/foodsoft/blob/master/doc/SETUP_DEVELOPMENT.md)
- [Foodsoft setup with Docker](https://github.com/foodcoops/foodsoft/blob/master/doc/SETUP_DEVELOPMENT_DOCKER.md)
{.links-list}

## Additional notes on the installation

- If a step doesn't work, try restarting the computer, e.g. after installing the Docker software.
- Before downloading your Foodsoft branch, run *Fetch Upstream > Fetch and Merge* to bring all files of your branch up to date. Outdated files can lead to errors during the installation.
- Download your branch of Foodsoft with `git clone https://github.com/YOUR_USERNAME/foodsoft.git`. This creates a directory `foodsoft` in the current directory, which contains all the files you need.
- If it doesn't work with your branch, you can also download the Foodsoft master as a ZIP file and unpack it. However, you can then no longer easily upload local changes in the code to GitHub.
- Before installing Foodsoft (whether manually or with Docker), change to the directory after the download: `cd foodsoft` or `cd foodsoft-master`
- Load the database of a foodcoop instead of the test database before starting Foodsoft:
  - Manual installation: *... please add ...*
  - Docker: `docker-compose -f docker-compose-dev.yml run mariadb  mariadb --host=mariadb --password=secret --execute="DROP DATABASE development; CREATE DATABASE development" development < foodsoft_fcname.sql` (not tested yet, see below for more information about importing the database)
- Start Foodsoft:
  - manual installation:  `bundle exec rails s`
  - Docker: `docker-compose -f docker-compose-dev.yml up`
  - Web browser: in both cases, open the URL `http://localhost:3000/`, user: admin, password: secret

## Importing a database

If you have a copy of your Foodsoft database as a file `database.sql`, you can import it into your local installation:

### Manual Foodsoft installation
After installing Foodsoft manually, and if you use a MySQL database:
`mysql -u root -p foodsoft_development < database.sql`

### Docker Foodsoft installation
Both phpMyAdmin and calling mysql directly have problems importing the Foodsoft database directly if it is rather large (which it quickly is; example where it didn't work: the complete export is an SQL file of 510 MB).

> One possibility would be to raise the limits in the Docker environment accordingly, but this requires quite in-depth knowledge. Inserting corresponding lines in `docker-compose-dev.yml` (lines 7 and 8 in the example below) leads to an error when the Docker environment is restarted, and can result in the whole Docker environment no longer running!
{.is-warning}

```
  phpmyadmin:
  image: phpmyadmin/phpmyadmin
  environment:
    - PMA_HOST=mariadb
    - PMA_USER=root
    - PMA_PASSWORD=secret
    - UPLOAD_LIMIT=900M
    - MEMORY_LIMIT=1G
```

So we recommend exporting only the tables that you really need, as described below, and especially leaving out large tables. In the example, this reduced the size of the SQL file from 510 to about 50 MB.

- Export the MySQL database of Foodsoft: in phpMyAdmin, go to the [database of the foodcoop](/en/documentation/admin/datenbank) *foodcoop_...* and export it with the options:
  - Export method: Custom
  - Enclose export in a transaction
  - Disable foreign key checks (?)
  - Tables: untick *Data* for large tables, listed here with their percentage of the data in an example foodcoop instance (those in italics are essential for ordering, so it is better not to leave them out). The space needed can still change when exporting, because binary data is encoded as ASCII characters:
    - documents : 50 %
    - messages : 9 %
    - message_recipients : 6 %
    - *order_articles* : 6 %
    - *group_order_articles* : 6 %
    - action_text_rich_texts : 4 %
    - page_versions : 3 %
    - *financial_transactions* : 3 %
    - *group_order_article_quantities* : 3 %
    - *group_orders* : 2 %
    - *stock_changes* : 1 %
    - mail_delivery_status : 1 %
    - *articles* : 1 %
    - oauth_access_grants : 1 %
    - *article_versions* : 1 % (before Foodsoft 5: *article_prices*)
    - *orders* : 1 %
    - pages : 1 %
  - You can also untick tables that you don't need, e.g. if they cause problems when importing. You can also load individual tables later. In the example, it worked by leaving out the data of the tables *documents, messages and message_recipients*: documents because of the large amount of data, messages because there were problems with the imported data.

  - File name e.g. `foodsoft_fcname.sql`
- Start the local Foodsoft instance, and from the line
  `Starting 018f6f520723_foodsoft_mariadb_1         ... done`
  copy the name of the MariaDB Docker instance, here: `018f6f520723_foodsoft_mariadb_1`
- Open phpMyAdmin of the local instance in the web browser with the URL [localhost:2080](http://localhost:2080)
  - Rename the database *development* to *development_original*
  - Create a new empty database with the name *development*
- Enter the following in a second terminal (don't stop the running Docker instance in the first terminal), with the name of the Docker instance from before after `-i`:
  `docker exec -i 018f6f520723_foodsoft_mariadb_1 mysql -uroot -psecret development < foodsoft_fcname.sql`

### Adapting the settings
The Foodsoft settings in the table *settings* aren't taken over by the import, because the names of the settings (settings > var) contain the name of the foodcoop, but the local installation uses "f" as the name of the foodcoop. In the local database, you can adapt this in phpMyAdmin with the following SQL command, here for the example foodcoop *example*:

```
UPDATE settings
SET var = REPLACE(var, 'foodcoop.example.', 'foodcoop.f.')
WHERE var LIKE 'foodcoop.example.%';
```

> The name of the foodcoop occurs twice (lines 2 and 3) and has to be replaced with the right one in both places!
{.is-warning}

# Ruby on Rails
General introductions to the Ruby framework for web applications:
- https://www.tutorialspoint.com/ruby-on-rails/rails-introduction.htm
- Ruby in 20 Minutes: https://www.ruby-lang.org/en/documentation/quickstart/

# Tools used

- **Ransack** enables the creation of both simple and advanced search forms for your Ruby on Rails application: https://github.com/activerecord-hackery/ransack/blob/master/README.md
- **Simple Form** aims to be as flexible as possible while helping you with powerful components to create your forms: https://github.com/heartcombo/simple_form

# Foodsoft data structure

https://github.com/foodcoop-adam/foodcoop-adam.github.io/blob/developer-docs/design_diagrams/201404-generated_erd_v3.pdf

> Foodsoft is based on a database with > 50 tables. Most of the structure of this database isn't defined in the program code, so you always have to read the code and the database together to know all the available data and its names.
{.is-info}

# Foodsoft file structure

https://github.com/foodcoops/foodsoft/

Where can you find what in the code?

## app/models/
Database specifications: app/models/...
- Limits for the number of characters in input fields
- Validation of input: e.g. unique (a name can only be used once, e.g. for article names)

## app/views/
The individual web pages of Foodsoft are defined here in .haml files. For example, you can find the Foodsoft page `https://foodsoft.example.org/fc-name/finance/balancing` in app/views/finance/balancing. To build the content of the pages, these files use database entries and Foodsoft methods (functions). This is often a good starting point for finding code.

## app/controllers/
This is where data is processed. For example, /app/controllers/orders_controller.rb contains methods for closing orders (finish) and sending them to the supplier (send_result_to_supplier).

## config/
Texts of the English version of Foodsoft: can be edited in `config/locales/en.yml`

> This is only an extract, please feel free to extend it!
{.is-danger}

# API

With the API, external applications can connect to Foodsoft to exchange data or carry out actions in Foodsoft.

There are two versions: use **version 2** for new applications, because only this version knows the [units](/en/documentation/admin/article-units) of Foodsoft 5. Version 1 is still available for existing applications.

You can find a description of all functions of both versions in every Foodsoft installation under `/api-docs`:
- `https://foodsoft.example.org/api-docs`
- http://localhost:3000/api-docs (run `RAILS_ENV=test bundle exec rails rswag` once beforehand to generate the description)

Description of the query strings:
https://github.com/activerecord-hackery/ransack

Setting up OAuth2 access to Foodsoft:
- `https://foodsoft.example.org/...foodcoop.../oauth/applications`
- http://localhost:3000/f/oauth/applications

## Example code

> Coming as soon as it is available ...
{.is-danger}
