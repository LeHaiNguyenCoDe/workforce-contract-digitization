<script setup lang="ts">
interface Props {
  icon?: 'inbox' | 'search' | 'error' | 'folder'
  title?: string
  description?: string
}

import DIcon from '../common/DIcon.vue'

withDefaults(defineProps<Props>(), {
  icon: 'inbox',
  title: 'Không có dữ liệu',
  description: ''
})
</script>

<template>
  <div class="flex flex-col items-center justify-center py-16 text-center">
    <DIcon :name="icon" size="64" stroke-width="1" class="text-slate-600 mb-4" />
    <h3 class="text-lg font-semibold text-white mb-2">{{ title }}</h3>
    <p v-if="description" class="text-slate-400 max-w-md">{{ description }}</p>
    <div v-if="$slots.action" class="mt-4">
      <slot name="action" />
    </div>
  </div>
</template>
