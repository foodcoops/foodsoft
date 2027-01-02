Step 3 is done, so all three steps of the plan are implemented. The step 3 changes aren't committed yet, and publishing on GitHub is still untested.

### Step 3
- **[doc/user/README.md](doc/user/README.md)** explains how to preview the docs, edit or add pages, add a language, and how versions get published. I tested the language steps with a small French sample.
- **License:** "CC BY-SA", without a version, is now stated there, in the footer of every docs page and in the license section of the [main README](README.md). The footer credits the authors and links to the wiki.
- **Main README:** it now also links to the published docs. That link shows the old docs until the first deployment.

### Final report
- **Source:** `user-docs` commit `7a96d26`, with the wiki fetched on 2026-12-27.
- **Links:** 7 broken links are fixed. 12 links still point to sections that don't exist, as they do in the wiki; 8 of them are in the Foodsoft 5 guide.
- **Differences from the wiki:**
  - The table of contents is on the right, and the colours differ.
  - 18 more pages are in the menu.
  - Square brackets that the wiki drops in two places are kept.
- **How tricky was it?** Moderately. The text carried over almost unchanged, and the script can redo the conversion in seconds. Most of the work went into details such as identical heading anchors, page titles, the search and publishing several versions.

### What you need to do
1. Commit step 3.
2. In **Settings > Environments > `github-pages`**, allow `docs-preview/**` branches and `v*` tags.
3. In **Settings > Pages**, check that the source is "GitHub Actions".
4. Run `git push origin HEAD:docs-preview/1170`, then check https://foodcoops.net/foodsoft/preview-1170/. This replaces the old docs there. Please also try a video and open `/de/documentation/admin` directly, as I couldn't fully test either.

### Before merging
- Run the conversion once more if the wiki has changed, then delete `doc/migration_to_vitepress/`.
- Decide what happens to the wiki. The home page and the writing guide (`development/howtowrite`) still tell people to edit there, but those edits would no longer reach the new docs.
- If you ever make the Ruby workflows required checks, pull requests that only change docs would be blocked, because those workflows don't run for them.
