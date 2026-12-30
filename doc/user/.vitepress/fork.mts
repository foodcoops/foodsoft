import fs from 'node:fs'
import type { Entry } from './sidebar/index.mjs'

// Settings for forks of the Foodsoft that publish their own docs, see README.md.
// fork.json does not exist upstream. Without it, all languages are published and nothing is added.
type Fork = {
  languages?: string[]
  sidebar?: Record<string, Entry[]>
  hints?: Record<string, { text: string; link: string }>
}

const file = new URL('./fork.json', import.meta.url)
const fork: Fork = fs.existsSync(file) ? JSON.parse(fs.readFileSync(file, 'utf8')) : {}

const allLanguages = fs.readdirSync(new URL('./sidebar/', import.meta.url))
  .filter((name) => name.endsWith('.json'))
  .map((name) => name.replace('.json', ''))

export const languages = allLanguages.filter((language) => fork.languages?.includes(language) ?? true)
export const inactiveLanguages = allLanguages.filter((language) => !languages.includes(language))

export function onlyActive<T>(locales: Record<string, T>): Record<string, T> {
  return Object.fromEntries(Object.entries(locales).filter(([language]) => !inactiveLanguages.includes(language)))
}

// The additional entries follow the first one, which is the welcome page
export function addForkEntries(language: string, entries: Entry[]): Entry[] {
  return entries.toSpliced(1, 0, ...(fork.sidebar?.[language] ?? []))
}

const pageLink = (page: string) => '/' + page.replace(/(index)?\.md$/, '')

export const forkHint = (page: string) => fork.hints?.[pageLink(page)]

// VitePress only checks links in Markdown files.
// Throws an error if fork.json refers to pages that do not exist, e.g. because they were renamed upstream.
export function checkForkLinks({ pages }: { pages: string[] }) {
  const existing = new Set(pages.map(pageLink))
  const sidebarLinks = (entries: Entry[]): string[] => entries.flatMap(({ link, items }) => [...(link ? [link] : []), ...sidebarLinks(items ?? [])])
  const links = [
    ...Object.entries(fork.hints ?? {}).flatMap(([page, { link }]) => [page, link]),
    ...Object.values(fork.sidebar ?? {}).flatMap(sidebarLinks)
  ]
  const missing = links.filter((link) => link.startsWith('/') && !existing.has(link.replace(/#.*/, '')))
  if (missing.length) throw new Error(`Pages in fork.json that do not exist:\n${missing.join('\n')}`)
}
