<script setup lang="ts">
import { useData } from 'vitepress'
import DefaultTheme from 'vitepress/theme'

const { frontmatter } = useData()
</script>

<template>
  <DefaultTheme.Layout>
    <template #doc-before>
      <!-- The id is not on the heading itself, because it would then show up in the outline -->
      <header v-if="frontmatter.title" id="page-title" class="page-title">
        <h1>{{ frontmatter.title }}</h1>
        <p v-if="frontmatter.description">{{ frontmatter.description }}</p>
      </header>
    </template>
  </DefaultTheme.Layout>
</template>
