# Plan

1. Read https://docs.foodcoops.net/de/home (There's also a synced https://github.com/foodcoops/user-docs, if that helps) recursively and transform it into a vitepress (using markdown) in this project (somewhere under `doc/`):
   * The setup should be prepared to be multilingual, but for now only migrate German.
   * Do not correct any typos etc. while migrating..

2. Modify the github workflows configured in this project to create the static html and host it through GitHub pages:
   * One documentation should be created for each release tag in git for which vitepress has been configured (so far none of course, since we're only getting this started now).  
   * In addition one documentation should be created for the current master
   * The GitHub pages should contain an index at the root level linking to the master and all past releases that already contained vitepress.
   * The whole current ruby CI stuff should **not** run, if only vitepress docs have changed. Vice-versa: If only things **other** than the docs have changed in a commit, only the ruby CI stuff should run.

# Outlook

**Not** part of the plan, but things I might want to do in the future (keep in mind so changes aren't a lot of effort later):

1. Translate the docs to other missing (parts of) translations by using this codebase's locales and code to determine how certain terms need to be translated.
2. Allow editing the docs through Sveltia CMS.
3. (Unlikely requirement: Enable some kind of third-party commenting feature for vitepress doc pages)
