<script setup lang="ts">
import { computed } from 'vue'
import { useData, withBase } from 'vitepress'
import DefaultTheme from 'vitepress/theme'

const { frontmatter, lang, page, theme } = useData()

// The address of the same page in English
const originalUrl = computed(() => withBase('/' + page.value.relativePath.replace(/^[^/]+/, 'en').replace(/(index)?\.md$/, '')))
const guideUrl = computed(() => withBase(`/${lang.value}/documentation/development/howtowrite`))
</script>

<template>
  <DefaultTheme.Layout>
    <template #doc-before>
      <!-- The id is not on the heading itself, because it would then show up in the outline -->
      <header v-if="frontmatter.title" id="page-title" class="page-title">
        <h1>{{ frontmatter.title }}</h1>
        <p v-if="frontmatter.description">{{ frontmatter.description }}</p>
      </header>
      <p v-if="frontmatter.forkHint" class="page-notice">
        <a :href="withBase(frontmatter.forkHint.link)">{{ frontmatter.forkHint.text }}</a>
      </p>
      <p v-if="theme.translationNotice" class="page-notice">
        {{ theme.translationNotice.text }}
        <a :href="originalUrl">{{ theme.translationNotice.original }}</a> ·
        <a :href="guideUrl">{{ theme.translationNotice.contribute }}</a>
      </p>
    </template>
    <template #doc-after>
      <!-- VitePress only shows its own footer on pages without a sidebar -->
      <footer v-if="theme.footer?.message" class="page-footer" v-html="theme.footer.message" />
    </template>
  </DefaultTheme.Layout>
</template>
