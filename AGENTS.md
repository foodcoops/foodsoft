# Foodsoft

Web application for food cooperatives: members order together from suppliers, and the foodcoop distributes the goods and keeps the accounts. Built with Ruby on Rails, HAML, jQuery and Bootstrap 3, MariaDB/MySQL, and Redis with Resque for background jobs.

This file is for AI agents and for everyone new to the code.

## Commands

Development runs in Docker, see [the setup guide](doc/SETUP_DEVELOPMENT_DOCKER.md). Below, `dc` stands for `docker compose -f docker-compose-dev.yml`.

| Purpose | Command |
| --- | --- |
| Start on http://localhost:3000 (login `admin` / `secret`) | `dc up` |
| Run all tests | `dc run --rm foodsoft ./bin/test` |
| Run some tests | `dc run --rm foodsoft ./bin/test spec/models/article_spec.rb` |
| Check the code style | `dc run --rm foodsoft bundle exec rubocop --parallel` |
| Migrate the database | `dc run --rm foodsoft bundle exec rake db:migrate` |
| Rails console | `dc run --rm foodsoft bundle exec rails c` |

Tests and RuboCop also run for every pull request and have to pass. Always run tests with `bin/test`: it makes sure that they use the test database.

## Where to find what

- `app`, `lib`, `config`: a usual Rails application. PDFs are in `app/documents`, the REST API is in `app/controllers/api`.
- `plugins`: optional features, each one a gem with its own code, texts and, if needed, migrations. The [README](plugins/README.md) explains who maintains them.
- `config/app_config.yml`: the foodcoop's settings. They are read with `FoodsoftConfig[:key]`. `config/app_config.yml.SAMPLE` describes them.
- `spec/integration`: tests in a real browser.

## Architecture

Read the page before changing something in its area:

- [Articles, versions and units](doc/architecture/articles/versions-and-units.md): article fields, UNECE units, conversion, and when a new version is created.
- [Synchronizing articles](doc/architecture/articles/synchronization.md): sharing suppliers between foodcoops, importing from a server or a file.
- [Distributing articles](doc/architecture/orders/distribution.md): how much is ordered from the supplier, and which ordergroup gets how much.
- [Finance](doc/architecture/finance/finance.md): transactions, their types and classes, and how they relate to invoices and bank accounts.

**If you change a concept described in `doc/architecture`, update the page in the same pull request.** Only describe what can't easily be seen in the code: reasons, rules and misleading names.

## Conventions

- Don't hard-code texts. Put them into `config/locales`, or into the plugin's own `config/locales`.
- One installation can serve several foodcoops, each with its own database and settings. So don't keep a foodcoop's data in global variables or class variables.
- When an AJAX request has changed data, its response triggers an event on `document`, named like `StockArticle#create`. Pages that show the data listen to it and update themselves.
- Add a test for every bug fix and every new feature.
- Start commit messages with the issue, e.g. `Fixes #123: Show the deposit in the order form`.

## Pitfalls

- Articles have versions, and orders refer to a version. Don't change an `ArticleVersion` directly.
- Quantities in an order are stored in different units, depending on the field.
- In browser tests, wait until a dialog has opened completely before filling it in. Otherwise it can take the focus away while typing.
