# User documentation

The documentation for people who use or administer Foodsoft, built with [VitePress](https://vitepress.dev/). It is available in German, English and Dutch.

## Preview locally

You need Node.js 22 or later.

```sh
cd doc/user
npm ci
npm run dev
```

Before you open a pull request, run `npm run build`. It fails if a link points to a page or a heading that does not exist.

> [!WARNING]
> Do not start the preview with `--host`. The Vite version that VitePress 1 uses has a known security hole if its development server can be reached from the network.

## Edit or add a page

- Pages are Markdown files in `de/`, `en/` and `nl/`. The path of the file is the address of the page. A page has the same file name in every language, because the language menu depends on it.
- If you change a page, please also change it in the other languages. If you do not speak one of them, say so in the pull request.
- Set `title` and `description` at the top of the file. The title is shown above the content, so do not repeat it as a heading.
- A single line break in the Markdown is also a line break on the page.
- Images belong in the folder of the language, for example `public/uploads-en/`, and are included with `![Description](/uploads-en/example.png)`. They have the same file name in every language. Most of them are [made by a script](scripts/screenshots/README.md). To limit the width, add `{width=400}` directly after it.
- For a coloured box, add one of `{.is-info}`, `{.is-success}`, `{.is-warning}` or `{.is-danger}` in the line after a quote:

  ```md
  > Only administrators can do this.
  {.is-info}
  ```

- Add new pages to the menu of each language in `.vitepress/sidebar/`. The optional `icon` is the name of a file in `.vitepress/sidebar/icons/`. You can download more from [Material Design Icons](https://pictogrammers.com/library/mdi/).

## Add a language

For French, for example:

1. Put the pages into `fr/`, with the same file names as in `en/`.
2. Add the menu as `.vitepress/sidebar/fr.json`.
3. In `.vitepress/config.mts`, copy the `en` entry in `locales` and the one in the search options, and translate the texts.
4. If nobody who speaks the language has reviewed an AI translation yet, add a `translationNotice` to `themeConfig`, as in the `nl` entry. It is shown on every page. Remove it after the review.
5. Take the pictures in the new language as described in the [README of the screenshots](scripts/screenshots/README.md).

## Docs of a fork

A fork of the Foodsoft can publish these docs with its own additions, e.g. for one country. So that updates from upstream don't cause merge conflicts, it should only add files and not change the existing ones:

- Put your own pages into a new folder in each language, and your own pictures into a new folder in `public/`.
- Create `.vitepress/fork.json`. It does not exist upstream. All settings are optional:

  ```json
  {
    "languages": ["de", "en"],
    "sidebar": {
      "en": [{ "text": "Our country", "link": "/en/our-country/" }]
    },
    "hints": {
      "/en/documentation/admin/finances/value-added-tax": { "text": "In our country: VAT rates", "link": "/en/our-country/value-added-tax" }
    }
  }
  ```

  - `languages`: the languages to publish. Do not delete the files of the others, because that would cause a conflict whenever they change upstream.
  - `sidebar`: additional menu entries for each language. They are shown below the welcome page.
  - `hints`: links to your own pages, shown at the top of existing ones.

If a page in `fork.json` does not exist (any more), the build fails.

## How versions get published

[The Docs workflow](../../.github/workflows/docs.yml) publishes the docs at <https://foodcoops.net/foodsoft/>:

| Address | Content | Updated by |
| --- | --- | --- |
| `/foodsoft/master/` | Development version | Pushing docs changes to `master` |
| `/foodsoft/v5.0.0/` | Docs of that release | Pushing the tag `v5.0.0` |
| `/foodsoft/preview-1170/` | Proposed changes | Pushing docs changes to the branch `docs-preview/1170` |

- The docs of a release never change. Corrections are published with the next release.
- To show changes to others before they are merged, push them to a preview branch: `git push origin HEAD:docs-preview/<name>`. Slashes in the name become hyphens in the address.
- If `master` or a release fails to build, nothing is deployed and the published site stays as it is.

### Remove a version

A version is published as long as its branch or tag exists. So to remove a preview, delete its branch: `git push origin --delete docs-preview/<name>`.

This does not start a deployment. The preview only disappears from the site and the overview with the next one. To start one right away, do one of the following on GitHub under *Actions* > *Docs*:

- Click *Run workflow*. This button only exists if the workflow is on the default branch.
- Open an earlier run that was started by a push and click *Re-run all jobs*. The branch of that run must still exist.

To remove a release, delete its tag in the same way. Usually, you should not do this, because people may still use that release.

### Build all versions locally

Every deployment builds all versions. To do this locally, run `git fetch --tags origin` and then the following command in the main folder of the repository. It builds what is on `origin`, not your local changes:

```sh
node doc/user/scripts/build-versions.mjs http://localhost:8080/foodsoft /tmp/foodsoft-docs
```

The version menu lists the development version and all releases. Previews are only listed in other previews. The menu gets its content from the environment variables `DOCS_VERSION`, `DOCS_VERSIONS` and `DOCS_OVERVIEW_URL`. Do not rename them or change their format, because the build script on `master` also builds the older releases.

## License

The texts and images in `de/`, `en/`, `nl/` and `public/` are licensed under CC BY-SA, not under the AGPL like Foodsoft itself. They were written by the authors of the [Foodsoft documentation wiki](https://docs.foodcoops.net/de/home). The icons in `.vitepress/sidebar/icons/` are from Material Design Icons and licensed under the Apache License 2.0.
