# Plan: Migrate the user docs to VitePress

## Goal

Move the German Foodsoft user documentation from Wiki.js into this repository as a VitePress site, and publish one build per release plus one for `master` on GitHub Pages.

This is a trial: it should also show how tricky the migration is. The wikis stay online and are still being edited, so the conversion has to be repeatable until the migration is merged. From then on, the pages in this repository are the ones to edit.

The folder `doc/migration_to_vitepress/` (this plan and the conversion script) is temporary and gets removed before merging into `master`.

Issue: [#1170](https://github.com/foodcoops/foodsoft/issues/1170). Earlier attempt, closed without merging: [PR #1214](https://github.com/foodcoops/foodsoft/pull/1214) (branch `feat/user-docs`). It is useful as a reference for the sidebar, but it used older content, disabled the dead link check and had no versioning.

## Rules

- Do not correct typos, wording or outdated statements while migrating. Only change what is needed for the page to render and link correctly.
- Migrate German only, but set everything up so that adding a language means adding a folder and a locale entry.
- Do not change anything in the wikis or in `foodcoops/user-docs`.
- Do not touch the existing files in `doc/`.
- Do not commit or push unless asked.

## Step 1: Convert the content

### Source

The **rendered wiki at https://docs-new.foodcoops.at/de/home is authoritative** for text, images, anchors and navigation. The Markdown in the **`v5` branch** of https://github.com/foodcoops/user-docs, which is synced from this wiki, is only the aid for getting clean Markdown. Do not use the `main` branch of that repository or https://docs.foodcoops.net, which are older.

| What | Where from |
| --- | --- |
| List of pages | `/sitemap.xml`, entries starting with `/de/` (37 pages) |
| Text, headings, anchors | Page HTML, inside `<main>`. It is pre-rendered, so a plain HTTP request is enough. |
| Images | Downloaded from the wiki. The HTML references them as `/_files/uploads-de/x.png` or `/_files/x.png`, the Markdown without `/_files`. |
| Navigation | Public API, see "Navigation" below |
| Markdown | `de/**/*.md` in the `v5` branch |

Do not generate the Markdown from the HTML, because the HTML lacks some things:

- The 5 embedded YouTube videos (`ressources/videos`, `usage/navigation`) are missing without a trace. Take them from the Markdown.
- Two sections that are commented out (`admin/orders`, `development/first-steps`) exist only in the Markdown. Keep them as comments.

Instead, convert the Markdown, build the site, and compare the result with the wiki's HTML page by page. If they differ for any other reason, the HTML wins: correct the page through a one-off fix in the script. If the sync is merely lagging behind, wait for it or fetch it again.

On 2026-12-27, the two sources matched: same 37 pages, no other differences in the words used on each page, and all 116 images identical.

Despite its name, the `v5` branch mostly still describes **Foodsoft 4**, and so does the wiki. Only the page `admin/foodsoft-5.md` (upgrade guide) is about Foodsoft 5, and some of its links point to sections that do not exist. Commit `ff2d93c` in that branch adapted 20 pages to Foodsoft 5, but the wiki sync overwrote almost all of it shortly afterwards. Do not restore that commit as part of this migration. Updating the content for Foodsoft 5 is a separate task.

- Clone the repository outside of this project. The state analysed for this plan is commit `7a96d26` (2026-12-26). Use the newest commit, and note its hash and the date on which the wiki was fetched in the final report.
- Skip `de/documentation/dev/first-steps.md` and `de/documentation/howtowrite.md`. They are leftovers of the pages of the same name in `de/documentation/development/`. This leaves 35 pages.

### Target

```
doc/user/
  package.json, package-lock.json   VitePress 1.x (stable), Node 22
  .vitepress/config.mts, theme/
  scripts/                          multi-version build (see step 2)
  public/                           images, same paths as in the Markdown
  de/                               pages, same paths as in the source
doc/migration_to_vitepress/convert.mjs
```

- Do the conversion with the script `convert.mjs` (clone of `user-docs` and the wiki in, `doc/user/de`, `doc/user/public` and the sidebar out). Do not edit converted pages by hand, so that the script can be run again when the wiki has changed. Put one-off fixes into the script.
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
- Do not hard-code `base`. The build passes it in (see step 2), because it differs per version and between forks, and would change with a custom domain.
- Show the version being viewed in the navigation bar, with a link to the overview of all versions. The build passes them in as `DOCS_VERSION` and `DOCS_OVERVIEW_URL` (full URL). Without them, the version menu is hidden.
- Keep the dead link check on. Only ignore `localhost` URLs.

### Navigation

Replicate the wiki's menu in the VitePress sidebar. It is not part of the page HTML, but can be read without logging in:

1. `/_api/sites/current` returns the site `id`.
2. `/_api/sites/<id>/navigation/path?path=home&locale=de-DE` returns the `navigationId`. With `locale=en` it returns the English menu.
3. `/_api/sites/<id>/navigation/<navigationId>` returns the entries.

The German menu is a flat list: "Wilkommen", then the groups "Foodsoft Anwendung" (6 links), "Foodsoft Adminstration" (8) and "Foodsoft Entwicklung" (2). Every link has a Material Design icon such as `mdi:cart`.

- Let `convert.mjs` write the menu to a data file that the VitePress configuration reads. Keep the order, labels (including typos) and icons. Point "Wilkommen" to `/de/`. Bundle the icons with the site instead of loading them from another server.
- The menu leaves out 18 of the 35 pages. In the wiki they are only reachable through links or search. Add them, so that every page is in the sidebar:
  - The five pages below `admin/finances/` go under "Finanzen" as a collapsible level, in the order of `de/home.md`.
  - `admin.md`, `usage.md` and `development.md` become the links of the group headings.
  - The other pages in `admin/` go at the end of "Foodsoft Adminstration", `ressources/videos.md` and `tutorials/toleranz.md` at the end of "Foodsoft Anwendung".
  - `archive/fs-admin.md` goes into a separate group "Archiv" at the bottom.
- What will look different: the table of contents of a page is on the right instead of the left, and the colours follow the VitePress theme.

## Step 2: Publish through GitHub Pages

Add `.github/workflows/docs.yml`.

### URLs

`foodcoops.github.io/foodsoft` redirects to `foodcoops.net/foodsoft`, so the result is:

- `/foodsoft/`: overview page with links to `master` and all releases that contain the VitePress docs, newest first. Release candidates are marked as such, and `master` as the development version.
- `/foodsoft/master/`
- `/foodsoft/v5.0.0/` etc., named after the tag
- `/foodsoft/preview-1170/` etc., for the branch `docs-preview/1170`. The overview page lists previews separately at the bottom.

### Triggers

- Push to `master` that changes `doc/user/**` or `docs.yml`: build and deploy.
- Push of a `v*` tag: build and deploy. GitHub does not apply path filters to tags.
- Push to a `docs-preview/**` branch that changes these paths: build and deploy.
- Pull request that changes these paths: build only, no deploy.
- `workflow_dispatch`: build and deploy. GitHub only offers this once `docs.yml` is on `master`.

### Previews before merging

To try out the deployment or show a branch to reviewers, push it a second time under the preview prefix:

```
git push origin HEAD:docs-preview/1170
```

- This works before `docs.yml` is on `master`, because GitHub uses the workflow file of the pushed branch.
- Pushing again updates the preview. Deleting the branch removes it with the next deployment.
- A branch prefix is used instead of a tag prefix, because tags would have to be moved for every update and would stay in everyone's clones.
- If GitHub's path filter skips the first push because the commits are already on another branch, push another commit that changes the docs.
- Do not push `v*` test tags to `foodcoops/foodsoft`: tags like `v1.2.3` also publish a Docker image. Test the handling of tags locally (see "Done when").

### Build

A Pages deployment always replaces the whole site, so every deployment builds all versions:

1. Check out `master` with all branches and tags, also when a tag triggered the run. Only if a preview branch triggered it, check out that branch, because the build script may not be on `master` yet.
2. Collect `master`, all `v*` tags and all `docs-preview/**` branches, as far as they contain `doc/user/package.json`. Before the migration is merged, this leaves out `master`. Other tags such as `latest-release` or `show` are ignored.
3. For each of them, export that ref to a temporary folder, then run `npm ci` and the VitePress build there with `--base <pages base path>/<version>/`. Take the base path from `actions/configure-pages`.
4. Generate the overview page, and a `404.html` that links to it. Both are in English, because they are shared by all languages.
5. Deploy with `actions/upload-pages-artifact` and `actions/deploy-pages`.

Put steps 2 to 4 into a script in `doc/user/scripts/`, so that they can be run locally too. If `master` or a release fails to build, the whole run must fail and the published site stays as it is. A broken preview must not block the others: skip it with a warning, unless its own push triggered the run. Allow only one deployment at a time and do not cancel a running one.

The docs of a release are fixed at its tag. Corrections are published with the next release, e.g. 5.0.1. No mechanism for updating the docs of an existing release is needed.

This setup keeps generated HTML out of git. One version took about 5 seconds to build and 8 MB in the test, so there is room for many releases below the 1 GB limit of GitHub Pages.

### Separate docs CI and Ruby CI

| Changed files | Ruby, RuboCop, Docker Hub | Docs |
| --- | --- | --- |
| Only docs | no | yes |
| Only other files | yes | no |
| Both | yes | yes |
| `v*` tag | yes | yes |

This also applies to preview branches, except that Docker Hub only runs for `master` and tags anyway.

- "Docs" means `doc/user/**` and `.github/workflows/docs.yml`, not the temporary `doc/migration_to_vitepress/**`.
- Add `paths-ignore` with these paths to `ruby.yml` and `rubocop.yml` (for `push` and `pull_request`), and to `docker-hub.yml`. The Docker image does not contain `doc/`, so it does not need a rebuild.
- Make sure that tag pushes still trigger all three workflows.
- Make no other changes to these workflows.

### Manual steps for a maintainer

The trial deployment runs directly in `foodcoops/foodsoft`, from a `docs-preview/**` branch. The author of this plan is a maintainer there and does the first two steps beforehand. Environments may require the admin role. The workflow should still run on a fork without changes. List these steps in the final report:

- Settings > Pages: the source must be "GitHub Actions".
- Settings > Environments > `github-pages`: allow deployments from the branches `master`, `docs-preview/*` and `docs-preview/*/*`, and from the tags `v*`. Unlike in workflow files, wildcards do not match `/` here, not even `**`, so a branch such as `docs-preview/1170/Move-docs` needs the rule with two wildcards. On 2026-12-27, only `master` and `feat/user-docs` were allowed, so GitHub would reject the preview.
- The first deployment, including the first preview, replaces what is currently online at https://foodcoops.net/foodsoft/ (the result of PR #1214). This is fine: those docs are abandoned, and apart from search engine results and two forum threads linking to the start page, no public links to them were found. Their old page addresses (`/foodsoft/de/...html`) will no longer work.
- If the Ruby workflows are ever made required checks, pull requests that only change docs will be blocked, because skipped workflows never report a result.

## Step 3: Document it

Add a short `doc/user/README.md` in English: how to preview the docs locally, how to add a page or a language, and how versions get published. Exclude it from the VitePress build and link it from the main `README.md`.

The wiki content is licensed under CC BY-SA, not under Foodsoft's AGPL, and stays that way. State this in `doc/user/README.md` and in the footer of the site, credit the authors of the Foodsoft documentation with a link to the wiki, and add one sentence about the exception to the license section of the main `README.md`. Write "CC BY-SA" without a version number, because the wiki does not state one.

## Done when

- [ ] Running `convert.mjs` twice gives the same result.
- [ ] `npm ci` and the build succeed in `doc/user`, with the dead link check on.
- [ ] `compare.mjs` has compared every migrated page with its page on docs-new.foodcoops.at (inside `<main>`): same text, same heading anchors, same images. The only accepted differences are the videos, fixed links and emojis, which the wiki renders as images, and two places in `admin/orders` where the wiki swallows square brackets.
- [ ] All links to anchors within the docs point to an existing heading. VitePress does not check this itself. Anchors that are already broken in the wiki, such as those in `admin/foodsoft-5.md`, stay as they are and are listed in the final report.
- [ ] The sidebar has the same groups, order, labels and icons as the wiki's menu, plus the added pages. Every page is in it.
- [ ] All images load when the site is served under a base path such as `/foodsoft/master/`.
- [ ] These pages were checked in a browser, in light and dark mode: home, `usage/navigation`, `usage/order`, `admin/orders`, `admin/setting-javascripts`, `ressources/videos`.
- [ ] The multi-version build was run locally with a temporary clone containing at least two test tags with docs, one without, and a preview branch. The overview page links to the right versions.
- [ ] The trigger table above was checked against the workflow files. Say clearly that the real GitHub runs and the deployment are untested until a preview branch has been pushed.

Finish with a short report: source commit, fixed and remaining broken links, everything that looks different from the wiki, the manual steps, and an assessment of how tricky the migration was.

## Outlook

**Not** part of this plan, but keep it in mind so that it does not take much effort later:

1. Using further prompts and sources, the missing 5.0 docs should be added to the current German documentation.
2. Translate the docs into other languages, using this project's locales and code to find the right terms.
3. Allow editing the docs through Sveltia CMS or PagesCMS. This is another reason to keep pages as plain Markdown, with simple front matter and no Vue components.
4. (Unlikely) Add a third-party commenting feature to the pages.
