// Converts the German user docs from Wiki.js to VitePress pages in doc/user.
//
//   git clone -b v5 https://github.com/foodcoops/user-docs /tmp/user-docs
//   node doc/migration_to_vitepress/convert.mjs /tmp/user-docs
//
// The Markdown comes from the clone; the page list, the images and the menu come from the wiki itself.
// Everything this script writes is overwritten on each run, so put corrections into FIXES below.
import fs from 'node:fs'
import path from 'node:path'
import { fileURLToPath } from 'node:url'

const WIKI = 'https://docs-new.foodcoops.at'
const ICONS = 'https://cdn.jsdelivr.net/npm/@mdi/svg@7.4.47/svg'
const TARGET = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '../user')
const SIDEBAR = path.join(TARGET, '.vitepress/sidebar')

const SKIP = [
  // Leftovers of the pages of the same name in de/documentation/development/
  '/de/documentation/dev/first-steps',
  '/de/documentation/howtowrite',
  // Leftover of reverted texts, see WIKI_ADDITIONS.md
  '/de/documentation/admin/foodsoft-5'
]

// Links that are broken in the wiki as well: [page, old, new, number of occurrences]
const FIXES = [
  ['/de/documentation/admin/finances/accounts', '](../Bestellungen)', '](/de/documentation/admin/orders#bestellung-abrechnen)', 1],
  ['/de/documentation/admin/finances/invoices', '](./Lager)', '](/de/documentation/admin/storage)', 2],
  ['/de/documentation/admin/finances/invoices', '](./Bestellung)', '](/de/documentation/admin/orders)', 1],
  ['/de/documentation/admin/finances/bank-accounts', '](/de/https://forum.foodcoops.at/', '](https://forum.foodcoops.at/', 1],
  ['/de/documentation/development/howtowrite', '](forum.foodcoops.at)', '](https://forum.foodcoops.at)', 1],
  ['/de/documentation/usage/order', '](/de/documentation/usage/order-group)', '](/de/documentation/usage/profile-ordergroup)', 1]
]

// Pages that are missing in the menu of the wiki
const FINANCES = ['accounts', 'invoices', 'bank-accounts', 'value-added-tax', 'deposits']
  .map((name) => `/de/documentation/admin/finances/${name}`)
const GROUPS = [
  { link: '/de/documentation/usage', extra: ['/de/documentation/ressources/videos', '/de/tutorials/toleranz'] },
  {
    link: '/de/documentation/admin',
    extra: ['faq', 'datenbank', 'lists', 'setting-javascripts', 'foodsoft-demo', 'request-foodsoftinstance']
      .map((name) => `/de/documentation/admin/${name}`)
  },
  { link: '/de/documentation/development', extra: [] }
]
const ARCHIVE = { text: 'Archiv', items: ['/de/archive/fs-admin'] }

const source = process.argv[2]
if (!source || !fs.existsSync(path.join(source, 'de/home.md'))) {
  console.error('Usage: node convert.mjs <clone of foodcoops/user-docs, branch v5>')
  process.exit(1)
}

async function download(url) {
  const response = await fetch(url)
  if (!response.ok) throw new Error(`${response.status} for ${url}`)
  return response
}

function write(file, content) {
  fs.mkdirSync(path.dirname(file), { recursive: true })
  fs.writeFileSync(file, content)
}

function listPages(dir) {
  return fs.readdirSync(path.join(source, dir), { withFileTypes: true }).flatMap((entry) => {
    if (entry.isDirectory()) return listPages(`${dir}/${entry.name}`)
    return entry.name.endsWith('.md') ? [`/${dir}/${entry.name.slice(0, -3)}`] : []
  })
}

function convertFrontmatter(frontmatter) {
  // A field is its line plus the indented lines after it
  const fields = frontmatter.match(/^\S.*(?:\n[ \t]+.*)*/gm)
  return fields.filter((field) => /^(title|description):/.test(field)).join('\n')
}

