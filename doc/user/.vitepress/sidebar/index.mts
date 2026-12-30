import fs from 'node:fs'
import type { DefaultTheme } from 'vitepress'
import { addForkEntries } from '../fork.mjs'

export type Entry = { text: string; icon?: string; link?: string; collapsed?: boolean; items?: Entry[] }

// VitePress has no option for sidebar icons, but renders the text as HTML.
// The icons are from https://pictogrammers.com/library/mdi/ (Apache License 2.0).
function toItem({ text, icon, items, ...rest }: Entry): DefaultTheme.SidebarItem {
  let html = text.replaceAll('&', '&amp;').replaceAll('<', '&lt;')
  if (icon) {
    const svg = fs.readFileSync(new URL(`./icons/${icon}.svg`, import.meta.url), 'utf8')
    html = svg.replace('<svg', '<svg class="sidebar-icon" aria-hidden="true"').replace(/ id="[^"]*"/, '') + html
  }
  return { text: html, ...rest, ...(items && { items: items.map(toItem) }) }
}

export function loadSidebar(language: string): DefaultTheme.SidebarItem[] {
  const entries: Entry[] = JSON.parse(fs.readFileSync(new URL(`./${language}.json`, import.meta.url), 'utf8'))
  return addForkEntries(language, entries).map(toItem)
}
