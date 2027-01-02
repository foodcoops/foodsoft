import { defineConfig, type DefaultTheme } from 'vitepress'
import { checkAnchors } from '../scripts/check-anchors.mjs'
import { checkForkLinks, forkHint, inactiveLanguages, languages, onlyActive } from './fork.mjs'
import { loadSidebar } from './sidebar/index.mjs'

// Set by the build that publishes several versions
const version = process.env.DOCS_VERSION
const overviewUrl = process.env.DOCS_OVERVIEW_URL
const allVersions: { name: string; preview: boolean; languages: string[] }[] = JSON.parse(process.env.DOCS_VERSIONS ?? '[]')

function versionNav(language: string, labels: { version: string; previews: string; all: string }): DefaultTheme.NavItem[] {
  if (!version || !overviewUrl) return []

  const toItem = (text: string, path: string) => ({ text, link: overviewUrl + path, target: '_self', noIcon: true })
  // Not every page exists in every version, so link to the start page. Without the language, it chooses one itself.
  const versionItems = (preview: boolean) => allVersions
    .filter((other) => other.preview === preview)
    .map(({ name, languages }) => toItem(name, languages.includes(language) ? `${name}/${language}/` : `${name}/`))
  const previews = versionItems(true)

  return [{
    text: `${labels.version}: ${version}`,
    items: [
      ...versionItems(false),
      ...(previews.length ? [{ text: labels.previews, items: previews }] : []),
      { items: [toItem(labels.all, '')] }
    ]
  }]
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

type ThemeConfig = DefaultTheme.Config & {
  translationNotice?: { text: string; original: string; contribute: string }
}

// The start page only forwards to the language of the browser, or to English
const defaultLanguage = languages.includes('en') ? 'en' : languages[0]
const redirect = `location.replace(\`./\${/^(${languages.join('|')})\\b/i.exec(navigator.language)?.[1].toLowerCase() ?? '${defaultLanguage}'}/\`)`

export default defineConfig<ThemeConfig>({
  title: 'Foodsoft',
  cleanUrls: true,
  srcExclude: ['README.md', 'scripts/**', ...inactiveLanguages.map((language) => `${language}/**`)],
  ignoreDeadLinks: 'localhostLinks',
  buildEnd(siteConfig) {
    checkForkLinks(siteConfig)
    checkAnchors(siteConfig)
  },
  transformPageData(pageData) {
    // VitePress does not escape the description in the meta tag, so a double quote would break the HTML of the page
    pageData.description = pageData.description.replaceAll('"', "'")
    pageData.frontmatter.forkHint = forkHint(pageData.relativePath)
    if (pageData.relativePath === 'index.md') pageData.frontmatter.head = [['script', {}, redirect]]
  },
  markdown: {
    breaks: true,
    anchor: { slugify }
  },
  locales: onlyActive({
    de: {
      label: 'Deutsch',
      lang: 'de',
      link: '/de/',
      title: 'Foodsoft-Dokumentation',
      themeConfig: {
        nav: versionNav('de', { version: 'Version', previews: 'Vorschau', all: 'Alle Versionen' }),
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
        nav: versionNav('en', { version: 'Version', previews: 'Previews', all: 'All versions' }),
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
    },
    nl: {
      label: 'Nederlands',
      lang: 'nl',
      link: '/nl/',
      title: 'Foodsoft-documentatie',
      themeConfig: {
        nav: versionNav('nl', { version: 'Versie', previews: 'Voorvertoningen', all: 'Alle versies' }),
        sidebar: loadSidebar('nl'),
        outline: { level: [1, 3], label: 'Op deze pagina' },
        // Shown on every page. Remove it when somebody who speaks the language has reviewed the translation.
        translationNotice: {
          text: 'Deze pagina is door AI vertaald en nog niet door een mens nagekeken.',
          original: 'Engelse versie',
          contribute: 'Help mee om de vertaling te verbeteren'
        },
        footer: {
          message: 'Teksten en afbeeldingen: CC BY-SA, door de auteurs van de <a href="https://docs.foodcoops.net/de/home">Foodsoft-documentatie</a>'
        },
        docFooter: { prev: 'Vorige pagina', next: 'Volgende pagina' },
        darkModeSwitchLabel: 'Weergave',
        lightModeSwitchTitle: 'Naar licht thema overschakelen',
        darkModeSwitchTitle: 'Naar donker thema overschakelen',
        sidebarMenuLabel: 'Menu',
        returnToTopLabel: 'Naar boven',
        langMenuLabel: 'Taal wijzigen',
        skipToContentLabel: 'Naar de inhoud',
        notFound: {
          title: 'Pagina niet gevonden',
          quote: 'Deze pagina bestaat niet (meer).',
          linkLabel: 'Naar de startpagina',
          linkText: 'Naar de startpagina'
        }
      }
    }
  }),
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
          },
          nl: {
            translations: {
              button: { buttonText: 'Zoeken', buttonAriaLabel: 'Zoeken' },
              modal: {
                displayDetails: 'Details weergeven',
                resetButtonTitle: 'Zoekopdracht wissen',
                backButtonTitle: 'Zoeken sluiten',
                noResultsText: 'Geen resultaten voor',
                footer: {
                  selectText: 'selecteren',
                  selectKeyAriaLabel: 'Enter',
                  navigateText: 'navigeren',
                  navigateUpKeyAriaLabel: 'Pijl omhoog',
                  navigateDownKeyAriaLabel: 'Pijl omlaag',
                  closeText: 'sluiten',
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
