# Plan: Upgrade the user docs to Foodsoft 5 and translate them

Branch: `docs-preview/1170/Move-docs-to-vitepress`

## Rules

- Commit as lentschi, with a short, meaningful message prefixed by `On #1170: ` (`On #1101: ` for step 5.2). Large steps get several commits, grouped by topic, so that they can be reviewed.
- Do not push. Florian does that.
- Before each commit, the docs must build with the dead link check on, and links to headings must be checked too (see step 2.4).
- **STOP** means: wait for Florian's review before going on.

## Decisions

- `docs.foodcoops.net` stays online as the documentation for Foodsoft 4.x. Nobody edits it any more, so `doc/user` is the only place to edit from now on.
- Crowdin is no longer used. Translations are made with AI and corrected in the repository.
- The reverted AI texts (`ff2d93c`, see `WIKI_ADDITIONS.md`) are only a checklist of topics. Every statement about 5.x is checked against the code or the running app.
- Florian reviews German and English. He knows someone he can ask for Dutch. There is no reviewer yet for Spanish, French and Turkish.
- **Bankproxy:** upstream mentions this separate program from the Austrian fork as an available option for the bank connection. The list of banks and their setup go to the stash (step 3).
- **VAT page:** it stays, with a neutral example rate. The Austrian rates go to the stash.
- **Home page:** the Austrian founding guide and forum go to the stash. The page links to the international forum instead.

## 1. Remove the page "Umstieg auf Foodsoft 5" (done)

## 2. Clean up the German pages (done)

1. Delete `convert.mjs` and `compare.mjs`. Running `convert.mjs` again would overwrite all edits from here on. Both stay in the Git history.
2. Fix spelling, grammar and layout (line breaks, lists, boxes) on all pages. Do not change the meaning, the style (e.g. feminine forms, "du") or the headings' link targets without adapting the links.
3. Replace texts that refer to Wiki.js: the home page asks readers to comment and edit there, and `development/howtowrite` explains how. Describe editing in the repository instead. Link to `docs.foodcoops.net` as the 4.x docs.
4. Add a check for links to headings that do not exist, because VitePress does not notice them. Fix the ones that are already broken.

**STOP:** Florian reviews the changes.

## 3. Separate the Austrian content (done)

The Austrian fork (`foodcoopsat/foodsoft`) will publish its own docs and add this content again. Upstream should be useful in any country. This comes before the 5.x texts, so that those are written neutrally from the start.

1. Sort every Austrian passage into one of these groups:

   | Group | What happens upstream | Examples |
   | --- | --- | --- |
   | Only relevant in Austria | Move to the stash | Services of the IG Foodcoops, their server and forum, supported banks, links to authorities, the "Österreich" sections in `usage/communication` and `admin/finances/deposits` |
   | General, with an Austrian example | Stash the original, use a neutral example | `app.foodcoops.at/...` in URLs, VAT rates of 10, 13 and 20 % |
   | General | Keep | How the bank connection works in the Foodsoft: accounts, financial links, reference codes, assigning transactions |

2. Stash the originals in `doc/migration_to_vitepress/austria/`: one file per page, plus an overview that says where each passage was and what is there now. Keep images that only the stash uses there too.
3. Check that no page has lost its context, and adapt the menu if a page becomes empty.

`doc/migration_to_vitepress/` is deleted before merging into `master`. **The stash must be moved to the Austrian fork before that.**

For the fork, separate Austrian pages are better than edits within the shared pages, because those would cause conflicts with every update from upstream.

**STOP:** Florian reviews the overview of what was moved, replaced and kept.

## 4. Document Foodsoft 5 (done)

1. List what has changed for users since 4.x, from the changelog, the code and the running app, and which pages are affected. **STOP:** Florian checks the list.
2. Prepare the screenshots: German sample data, and a script that takes them, so that they can be repeated for other languages and for the final 5.0. Not every image is a screenshot of the Foodsoft; some show phpMyAdmin, for example.
3. Update and extend the existing pages, and replace old screenshots.
4. Write the migration guide, with separate parts for members, administrators and server operators.

**STOP:** Florian approves the German text. Later corrections would have to be made in six languages.

## 5. Translate

Languages: English, Dutch, French, Spanish, Turkish.

1. **Terms.** Create `TERMS.md` in this folder with the German and English terms. Where labels need it, a term has a long form and a short form, e.g. "orderable from supplier per (unit)" and "supplier order unit". Note where the app itself is inconsistent. **STOP:** Florian reviews the terms.
2. **Rails translations.** Work on `feature/1101/Fix-missing-translations`.
   1. Add the other languages to `TERMS.md`, and the form of address for each language (e.g. tu or vous).
   2. Drop `2355fdf45`, because it was made without the agreed terms. Keep `8039a99b3` (units) as it is.
   3. Adapt the German and English texts to the agreed terms and add missing ones.
   4. Translate what is missing in the other languages, **including the plugins**, which `2355fdf45` left out. Correct existing translations only where they contradict the terms.
   5. Remove `crowdin.yml`, as Crowdin is no longer used.
   6. **STOP:** Florian reviews. The translations and the docs are stacked pull requests, so that they can be reviewed separately: the docs (#1428) are based on the translations (#1426), which are based on `master`.
      - Changes to the app's texts go into the translations branch as new commits, also those that come up during step 5.3 or 5.4. Then run `git rebase --update-refs feature/1101/Fix-missing-translations` on the docs branch. Florian force-pushes it.
      - #1426 is merged first. If it is squashed, move the docs branch with `git rebase --onto master feature/1101/Fix-missing-translations docs-preview/1170/Move-docs-to-vitepress`, and check that #1428 is then based on `master`.
3. **Docs.**
   1. Search the web for other up-to-date documentation in these languages that covers more than ours. If there is any, ask Florian how to handle it.
   2. Translate English first. **STOP:** Florian reviews it. Then translate the docs to Dutch (French, Spanish and Turkish don't make sense now as noone can review now - we'll do that later, shortly before the release).
   3. Translate the menu, the interface texts and the search. Adapt links to translated headings.
   4. Mark languages that nobody has reviewed as AI translations.
4. **Screenshots.** Take them again in the documentation languanges translated so far with the script from step 4.2, with sample data in that language.

## Before merging into `master`

- Move `austria/` to the Austrian fork, and `TERMS.md` to a permanent place (e.g. `doc/`), as it is needed for later translations.
- Delete `doc/migration_to_vitepress/`.
- Take the screenshots again if the interface has changed since then.