function convertPage(page) {
  const text = fs.readFileSync(path.join(source, `${page}.md`), 'utf8').replace(/\r\n/g, '\n')
  const [, frontmatter, content] = text.match(/^---\n([\s\S]*?)\n---\n([\s\S]*)$/)

  let body = content
    .replace(/(!\[[^\]]*\]\(\S+) +=(\d+)x\)/g, '$1){width=$2}')
    .replace(/(\]\(\/de\/[^)#\s]*)\/(?=[)#])/g, '$1')
    .replace(/\]\(\/de\/home(?=[)#])/g, '](/de/')

  for (const [fixPage, from, to, expected] of FIXES) {
    if (fixPage !== page) continue
    const parts = body.split(from)
    if (parts.length - 1 !== expected) {
      console.warn(`WARNING ${page}: expected "${from}" ${expected}x, found it ${parts.length - 1}x. Is the fix still needed?`)
    }
    body = parts.join(to)
  }

  return `---\n${convertFrontmatter(frontmatter)}\n---\n\n${body.trim()}\n`
}

async function convertSidebar(pages, titles) {
  const { id } = await (await download(`${WIKI}/_api/sites/current`)).json()
  const api = `${WIKI}/_api/sites/${id}/navigation`
  const { navigationId } = await (await download(`${api}/path?path=home&locale=de-DE`)).json()
  const menu = await (await download(`${api}/${navigationId}`)).json()

  const pageItem = (link) => ({ text: titles[link], link })
  const sidebar = []
  let items = sidebar
  for (const entry of menu) {
    if (entry.type === 'separator') continue
    if (entry.type === 'header') {
      items = []
      sidebar.push({ text: entry.label.trim(), items })
      continue
    }
    const item = {
      text: entry.label.trim(),
      icon: entry.icon.replace('mdi:', ''),
      link: entry.target === '/' ? '/de/' : entry.target
    }
    if (item.link === '/de/documentation/admin/finances') {
      item.collapsed = true
      item.items = FINANCES.map(pageItem)
    }
    items.push(item)
  }

  for (const { link, extra } of GROUPS) {
    const group = sidebar.find((entry) => entry.items?.some((item) => item.link.startsWith(`${link}/`)))
    group.link = link
    group.items.push(...extra.map(pageItem))
  }
  sidebar.push({ text: ARCHIVE.text, items: ARCHIVE.items.map(pageItem) })

  const flatten = (list) => list.flatMap((item) => [item, ...flatten(item.items ?? [])])
  const all = flatten(sidebar)
  const links = all.map((item) => item.link).filter(Boolean)
  const expected = pages.map((page) => (page === '/de/home' ? '/de/' : page))
  const missing = expected.filter((link) => !links.includes(link))
  const unknown = links.filter((link) => !expected.includes(link))
  if (missing.length || unknown.length || new Set(links).size !== links.length) {
    throw new Error(`Sidebar does not match the pages. Missing: ${missing}. Unknown: ${unknown}. Or there are duplicates.`)
  }

  fs.rmSync(path.join(SIDEBAR, 'icons'), { recursive: true, force: true })
  for (const icon of new Set(all.map((item) => item.icon).filter(Boolean))) {
    write(path.join(SIDEBAR, 'icons', `${icon}.svg`), await (await download(`${ICONS}/${icon}.svg`)).text())
  }
  write(path.join(SIDEBAR, 'de.json'), `${JSON.stringify(sidebar, null, 2)}\n`)
}

const sitemap = await (await download(`${WIKI}/sitemap.xml`)).text()
const wikiPages = [...sitemap.matchAll(/<loc>([^<]*)<\/loc>/g)]
  .map((match) => decodeURI(new URL(match[1]).pathname))
  .filter((page) => page.startsWith('/de/'))
  .sort()
const sourcePages = listPages('de').sort()
const difference = [
  ...wikiPages.filter((page) => !sourcePages.includes(page)).map((page) => `only in the wiki: ${page}`),
  ...sourcePages.filter((page) => !wikiPages.includes(page)).map((page) => `only in the clone: ${page}`)
]
if (difference.length) throw new Error(`The clone does not match the wiki:\n${difference.join('\n')}`)

const pages = sourcePages.filter((page) => !SKIP.includes(page))
const images = new Set()
const titles = {}
fs.rmSync(path.join(TARGET, 'de'), { recursive: true, force: true })
for (const page of pages) {
  const markdown = convertPage(page)
  titles[page] = markdown.match(/^title: *(.*)$/m)[1].replace(/^'(.*)'$/, '$1').replaceAll("''", "'")
  for (const match of markdown.matchAll(/!\[[^\]]*\]\((\/[^)\s]+)/g)) images.add(match[1])
  write(path.join(TARGET, `${page === '/de/home' ? '/de/index' : page}.md`), markdown)
}

fs.rmSync(path.join(TARGET, 'public'), { recursive: true, force: true })
const queue = [...images]
await Promise.all(Array.from({ length: 6 }, async () => {
  for (let image = queue.pop(); image; image = queue.pop()) {
    const response = await download(`${WIKI}/_files${image}`)
    write(path.join(TARGET, 'public', decodeURI(image)), Buffer.from(await response.arrayBuffer()))
  }
}))

await convertSidebar(pages, titles)
console.log(`Converted ${pages.length} pages and ${images.size} images.`)
