# Plan: Migrate the user docs to VitePress

## Goal

Move the German Foodsoft user documentation from Wiki.js into this repository as a VitePress site, and publish one build per release plus one for `master` on GitHub Pages.

This is a trial: it should also show how tricky the migration is. The wikis stay online and are still being edited, so the conversion has to be repeatable.

Issue: [#1170](https://github.com/foodcoops/foodsoft/issues/1170). Earlier attempt, closed without merging: [PR #1214](https://github.com/foodcoops/foodsoft/pull/1214) (branch `feat/user-docs`). It is useful as a reference for the sidebar, but it used older content, disabled the dead link check and had no versioning.

## Rules

- Do not correct typos, wording or outdated statements while migrating. Only change what is needed for the page to render and link correctly.
- Migrate German only, but set everything up so that adding a language means adding a folder and a locale entry.
- Do not change anything in the wikis or in `foodcoops/user-docs`.
- Do not touch the existing files in `doc/`.
- Do not commit or push unless asked.

## Step 1: Convert the content

### Source

Use the **`v5` branch** of https://github.com/foodcoops/user-docs, which is the sync of https://docs-new.foodcoops.at/de/home. Do not use its `main` branch or https://docs.foodcoops.net: `v5` has the same content plus some corrections, the FAQ page and tidied image names.

Despite its name, the `v5` branch mostly still describes **Foodsoft 4**. Only the page `admin/foodsoft-5.md` (upgrade guide) is about Foodsoft 5, and some of its links point to sections that do not exist. Commit `ff2d93c` in that branch adapted 20 pages to Foodsoft 5, but the wiki sync overwrote almost all of it shortly afterwards. Do not restore that commit as part of this migration. Updating the content for Foodsoft 5 is a separate task.

- Clone it outside of this project. The state analysed for this plan is commit `7a96d26` (2026-12-26). Use the newest commit and note its hash in the final report.
- Only `de/**/*.md` is relevant (37 pages). Ignore the other top-level folders, which are leftovers or other languages.
- Skip `de/documentation/dev/first-steps.md` and `de/documentation/howtowrite.md`. They are leftovers of the pages of the same name in `de/documentation/development/`.
- Images are referenced as `/uploads-de/x.png` or `/x.png`, but the matching files are in **`en/uploads-de/`** and **`en/`**. The similarly named files with underscores at the top level belong to the old docs.

### Target

```
doc/user/
  package.json, package-lock.json   VitePress 1.x (stable), Node 22
  .vitepress/config.mts, theme/
  public/                           images, same paths as in the source
  de/                               pages, same paths as in the source
doc/migration_to_vitepress/convert.mjs
```

- Do the conversion with the script `convert.mjs` (source folder in, `doc/user/de` and `doc/user/public` out). Do not edit converted pages by hand, so that the script can be run again when the wiki has changed. Put one-off fixes into the script.
- Keep the page paths, so that `/de/documentation/...` stays the same as in the wiki. The only exception is `de/home.md`, which becomes `de/index.md`; adapt links to it.
- Copy only images that are referenced by a migrated page.
- Add `doc/user/.vitepress/dist` and `doc/user/.vitepress/cache` to `.gitignore`.

### Known differences between Wiki.js and VitePress

Found by building the `v5` pages with VitePress 1.6.4:

| Topic | What to do |
| --- | --- |
| Callouts: blockquote followed by `{.is-info}`, `{.is-success}`, `{.is-warning}` or `{.is-danger}` (333 markers) | Keep the syntax. VitePress already puts the class on the blockquote, only the CSS is missing. Style them in the theme for light and dark mode. |
| `{.links-list}`, `{.align-center}` | Keep them as well and add CSS. |
| Line breaks: the wiki turns single newlines into `<br>` | Set `markdown.breaks: true`. |
| Heading anchors: the wiki keeps umlauts (`#einführung-in-phpmyadmin`), VitePress does not. 131 of 535 anchors differ. | Configure a custom `slugify` that produces the wiki's anchors. |
| Image sizes: `![alt](/x.png =400x)` (5 times) is not rendered as an image | Convert to `![alt](/x.png){width=400}` or an equivalent that works. |
| Page title: the wiki shows `title` from the front matter above the content, and pages use several `#` headings as sections | Show the title through a theme layout slot. Do not add it to the Markdown. Set `outline` so that it includes level 1. |
| Front matter | Keep `title` and `description`, drop the other wiki fields. |
| Raw HTML: YouTube iframes, a table, `<foodcoopname\>` in `usage/navigation.md` | Check these visually. `<foodcoopname>` must appear as text. |
| Links with a trailing slash, e.g. `/de/documentation/admin/` | Point them to the page without the slash. |

These links are already broken in the source. Fix them only where the target is obvious, otherwise keep the link text without a link. List all of them in the final report:

- `admin/finances/accounts.md`: `../Bestellungen`
- `admin/finances/invoices.md`: `./Lager` (twice), `./Bestellung`
- `admin/finances/bank-accounts.md`: `/de/https://forum.foodcoops.at/...`
- `development/howtowrite.md`: `forum.foodcoops.at` without `https://`
- `usage/order.md`: `/de/documentation/usage/order-group`

### VitePress configuration

- Put German under `locales.de` with the prefix `/de/`, not under `root`. The start page of each version redirects to `/de/`.
- Translate the VitePress interface texts to German.
- Use `cleanUrls: true` and the built-in local search.
- Sidebar: follow the groups and order in `de/home.md`, and make every migrated page reachable. Put pages that are missing there, such as `admin/foodsoft-5.md`, into the matching group.
- Do not hard-code `base`. The build passes it in (see step 2), because it differs per version and between forks, and would change with a custom domain.
- Show the version being viewed in the navigation bar, with a link to the overview of all versions.
- Keep the dead link check on. Only ignore `localhost` URLs.

## Step 2: Publish through GitHub Pages

Add `.github/workflows/docs.yml`.

### URLs

`foodcoops.github.io/foodsoft` redirects to `foodcoops.net/foodsoft`, so the result is:

- `/foodsoft/`: overview page with links to `master` and all releases that contain the VitePress docs, newest first. Release candidates are marked as such, and `master` as the development version.
- `/foodsoft/master/`
- `/foodsoft/v5.0.0/` etc., named after the tag

### Triggers

- Push to `master` that changes `doc/user/**` or `docs.yml`: build and deploy.
- Push of a `v*` tag: build and deploy. GitHub does not apply path filters to tags.
- Pull request that changes these paths: build only, no deploy.
- `workflow_dispatch`: build and deploy.

### Build

A Pages deployment always replaces the whole site, so every deployment builds all versions:

1. Check out `master` with full history and tags, also when a tag triggered the run.
2. Collect `master` and all `v*` tags that contain `doc/user/package.json`. Other tags such as `latest-release` or `show` are ignored.
3. For each of them, export that ref to a temporary folder, then run `npm ci` and the VitePress build there with `--base <pages base path>/<version>/`. Take the base path from `actions/configure-pages`.
4. Generate the overview page.
5. Deploy with `actions/upload-pages-artifact` and `actions/deploy-pages`.

Put steps 2 to 4 into a script in the repository, so that they can be run locally too. If one version fails to build, the whole run must fail and the published site stays as it is. Allow only one deployment at a time and do not cancel a running one.

The docs of a release are fixed at its tag. Corrections are published with the next release, e.g. 5.0.1. No mechanism for updating the docs of an existing release is needed.

This setup keeps generated HTML out of git. One version took about 5 seconds to build and 8 MB in the test, so there is room for many releases below the 1 GB limit of GitHub Pages.

### Separate docs CI and Ruby CI

| Changed files | Ruby, RuboCop, Docker Hub | Docs |
| --- | --- | --- |
| Only docs | no | yes |
| Only other files | yes | no |
| Both | yes | yes |
| `v*` tag | yes | yes |

- "Docs" means `doc/user/**` and `.github/workflows/docs.yml`.
- Add `paths-ignore` with these paths to `ruby.yml` and `rubocop.yml` (for `push` and `pull_request`), and to `docker-hub.yml`. The Docker image does not contain `doc/`, so it does not need a rebuild.
- Make sure that tag pushes still trigger all three workflows.
- Make no other changes to these workflows.

### Manual steps for a maintainer

The trial deployment runs on a fork, because the author of this plan has no admin rights for `foodcoops/foodsoft`. If the trial works, the people responsible there are asked to do the same. The workflow must therefore run on a fork without changes. List these steps in the final report:

- Settings > Pages: the source must be "GitHub Actions".
- Settings > Environments > `github-pages`: allow deployments from `master` and from `v*` tags. Otherwise GitHub rejects deployments triggered by a tag.
- Only for `foodcoops/foodsoft`: the first deployment replaces what is currently online at https://foodcoops.net/foodsoft/ (the result of PR #1214).
- If the Ruby workflows are ever made required checks, pull requests that only change docs will be blocked, because skipped workflows never report a result.

## Step 3: Document it

Add a short `doc/user/README.md` in English: how to preview the docs locally, how to add a page or a language, and how versions get published. Exclude it from the VitePress build and link it from the main `README.md`.

The wiki content is licensed under CC BY-SA, not under Foodsoft's AGPL, and stays that way. State this in `doc/user/README.md` and in the footer of the site, credit the authors of the Foodsoft documentation with a link to the wiki, and add one sentence about the exception to the license section of the main `README.md`. The wiki does not state the license version in its settings, so ask before naming one.

## Done when

- [ ] Running `convert.mjs` twice gives the same result.
- [ ] `npm ci` and the build succeed in `doc/user`, with the dead link check on.
- [ ] A script has compared every migrated page with its page on docs-new.foodcoops.at (the HTML is pre-rendered, so a plain HTTP request is enough): same text, same heading anchors, same number of images.
- [ ] All links to anchors within the docs point to an existing heading. VitePress does not check this itself. Anchors that are already broken in the wiki, such as those in `admin/foodsoft-5.md`, stay as they are and are listed in the final report.
- [ ] All images load when the site is served under a base path such as `/foodsoft/master/`.
- [ ] These pages were checked in a browser, in light and dark mode: home, `usage/navigation`, `usage/order`, `admin/orders`, `admin/setting-javascripts`, `ressources/videos`.
- [ ] The multi-version build was run locally with a temporary clone containing at least two test tags with docs and one without. The overview page links to the right versions.
- [ ] The trigger table above was checked against the workflow files. Say clearly that the real GitHub runs and the deployment are untested until someone pushes to a fork.

Finish with a short report: source commit, fixed and remaining broken links, everything that looks different from the wiki, the manual steps, and an assessment of how tricky the migration was.

## Outlook

**Not** part of this plan, but keep it in mind so that it does not take much effort later:

1. Using further prompts and sources, the missing 5.0 docs should be added to the current German documentation.
2. Translate the docs into other languages, using this project's locales and code to find the right terms.
3. Allow editing the docs through Sveltia CMS or PagesCMS. This is another reason to keep pages as plain Markdown, with simple front matter and no Vue components.
4. (Unlikely) Add a third-party commenting feature to the pages.
