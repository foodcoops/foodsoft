# User documentation

The documentation for people who use or administer Foodsoft, built with [VitePress](https://vitepress.dev/). It is currently only available in German.

## Preview locally

You need Node.js 22 or later.

```sh
cd doc/user
npm ci
npm run dev
```

Before you open a pull request, run `npm run build`. It fails if a link points to a page that does not exist. Links to a missing heading are not detected.

> [!WARNING]
> Do not start the preview with `--host`. The Vite version that VitePress 1 uses has a known security hole if its development server can be reached from the network.

## Edit or add a page

- Pages are Markdown files in `de/`. The path of the file is the address of the page.
- Set `title` and `description` at the top of the file. The title is shown above the content, so do not repeat it as a heading.
- A single line break in the Markdown is also a line break on the page.
- Images belong in `public/uploads-de/` and are included with `![Description](/uploads-de/example.png)`. To limit the width, add `{width=400}` directly after it.
- For a coloured box, add one of `{.is-info}`, `{.is-success}`, `{.is-warning}` or `{.is-danger}` in the line after a quote:

  ```md
  > Only administrators can do this.
  {.is-info}
  ```

- Add new pages to the menu in `.vitepress/sidebar/de.json`. The optional `icon` is the name of a file in `.vitepress/sidebar/icons/`. You can download more from [Material Design Icons](https://pictogrammers.com/library/mdi/).

## Add a language

For French, for example:

1. Put the pages into `fr/`, with the same file names as in `de/`.
2. Add the menu as `.vitepress/sidebar/fr.json`.
3. In `.vitepress/config.mts`, copy the `de` entry in `locales` and the one in the search options, and translate the texts.

The language menu appears as soon as there is more than one language.

## How versions get published

[The Docs workflow](../../.github/workflows/docs.yml) publishes the docs at <https://foodcoops.net/foodsoft/>:

| Address | Content | Updated by |
| --- | --- | --- |
| `/foodsoft/master/` | Development version | Pushing docs changes to `master` |
| `/foodsoft/v5.0.0/` | Docs of that release | Pushing the tag `v5.0.0` |
| `/foodsoft/preview-1170/` | Proposed changes | Pushing docs changes to the branch `docs-preview/1170` |

- The docs of a release never change. Corrections are published with the next release.
- To show changes to others before they are merged, push them to a preview branch: `git push origin HEAD:docs-preview/<name>`. Slashes in the name become hyphens in the address. Delete that branch when you no longer need it. The preview disappears with the next deployment.
- If `master` or a release fails to build, nothing is deployed and the published site stays as it is.

Every deployment builds all versions. To do this locally, run `git fetch --tags origin` and then the following command in the main folder of the repository. It builds what is on `origin`, not your local changes:

```sh
node doc/user/scripts/build-versions.mjs http://localhost:8080/foodsoft /tmp/foodsoft-docs
```

The version menu gets its content from the environment variables `DOCS_VERSION` and `DOCS_OVERVIEW_URL`. Keep supporting them, because the build script on `master` also builds the older releases.

## License

The texts and images in `de/` and `public/` are licensed under CC BY-SA, not under the AGPL like Foodsoft itself. They were written by the authors of the [Foodsoft documentation wiki](https://docs-new.foodcoops.at/de/home). The icons in `.vitepress/sidebar/icons/` are from Material Design Icons and licensed under the Apache License 2.0.
