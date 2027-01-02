import fs from 'node:fs'
import path from 'node:path'

const decode = (text) => text.replace(/&quot;/g, '"').replace(/&#39;/g, "'").replace(/&lt;/g, '<').replace(/&gt;/g, '>').replace(/&amp;/g, '&')

// VitePress only checks whether the page a link points to exists, but not the heading.
// Throws an error that lists all links to missing headings.
export function checkAnchors({ outDir, pages, rewrites, site }) {
  const contents = new Map(pages.map((page) => {
    const name = (rewrites.map[page] ?? page).replace(/\.md$/, '')
    const html = fs.readFileSync(path.join(outDir, `${name}.html`), 'utf8')
    // Only headings in the text count, but links can also be outside of it, e.g. in the hints of a fork
    return [`${site.base}${name}`.replace(/\/index$/, '/'), { content: html.split('id="VPContent"')[1] ?? '', text: html.match(/<main[^>]*>([\s\S]*)<\/main>/)?.[1] ?? '' }]
  }))

  const problems = []
  for (const [page, { content }] of contents) {
    for (const [, href] of content.matchAll(/<a\b[^>]*?\shref="([^"]*#[^"]+)"/g)) {
      const url = new URL(decode(href), `http://docs.invalid${page}`)
      const target = contents.get(decodeURI(url.pathname).replace(/\.html$/, ''))?.text
      if (url.host !== 'docs.invalid' || target === undefined) continue
      const id = decodeURIComponent(url.hash.slice(1))
      const ids = [...target.matchAll(/\sid="([^"]*)"/g)].map((match) => decode(match[1]))
      if (!ids.includes(id)) problems.push(`${page}: ${decodeURI(url.pathname)}#${id}`)
    }
  }
  if (problems.length) throw new Error(`Links to missing headings:\n${problems.join('\n')}`)
}
