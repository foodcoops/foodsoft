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

`doc/migration_to_vitepress/` is deleted before merging into `master`. **The stash must be in the branch for the Austrian fork before that (step 6).**

For the fork, separate Austrian pages are better than edits within the shared pages, because those would cause conflicts with every update from upstream.

**STOP:** Florian reviews the overview of what was moved, replaced and kept.

## 4. Document Foodsoft 5 (done)

1. List what has changed for users since 4.x, from the changelog, the code and the running app, and which pages are affected. **STOP:** Florian checks the list.
2. Prepare the screenshots: German sample data, and a script that takes them, so that they can be repeated for other languages and for the final 5.0. Not every image is a screenshot of the Foodsoft; some show phpMyAdmin, for example.
3. Update and extend the existing pages, and replace old screenshots.
4. Write the migration guide, with separate parts for members, administrators and server operators.

**STOP:** Florian approves the German text. Later corrections would have to be made in six languages.

## 5. Translate (done)

The app: English, Dutch, French, Spanish, Turkish. The docs: English and Dutch. Other languages of the docs are not part of this plan.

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
   2. Translate English first. **STOP:** Florian reviews it. Then translate the docs to Dutch.
   3. Translate the menu, the interface texts and the search. Adapt links to translated headings.
   4. Mark languages that nobody has reviewed as AI translations.
4. **Screenshots.** Take them again in the documentation languages with the script from step 4.2, with sample data in that language.

## 6. Austrian docs

Create a branch with the Austrian content for the fork (`foodcoopsat/foodsoft`). It is not merged for now, neither upstream nor in the fork. It is based on the docs branch, so it contains everything from there: Foodsoft 5, the screenshots, the English translation.

The fork must be able to take over later changes from upstream without merge conflicts. So the branch **only adds files and does not change any file that exists upstream**. This needs a small preparation upstream.

1. **Preparation, on the docs branch:** the docs read an optional file `doc/user/.vitepress/fork.json`. It does not exist upstream, and without it nothing changes. It can contain:
   - `languages`: the languages to publish. All others are left out of the site, the language menu, the search and the redirect of the start page. Their files stay in the repository.
   - `sidebar`: additional menu entries for each language.
   - `hints`: for each page, a link to an additional page. It is shown in a box at the top of the page, e.g. "In Österreich: Mehrwertsteuersätze".
2. **Create the branch** `feature/1170/Austrian-docs` from the docs branch, with `fork.json`: German and English only, a menu section "Österreich" / "Austria", and hints on the pages that have Austrian additions.
   - The Dutch files stay, but are switched off. Deleting them would cause a conflict every time a Dutch page changes upstream. The same applies to languages that upstream adds later: they stay switched off until `languages` lists them.
3. **German pages** in `doc/user/de/austria/`, from the stash in `austria/`. Every row of its overview ends up in one of these groups:

   | Group | What happens | Examples |
   | --- | --- | --- |
   | Austrian information | Goes to an Austrian page, updated for Foodsoft 5 | Services of the IG FoodCoops, their server, demo and forum, founding guide, supported banks and their setup, VAT rates, deposit on bottles |
   | Only an address or a name in an example | Stated once on the Austrian overview page: which addresses to use instead of `foodsoft.example.org` | `app.foodcoops.at` in URLs |
   | Not added again | Listed with the reason | Real names of members and suppliers, unfinished notes |

   Keep the addresses of services and the links as they are, even if they no longer work. Someone else will update them later. Images go to `doc/user/public/uploads-austria/`.
4. **English pages** in `doc/user/en/austria/`, translated from the German ones, with the terms from `TERMS.md`.
5. **Check:** the docs build with and without `fork.json`. `git diff --diff-filter=a <docs branch>` must be empty, which means that the branch only adds files. Try a merge after changing German, English and Dutch pages on a test branch.
6. **STOP:** Florian reviews.

Later, when the fork has been updated to Foodsoft 5, it can merge this branch or cherry-pick its commits. The fork then also has to adapt `docs.yml` and `build-versions.mjs` if it wants to publish the docs, because they expect a branch called `master`, and the fork uses `main`.

If #1428 is squashed when it is merged, move the branch with `git rebase --onto master <last commit of the docs branch> feature/1170/Austrian-docs`.

## 7. Clean up before merging into `master`

Only after step 6, because it deletes the stash.

1. Move `TERMS.md` to a permanent place (e.g. `doc/`), as it is needed for later translations.
2. Delete `doc/migration_to_vitepress/`, including `austria/`.
3. Take the screenshots again if the interface has changed since then.
