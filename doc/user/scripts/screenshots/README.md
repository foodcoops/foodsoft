# Screenshots for the docs

These scripts fill an empty Foodsoft with sample data and take the screenshots of the user docs. Run them again when the Foodsoft changes or for another language.

| File | Content |
| --- | --- |
| `texts.<language>.yml` | all texts of the sample data |
| `sample_data.rb` | creates members, suppliers, articles, orders, invoices … |
| `shots.rb` | what each screenshot shows; the names are the file names |
| `take.rb` | opens the pages in a browser and saves the pictures |
| `drawings.rb` | makes the drawings, for example `admin-orders-bestellung.png` |

The names, addresses and bank accounts are made up. Never take screenshots from the Foodsoft of a real foodcoop.

## Take all screenshots

Use a **second clone** of the repository for this, because the scripts need an empty database. The names of the services are those of `docker-compose-dev.yml`, `docker compose` stands for `docker compose -f docker-compose-dev.yml`.

1. Start the Foodsoft as described in the [developer docs](../../../SETUP_DEVELOPMENT_DOCKER.md).
2. Install a font and the tool for PDF files in its container: `docker compose exec -u root foodsoft sh -c "apt-get update && apt-get install -y fonts-liberation poppler-utils"`. Chromium and ImageMagick are there already.
3. Copy this folder to `tmp/shots` in the clone.
4. Empty the database. `db:schema:load` alone fails if there are tables already, because of the foreign keys:

   ```sh
   docker compose exec mariadb mysql -uroot -psecret -e "DROP DATABASE development; CREATE DATABASE development CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci"
   docker compose exec redis redis-cli flushall
   docker compose exec foodsoft bundle exec rails db:schema:load
   ```

5. Create the sample data and take the screenshots:

   ```sh
   docker compose exec foodsoft bundle exec rails runner tmp/shots/sample_data.rb de
   docker compose exec foodsoft bundle exec rails runner tmp/shots/take.rb de tmp/shots-de
   ```

6. For all languages except German, make the drawings too. The German ones are the originals from the wiki:

   ```sh
   docker compose exec foodsoft bundle exec rails runner tmp/shots/drawings.rb en tmp/shots-en
   ```

7. Look at the pictures and copy them to `public/uploads-<language>`.

`take.rb` takes parts of names as further arguments, for example `… take.rb de tmp/shots-de usage-order admin-orders`. That way several can run at the same time. Two parts have to run alone, because they change orders that other screenshots show: `admin-finances` and, at the very end, `tutorials-toleranz`.

Dates in the sample data are relative to today. So take all screenshots on the same day.

## Add a language

1. Copy `texts.en.yml` to `texts.<language>.yml` and translate the values.
2. Run the steps above with that language and copy the pictures to `public/uploads-<language>`.

`shots.rb` finds buttons and fields through links, ids and classes, not through texts. So it needs no changes for a new language.

## Pictures that are not from here

The pictures of other programs (for example phpMyAdmin) are not made by these scripts. They are directly in `public/` and are used by all languages.
