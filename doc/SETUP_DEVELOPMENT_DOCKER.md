# Foodsoft on Docker

This document explains setting up Foodsoft with Docker for development.
system. Another option is to run it [within an existing system](SETUP_DEVELOPMENT.md).
If instead you just want to run Foodsoft without changing its code, please refer to
[hosting](https://foodcoops.github.io/foodsoft-hosting/) or
[deployment](https://github.com/foodcoops/foodsoft/wiki/Deployment-notes).


## Requirements

* Docker (=> 1.9.1)
* Docker Compose (=> 1.4)
* Nothing more, no Ruby, MySQL, Redis etc!

For installing instructions see https://docs.docker.com/installation/.
Docker runs on every modern Linux kernel, but also with a little help on MacOS
and Windows!

## Prerequisites (Linux only)
To install Docker without root privileges, see Run the Docker daemon as a non-root user (Rootless mode):
https://docs.docker.com/engine/install/linux-postinstall/#manage-docker-as-a-non-root-user


## Prerequisites (Windows only)
To avoid line-ending issues with shell scripts, make sure to configure
Git autocrlf to keep linux line endings via

    git config --local core.autocrlf input

Don't forget to do a clean checkout (delete everything except `.git` directory)
afterwards.

## Setup

Docker Compose v2 (`docker compose`, not the legacy `docker-compose` v1) is required,
since the setup relies on init services with `service_completed_successfully`.

To avoid having to pass the `-f` argument all the time, it is recommended to setup
an alias, e.g. by adding the following line to your ~/.bashrc

    alias docker-compose-dev='docker compose -f docker-compose-dev.yml'

then reload it by executing `. ~/.bashrc`. Following commands assume this is setup.

There are no manual setup steps. On every `docker-compose-dev up`, two one-shot
init services run before `foodsoft` and `foodsoft_worker` start:

* `bundle` runs `bundle install` into the `bundle` volume (skipped if the
  bundle is already up to date).
* `setup` waits for MariaDB to be healthy and runs `script/docker-dev-setup`, which
  * copies `config/app_config.yml`, `config/storage.yml` and
    `config/environments/development.rb` from their samples if they don't exist yet
    (existing files are never overwritten),
  * on first run creates the `development` database, loads the schema and seeds it,
    on later runs only runs pending migrations,
  * does the same for the `test` database (without seeding).

The first start takes some time, because images need to be pulled and a lot of
dependencies need to be installed. Follow progress with

    docker-compose-dev logs -f bundle setup

By default the development database is seeded with `db/seeds.rb` (`small.en`).
To pick another seed from `db/seeds/` for a fresh database, set `FOODSOFT_SEED`, e.g.

    FOODSOFT_SEED=minimal docker-compose-dev up

To start over with a fresh database, remove the volume:

    docker-compose-dev down -v


## Usage

Start containers (in foreground, stop them with `Ctrl-C`)

    docker-compose-dev up

(Login using the default credentials: `admin/secret`)

Run a rails/rake command

    docker-compose-dev run --rm foodsoft bundle exec rake db:migrate

Open a rails console

    docker-compose-dev run --rm foodsoft bundle exec rails c

Run the tests

    docker-compose-dev run --rm foodsoft ./bin/test

Jump in a running container for debugging.

    docker-compose-dev exec foodsoft bash


## Notes

### Receiving mails

Go to [http://localhost:1080](http://localhost:1080)

### Manage database

Go to [http://localhost:2080](http://localhost:2080)

### Gemfile updates

The gem bundle is stored in a volume and the `bundle` init service installs
missing gems on every start, so after changing the `Gemfile` just run

    docker-compose-dev up -d

(or `docker-compose-dev run --rm bundle` followed by
`docker-compose-dev restart foodsoft foodsoft_worker`).

### Database configuration

To make this easier we use the environment variable `DATABASE_URL`
(and `TEST_DATABASE_URL` when using the testing script).
