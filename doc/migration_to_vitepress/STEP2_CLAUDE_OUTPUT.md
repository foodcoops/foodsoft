Step 2 is finished and works locally, but **the GitHub workflow itself is untested until you push a preview branch**. Nothing is committed.

### What's new
- **[build-versions.mjs](doc/user/scripts/build-versions.mjs)** builds `master`, all `v*` releases and all previews into one site. It also creates the overview page and a "Page not found" page that links to it. Both are in English because all languages will share them.
- **[docs.yml](.github/workflows/docs.yml)** publishes that site. For pull requests it only checks that the docs build.
- **Ruby, RuboCop and Docker Hub** now skip changes that only affect the docs; I changed nothing else in those workflows.

### Tested locally
- **Versions:** I used a throwaway clone with three test releases, the existing tags without docs, and two previews. The right versions were built, in the right order, and tags without docs were left out.
- **Links:** all 12,731 internal links and files in the combined site resolve, and switching versions works in a browser.
- **Failures:** a broken `master` stops the build, so nothing would be deployed. A broken preview is skipped, unless its own push started the run.
- **Triggers:** a simulation using the real workflow files matches the table in the plan, including for tags.

The full build took 54 seconds for six versions, so runs will get slower with each release.

### Trying it on GitHub
1. In **Settings > Environments > `github-pages`**, add the branch rule `docs-preview/**` and the tag rule `v*`. At the moment, only `master` and `feat/user-docs` are allowed.
2. In **Settings > Pages**, check that the source is "GitHub Actions".
3. Commit the changes, then run `git push origin HEAD:docs-preview/1170`.

The preview should then be at https://foodcoops.net/foodsoft/preview-1170/. This push replaces the old docs that are online there now. On the live site, also open `/de/documentation/admin`: it is both a page and a folder, and I could only test that with my own server, not GitHub's.

### Also noticed
The linter warns that `actions/checkout@v2` in the Ruby and RuboCop workflows is too old to run on GitHub. I left it alone because the plan rules out other changes there, but check it if those workflows fail.

Only step 3 is left: the README, plus the license note there and in the site footer. Should I go on with it now, or do you want to try the preview first?
