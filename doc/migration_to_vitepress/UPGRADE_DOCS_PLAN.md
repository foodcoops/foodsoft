Modifiy the vitepress docs in the following steps (commit as me - lentschi - after every step with a meaningful short message prefixed by `On #1170: `):

1. Remove the "Umstieg auf Foodsoft 5" page as you indicated.
2. Fix errors in ortography, grammar and layouting (like line breaks etc.) on all the remaining pages.
3. Identify and remove all the references to Austrian pages / features logically only possible in Austria. Stash them in this directory somehow - I later want to re-introduce them in the Austrian fork, which will publish the docs GitHub pages separately from upstream.
4. The docs have been written for foodsoft 4.x only - so now add documentation about 5.x
    1. modify/extend existing docs wherever necessary, also replacing old screenshots
    2. write migration guide page for foodsoft users
5. Translate the German vitepress into all other languages available in foodsoft:
    1. First, we need to agree on certain technical terms. Let's create a markdown table for this with terms in English and German and discuss it before proceeding. This table should be added to this folder to make it easier to change terms later on.
    2. A lot of rails translations have only been done for English, German and partially for Dutch, so - as a prerequisite - translate it into the remaining foodsoft languages. There's already `feature/1101/Fix-missing-translations` in which I used a DeepL script to translate everything, but I think we should discard `2355fdf45` in that branch as it didn't take into account said technical terms. (Note: `8039a99b3` might not be perfect either, but I'd like you to disregard it for now as it has little impact on the docs.) When done with this sub-step, rebase and continue on `docs-preview/1170/Move-docs-to-vitepress`.
    3. Based on these rails translations, translate the docs themselves into all of foodsoft languages. Do a check on the web first, if you can find any other meaningful up-to-date documentation in other languages that isn't already covered by our German docs in a greater extent and if you do, ask me how to handle that.
    4. Swap the German screenshots with ones taken in the respective languages.
