// Builds the whole docs site: every version in its own folder, plus an overview page.
//
//   node doc/user/scripts/build-versions.mjs <site URL> <output folder> [<required ref>]
//   node doc/user/scripts/build-versions.mjs http://localhost:8080/foodsoft /tmp/site
//
// The versions are read from git: origin/master, all v* tags and all origin/docs-preview/* branches that contain the
// VitePress docs. Uncommitted changes are therefore not included. If a preview fails to build, it is skipped, unless
// it is the required ref (e.g. refs/heads/docs-preview/1170). For all other versions, a failure aborts the build.
import { execFileSync } from 'node:child_process'
import fs from 'node:fs'
import os from 'node:os'
import path from 'node:path'

const DOCS = 'doc/user'
const PREVIEWS = 'refs/remotes/origin/docs-preview/'
const VERSION_TAG = /^v(\d+)\.(\d+)(?:\.(\d+))?(?:-([\w.-]+))?$/

const [siteUrl, outputArgument, requiredRef = ''] = process.argv.slice(2)
if (!siteUrl || !outputArgument) {
  console.error('Usage: node build-versions.mjs <site URL> <output folder> [<required ref>]')
  process.exit(1)
}
const site = new URL(siteUrl.replace(/\/*$/, '/'))
const output = path.resolve(outputArgument)
if (fs.existsSync(output) && fs.readdirSync(output).length) throw new Error(`${output} is not empty`)

const root = execFileSync('git', ['rev-parse', '--show-toplevel'], { encoding: 'utf8' }).trim()
const git = (...args) => execFileSync('git', args, { cwd: root, encoding: 'utf8' }).trim()

function listRefs(...patterns) {
  return git('for-each-ref', '--format=%(refname)', ...patterns).split('\n').filter(Boolean)
    .filter((ref) => git('ls-tree', '--name-only', ref, `${DOCS}/package.json`))
}

// Newest first, and a release before its release candidates
function compareTags(a, b) {
  const parse = (tag) => tag.match(VERSION_TAG).slice(1, 4).map((number) => Number(number ?? 0))
  const [left, right] = [parse(a.name), parse(b.name)]
  const index = left.findIndex((number, i) => number !== right[i])
  if (index >= 0) return right[index] - left[index]
  if (a.prerelease !== b.prerelease) return a.prerelease ? 1 : -1
  return b.name.localeCompare(a.name, 'en', { numeric: true })
}

function listVersions() {
  const master = listRefs('refs/remotes/origin/master').map((ref) => ({ ref, name: 'master' }))
  const releases = listRefs('refs/tags/v*')
    .map((ref) => ({ ref, name: ref.replace('refs/tags/', '') }))
    .filter(({ name }) => VERSION_TAG.test(name) || console.warn(`Ignoring tag ${name}, which is not a version number`))
    .map((version) => ({ ...version, prerelease: Boolean(version.name.match(VERSION_TAG)[4]) }))
    .sort(compareTags)
  const previews = listRefs(PREVIEWS).map((ref) => ({
    ref,
    name: `preview-${ref.replace(PREVIEWS, '').replace(/[^\w.-]/g, '-')}`,
    optional: ref.replace('refs/remotes/origin/', 'refs/heads/') !== requiredRef
  }))
  return { master, releases, previews }
}

// The languages that a version publishes. A fork can switch some of them off in fork.json.
function listLanguages(ref) {
  const folder = `${DOCS}/.vitepress`
  const languages = git('ls-tree', '--name-only', ref, `${folder}/sidebar/`).split('\n')
    .filter((file) => file.endsWith('.json'))
    .map((file) => path.basename(file, '.json'))
  if (!git('ls-tree', '--name-only', ref, `${folder}/fork.json`)) return languages
  const active = JSON.parse(git('show', `${ref}:${folder}/fork.json`)).languages
  return active ? languages.filter((language) => active.includes(language)) : languages
}

// For the version menu. Only previews list the other previews, so that readers of a release do not end up in a draft.
function menuEntries(current) {
  const { master, releases, previews } = versions
  const toEntries = (list, preview) => list.map(({ ref, name }) => ({ name, preview, languages: listLanguages(ref) }))
  return [...toEntries([...master, ...releases], false), ...(previews.includes(current) ? toEntries(previews, true) : [])]
}

function build(version) {
  const { ref, name } = version
  const target = path.join(output, name)
  if (fs.existsSync(target)) throw new Error(`There is already a version called ${name}`)

  const temp = fs.mkdtempSync(path.join(os.tmpdir(), 'foodsoft-docs-'))
  try {
    const archive = path.join(temp, 'docs.tar')
    git('archive', '--output', archive, ref, DOCS)
    execFileSync('tar', ['-xf', archive, '-C', temp])

    const run = (command, ...args) => execFileSync(command, args, {
      cwd: path.join(temp, DOCS),
      stdio: 'inherit',
      // Without the protocol, because GitHub may report http:// for a site that is also available through https://
      env: {
        ...process.env,
        DOCS_VERSION: name,
        DOCS_VERSIONS: JSON.stringify(menuEntries(version)),
        DOCS_OVERVIEW_URL: `//${site.host}${site.pathname}`
      }
    })
    run('npm', 'ci', '--prefer-offline', '--no-audit', '--no-fund')
    run('npm', 'run', 'build', '--', '--base', `${site.pathname}${name}/`)
    fs.cpSync(path.join(temp, DOCS, '.vitepress/dist'), target, { recursive: true })
  } finally {
    fs.rmSync(temp, { recursive: true, force: true })
  }
}

function buildAll(list) {
  return list.filter((version) => {
    console.log(`\n=== ${version.name} (${version.ref}) ===`)
    try {
      build(version)
      return true
    } catch (error) {
      if (!version.optional) throw error
      const annotation = process.env.GITHUB_ACTIONS ? '::warning::' : 'WARNING: '
      console.log(`${annotation}Skipping ${version.name}, because it failed to build: ${error.message}`)
      return false
    }
  })
}

const page = (title, body) => `<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>${title}</title>
<style>
:root { color-scheme: light dark; }
body { max-width: 40rem; margin: 0 auto; padding: 2rem 1.5rem; font-family: system-ui, sans-serif; line-height: 1.6; }
h2 { margin-top: 2rem; font-size: 1.25rem; }
li { margin: 0.25rem 0; }
small { opacity: 0.75; }
</style>
</head>
<body>
<h1>${title}</h1>
${body}
</body>
</html>
`

function section(title, versions, describe) {
  if (!versions.length) return ''
  const items = versions.map((version) => {
    const details = [describe(version), git('log', '-1', '--format=%cs', version.ref)].filter(Boolean).join(', ')
    return `<li><a href="${site.pathname}${version.name}/">${version.name}</a> <small>(${details})</small></li>`
  })
  return `<h2>${title}</h2>\n<ul>\n${items.join('\n')}\n</ul>`
}

const versions = listVersions()
const { master, releases, previews } = versions
if (![...master, ...releases, ...previews].length) throw new Error('No version contains the docs')

fs.mkdirSync(output, { recursive: true })
buildAll([...master, ...releases])
const builtPreviews = buildAll(previews)

const latest = releases.find((release) => !release.prerelease)
fs.writeFileSync(path.join(output, 'index.html'), page('Foodsoft documentation', [
  '<p>Choose the version of Foodsoft that you use.</p>',
  section('Development version', master, () => 'not released yet'),
  section('Releases', releases, (release) => {
    if (release === latest) return 'latest release'
    return release.prerelease ? 'release candidate' : ''
  }),
  section('Previews', builtPreviews, () => 'proposed changes')
].filter(Boolean).join('\n')))
fs.writeFileSync(path.join(output, '404.html'), page('Page not found',
  `<p>This page does not exist, or not in this version. See the <a href="${site.pathname}">overview of all versions</a>.</p>`))

console.log(`\nBuilt ${master.length + releases.length + builtPreviews.length} versions in ${output}`)
