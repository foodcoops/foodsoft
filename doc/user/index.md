---
layout: false
title: Foodsoft
---

<script setup>
import { useData } from 'vitepress'

const { site } = useData()
</script>

<p v-for="(locale, language) in site.locales" :key="language"><a :href="`./${language}/`" :lang="language">{{ locale.title }}</a></p>
