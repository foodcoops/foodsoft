// Compares the built docs with the wiki, page by page: text, heading anchors, images and links to anchors.
//
//   (cd doc/user && npm run build -- --base /foodsoft/master/)
//   node doc/migration_to_vitepress/compare.mjs /foodsoft/master/
import fs from 'node:fs'
import path from 'node:path'
import { fileURLToPath } from 'node:url'

const WIKI = 'https://docs-new.foodcoops.at'
const USER = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '../user')
const DIST = path.join(USER, '.vitepress/dist')
const base = process.argv[2] ?? '/'

// The wiki swallows square brackets here. The Markdown has them, and they belong there.
const WIKI_BUGS = {
  '/de/documentation/admin/orders': [
    ['params<span>:id</span>', 'params[:id]'],
    ['<span><em>...Foodcoop...</em></span>', '[<em>...Foodcoop...</em>]']
  ]
}

const decode = (html) => html
  .replace(/&#x([0-9a-f]+);/gi, (_, code) => String.fromCodePoint(parseInt(code, 16)))
  .replace(/&#(\d+);/g, (_, code) => String.fromCodePoint(code))
  .replace(/&nbsp;/g, ' ').replace(/&lt;/g, '<').replace(/&gt;/g, '>').replace(/&quot;/g, '"').replace(/&amp;/g, '&')
const attributes = (html, tag, name) =>
  [...html.matchAll(new RegExp(`<${tag}\\b[^>]*?\\s${name}="([^"]*)"`, 'g'))].map((match) => decode(match[1]))
// White space is ignored, because the two renderers put different line breaks into their HTML
const text = (html) => decode(html.replace(/<!--[\s\S]*?-->/g, '').replace(/<[^>]+>/g, '')).replace(/[\s\u200b\ufe0f]+/g, '')
const headings = (html) => [...html.matchAll(/<h([1-6])\b[^>]*?\sid="([^"]*)"/g)].map((match) => `h${match[1]}#${decode(match[2])}`)

// Callouts, link lists and aligned images
const styles = (html) => [...html.matchAll(/<(\w+)\b[^>]*?\sclass="([^"]*)"/g)].flatMap(([, tag, names]) =>
  names.split(' ').filter((name) => /^(is-(info|success|warning|danger)|links-list|align-.*)$/.test(name)).map((name) => `${tag}.${name}`))

function readBuilt(page) {
  const html = fs.readFileSync(path.join(DIST, `${page}.html`), 'utf8')
  const title = html.match(/<header id="page-title"[^>]*>([\s\S]*?)<\/header>/)[1]
  const content = html.match(/<main class="main"[^>]*>([\s\S]*?)<\/main>/)[1]
    .replace(/<a class="header-anchor"[\s\S]*?<\/a>/g, '')
    .replace(/<button title="Copy Code"[^>]*><\/button><span class="lang">[^<]*<\/span>/g, '')
  return { title, content }
}

async function readWiki(page) {
  const response = await fetch(WIKI + page)
  if (!response.ok) throw new Error(`${response.status} for ${page}`)
  const main = (await response.text()).match(/<main[^>]*>([\s\S]*)<\/main>/)[1]
  let [, title, content] = main.match(/^\s*<header>([\s\S]*?)<\/header>([\s\S]*)$/)
  for (const [from, to] of WIKI_BUGS[page] ?? []) content = content.replace(from, to)
  return { title, content: content.replace(/<img class="emoji"[^>]*?alt="([^"]*)"[^>]*>/g, '$1') }
}

function firstDifference(a, b) {
  let i = 0
  while (i < a.length && a[i] === b[i]) i++
  return `\n    wiki:  ${a.slice(Math.max(0, i - 40), i + 80)}\n    built: ${b.slice(Math.max(0, i - 40), i + 80)}`
}

const pages = fs.readdirSync(path.join(USER, 'de'), { recursive: true })
  .filter((file) => file.endsWith('.md'))
  .map((file) => `/de/${file.slice(0, -3)}`)
  .sort()
const built = Object.fromEntries(pages.map((page) => [page, readBuilt(page)]))
const totals = { characters: 0, headings: 0, images: 0, links: 0 }
const problems = []
const notes = []

async function compare(page) {
  const ours = built[page]
  const wiki = await readWiki(page === '/de/index' ? '/de/home' : page)
  const check = (what, a, b) => a !== b && problems.push(`${page}: ${what} differs${firstDifference(a, b)}`)
  const images = (html, prefix) => attributes(html, 'img', 'src').map((src) => decodeURI(src).replace(prefix, '/'))

  check('title', text(wiki.title), text(ours.title))
  check('text', text(wiki.content), text(ours.content))
  check('headings', headings(wiki.content).join(' '), headings(ours.content).join(' '))
  check('images', images(wiki.content, '/_files/').join(' '), images(ours.content, base).join(' '))
  check('styles', styles(wiki.content).join(' '), styles(ours.content).join(' '))
  const links = (html, prefix) => attributes(html, 'a', 'href')
    .map((href) => decodeURIComponent(href).replace(new RegExp(`^${prefix}`), '/').replace(/(?<=\/de\/.*)\/(?=#|$)/, ''))
  const wikiLinks = links(wiki.content, '/')
  const ourLinks = links(ours.content, base)
  if (wikiLinks.length !== ourLinks.length) problems.push(`${page}: ${wikiLinks.length} links in the wiki, ${ourLinks.length} here`)
  else wikiLinks.forEach((link, i) => link !== ourLinks[i] && notes.push(`${page}: link ${link} is now ${ourLinks[i]}`))
  totals.characters += text(ours.content).length
  totals.headings += headings(ours.content).length
  totals.images += images(ours.content, base).length
  for (const src of images(ours.content, base)) {
    if (!fs.existsSync(path.join(DIST, src))) problems.push(`${page}: image ${src} is missing`)
  }
}

const queue = [...pages]
await Promise.all(Array.from({ length: 6 }, async () => {
  for (let page = queue.pop(); page; page = queue.pop()) await compare(page)
}))

for (const page of pages) {
  for (const href of attributes(built[page].content, 'a', 'href')) {
    const url = new URL(href, `http://docs${base}${page.slice(1)}`)
    if (url.host !== 'docs' || !url.hash) continue
    totals.links++
    const target = decodeURI(url.pathname).replace(base, '/').replace(/\/$/, '/index')
    const anchor = decodeURIComponent(url.hash.slice(1))
    if (!built[target] || !headings(built[target].content).some((heading) => heading.replace(/^h\d#/, '') === anchor)) {
      // The headings are compared above, so the link is broken in the wiki as well
      notes.push(`${page}: link to missing anchor ${target}#${anchor}`)
    }
  }
}

console.log(['Notes:', ...notes.sort(), '', 'Problems:', ...problems.sort()].join('\n'))
console.log(`\nCompared ${pages.length} pages:`, totals, `${problems.length} problems`)
process.exitCode = problems.length ? 1 : 0
