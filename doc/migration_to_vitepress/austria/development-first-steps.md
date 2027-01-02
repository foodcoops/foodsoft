# /de/documentation/development/first-steps

Original passages from `doc/user/de/documentation/development/first-steps.md`, before they were moved or replaced.

## GitHub-Repositories

This was replaced.

````md
- https://github.com/foodcoopsat/foodsoft – eine Abspaltung („Fork“) des Hauptzweigs, der den Stand der Foodsoft am Server der IG FoodCoops (https://app.foodcoops.at/...) widerspiegeln sollte. Manche Erweiterungen sind hier für die österreichischen Foodcoops integriert, die für Foodcoops in anderen Ländern nicht „relevant“ sind.
- https://github.com/bankproxy - Erweiterung für Bankanbindung österreichischer Banken
````

## Aktuelle Version von app.foodcoops.at lokal installieren

This was moved.

````md
### Aktuelle Version von app.foodcoops.at lokal installieren

> Diese Beschreibung ist in Arbeit und noch unvollständig.
{.is-warning}

<!--
- Download github/foodcoopsat/...
- Download or copy docker-copmpose-dev.yml
- edit Dockerfile-dev: `RUN ... gosu ..`:
```
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      libmagic-dev \
      chromium \
      nodejs \
      gosu && \
    rm -rf /var/lib/apt/lists/*
```
- ? add user:... to docker-compose-dev.yml
- run `docker-compose -f docker-compose-dev.yml run --rm --entrypoint=bash foodsoft -lc \
  "bundle exec rake foodsoft:setup_development_docker"`
-->
````

## Settings anpassen

This was replaced.

````md
Die Einstellungen der Foodsoft in der Tabelle *settings* werden beim Import nicht übernommen, weil in den Namen der Einstellungen (settings > var) der FoodCoop-Name vorkommt, aber in der lokalen Installation wird "f" als FoodCoop-Bezeichnung verwendet. In der lokalen Datenbank kann das in phpMyAdmin mit dem folgenden SQL-Befehl angepasst werden, hier im Beispiel für die FoodCoop *franckkistl*:
````

## Settings anpassen

This was replaced.

````md
SET var = REPLACE(var, 'foodcoop.franckkistl.', 'foodcoop.f.')
WHERE var LIKE 'foodcoop.franckkistl.%';
````

## app/views/

This was replaced.

````md
Hier werden die einzelnen Websites der Foodsoft über .haml Dateien definiert. Die Foodsoft-Seite https://app.foodcoops.at/fc-name/finance/balancing findet sich z.B. in app/views/finance/balancing. Zum Aufbau der Seiteninhalte greifen diese Files auf Datenbank-Einträge und Foodsoft-Methoden (Funktionen) zu. Das ist oft ein guter Einstieg, um Code aufzufinden.
````

## API V1

This was replaced.

````md
- https://app.foodcoops.at/...foodcoop.../oauth/applications
- https://app.foodcoops.at/demo/oauth/applications
````
