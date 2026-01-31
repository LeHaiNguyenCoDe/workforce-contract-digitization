<script setup lang="ts">
import { onMounted } from 'vue'
import { RouterView } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import { BApp } from 'bootstrap-vue-next'

const authStore = useAuthStore()

onMounted(async () => {
  await authStore.fetchUser()
})
</script>

<template>
  <BApp>
    <!-- Global SVG Filter for Logo Transparency -->
    <svg style="visibility: hidden; position: absolute;" width="0" height="0" xmlns="http://www.w3.org/2000/svg">
      <filter id="remove-white-bg">
        <feColorMatrix type="matrix" values="1 0 0 0 0
                                             0 1 0 0 0
                                             0 0 1 0 0
                                             -1 -1 -1 3 0" />
      </filter>
    </svg>
    <RouterView />
  </BApp>
</template>

<style>
/* Global styles are in assets/styles/main.scss */
</style>
