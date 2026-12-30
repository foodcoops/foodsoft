import { defineConfig, type DefaultTheme } from 'vitepress'
import { checkAnchors } from '../scripts/check-anchors.mjs'
import { loadSidebar } from './sidebar/index.mjs'

// Set by the build that publishes several versions
const version = process.env.DOCS_VERSION
const overviewUrl = process.env.DOCS_OVERVIEW_URL

function versionNav(current: string, allVersions: string): DefaultTheme.NavItem[] {
  if (!version || !overviewUrl) return []
  return [{ text: `${current}: ${version}`, items: [{ text: allVersions, link: overviewUrl, target: '_self', noIcon: true }] }]
}

// Same heading anchors as in the wiki the docs come from, so that existing links keep working
function slugify(text: string): string {
  return text
    .trim()
    .toLowerCase()
    .replace(/[^\p{L}\p{N}\s_-]/gu, '')
    .replace(/[\s-]+/g, '-')
    .slice(0, 100)
}

export default defineConfig({
  title: 'Foodsoft',
  cleanUrls: true,
  srcExclude: ['README.md', 'scripts/**'],
  ignoreDeadLinks: 'localhostLinks',
  buildEnd: checkAnchors,
  transformPageData(pageData) {
    // VitePress does not escape the description in the meta tag, so a double quote would break the HTML of the page
    pageData.description = pageData.description.replaceAll('"', "'")
  },
  markdown: {
    breaks: true,
    anchor: { slugify }
  },
  locales: {
    de: {
      label: 'Deutsch',
      lang: 'de',
      link: '/de/',
      title: 'Foodsoft-Dokumentation',
      themeConfig: {
        nav: versionNav('Version', 'Alle Versionen'),
        sidebar: loadSidebar('de'),
        outline: { level: [1, 3], label: 'Auf dieser Seite' },
        footer: {
          message: 'Texte und Bilder: CC BY-SA, von den Autorinnen und Autoren der <a href="https://docs.foodcoops.net/de/home">Foodsoft-Dokumentation</a>'
        },
        docFooter: { prev: 'Vorherige Seite', next: 'Nächste Seite' },
        darkModeSwitchLabel: 'Erscheinungsbild',
        lightModeSwitchTitle: 'Zum hellen Design wechseln',
        darkModeSwitchTitle: 'Zum dunklen Design wechseln',
        sidebarMenuLabel: 'Menü',
        returnToTopLabel: 'Nach oben',
        langMenuLabel: 'Sprache wechseln',
        skipToContentLabel: 'Zum Inhalt springen',
        notFound: {
          title: 'Seite nicht gefunden',
          quote: 'Diese Seite gibt es nicht (mehr).',
          linkLabel: 'Zur Startseite',
          linkText: 'Zur Startseite'
        }
      }
    },
    en: {
      label: 'English',
      lang: 'en',
      link: '/en/',
      title: 'Foodsoft documentation',
      themeConfig: {
        nav: versionNav('Version', 'All versions'),
        sidebar: loadSidebar('en'),
        outline: { level: [1, 3], label: 'On this page' },
        footer: {
          message: 'Texts and images: CC BY-SA, by the authors of the <a href="https://docs.foodcoops.net/de/home">Foodsoft documentation</a>'
        },
        docFooter: { prev: 'Previous page', next: 'Next page' },
        darkModeSwitchLabel: 'Appearance',
        lightModeSwitchTitle: 'Switch to light theme',
        darkModeSwitchTitle: 'Switch to dark theme',
        sidebarMenuLabel: 'Menu',
        returnToTopLabel: 'Return to top',
        langMenuLabel: 'Change language',
        skipToContentLabel: 'Skip to content',
        notFound: {
          title: 'Page not found',
          quote: 'This page does not exist (any more).',
          linkLabel: 'Go to the start page',
          linkText: 'Go to the start page'
        }
      }
    }
  },
  themeConfig: {
    search: {
      provider: 'local',
      options: {
        // The page title is not part of the Markdown. Add it to the index, one level above the headings of the page.
        _render(src, env, md) {
          const html = md.render(src, env).replace(/<(\/?)h([1-5])(?=[\s>])/g, (_, slash, level) => `<${slash}h${+level + 1}`)
          const title = md.utils.escapeHtml(String(env.frontmatter?.title ?? ''))
          return `<h1 id="page-title">${title} <a href="#page-title"></a></h1>\n${html}`
        },
        locales: {
          de: {
            translations: {
              button: { buttonText: 'Suchen', buttonAriaLabel: 'Suchen' },
              modal: {
                displayDetails: 'Details anzeigen',
                resetButtonTitle: 'Suche zurücksetzen',
                backButtonTitle: 'Suche schließen',
                noResultsText: 'Keine Ergebnisse für',
                footer: {
                  selectText: 'auswählen',
                  selectKeyAriaLabel: 'Eingabetaste',
                  navigateText: 'navigieren',
                  navigateUpKeyAriaLabel: 'Pfeil nach oben',
                  navigateDownKeyAriaLabel: 'Pfeil nach unten',
                  closeText: 'schließen',
                  closeKeyAriaLabel: 'Escape'
                }
              }
            }
          },
          en: {
            translations: {
              button: { buttonText: 'Search', buttonAriaLabel: 'Search' },
              modal: {
                displayDetails: 'Display details',
                resetButtonTitle: 'Reset search',
                backButtonTitle: 'Close search',
                noResultsText: 'No results for',
                footer: {
                  selectText: 'to select',
                  selectKeyAriaLabel: 'Enter',
                  navigateText: 'to navigate',
                  navigateUpKeyAriaLabel: 'Arrow up',
                  navigateDownKeyAriaLabel: 'Arrow down',
                  closeText: 'to close',
                  closeKeyAriaLabel: 'Escape'
                }
              }
            }
          }
        }
      }
    }
  }
})
