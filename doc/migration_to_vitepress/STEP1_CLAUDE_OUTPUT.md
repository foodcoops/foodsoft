Step 1 is done: the German docs now build as a VitePress site in [doc/user/](doc/user/), with 35 pages, 116 images and the wiki's menu. The dead link check is on and passes. Nothing is committed.

To look at it yourself: `cd doc/user && npm ci && npm run dev`, then open the address it prints.

### Checks
- **Compared with the wiki:** text, heading anchors, images, callouts and link targets match on all 35 pages, apart from the differences listed below.
- **Repeatable:** running the conversion twice gives identical files.
- **In a browser:** all pages and images load under `/foodsoft/master/`, and the search works. I looked at the six pages from the plan, but only the home page in both light and dark mode.
- **Not tested:** video playback, because my test browser couldn't run the YouTube player.

### Differences from the wiki
- **Repaired links:** I fixed the 7 broken links from the plan, as all their targets were obvious.
- **Still broken, as in the wiki:** 12 links open the right page but point to a section that doesn't exist. Eight are in `admin/foodsoft-5`, two in `finances/accounts`, and one each in `admin/general` and `usage/navigation`.
- **Square brackets:** in two places in `admin/orders`, the wiki drops them (`params:id` instead of `params[:id]`). I kept the correct text from the Markdown.

### Good to know
- **Outdated text on the home page:** it still tells readers to use the comment function and edit in Wiki.js. I left it as it is because of the "no content changes" rule, but it should be changed before the real launch.
- **Security warnings:** `npm audit` reports 3 vulnerable packages, one of them critical, with no fix available for VitePress 1.x. The critical one affects the local dev server when it is reachable from the network, so don't start it with `--host`. The published site is plain static files.

The source was commit `7a96d26`, with the wiki fetched on 2026-12-27. The scripts are [convert.mjs](doc/migration_to_vitepress/convert.mjs) and [compare.mjs](doc/migration_to_vitepress/compare.mjs). I also added a few details to the plan that step 2 needs.

Do you want to look at the site first, or should I go on to step 2, the GitHub Pages workflow?
