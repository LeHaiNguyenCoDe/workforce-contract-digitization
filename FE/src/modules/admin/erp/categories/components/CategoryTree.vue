<script setup lang="ts">
import type { Category } from '../types'
import { computed } from 'vue'

const props = defineProps<{
  categories: Category[]
  activeId?: number | null
}>()

const emit = defineEmits<{
  (e: 'select', category: Category): void
  (e: 'toggle', category: Category): void
}>()

</script>

<template>
  <ul class="space-y-1">
    <li v-for="category in categories" :key="category.id">
      <div 
        @click.stop="emit('select', category)"
        class="flex items-center gap-2 px-3 py-2 rounded-lg cursor-pointer transition-colors group"
        :class="activeId === category.id ? 'bg-primary/10 text-primary border border-primary/20' : 'hover:bg-white/5 text-slate-300'"
      >
        <!-- Toggle Icon if has children -->
        <button 
            v-if="category.children && category.children.length"
            class="w-5 h-5 flex items-center justify-center rounded hover:bg-white/10 text-slate-500"
            @click.stop="emit('toggle', category)"
        >
            <i class="ri-arrow-down-s-line"></i>
        </button>
        <span v-else class="w-5"></span>

        <!-- Icon -->
        <i class="ri-folder-line text-lg opacity-70"></i>
        
        <!-- Name -->
        <span class="text-sm font-medium flex-1">{{ category.name.vi || category.name.en }}</span>
        
        <!-- Status Dot -->
         <span class="w-2 h-2 rounded-full" :class="category.is_active ? 'bg-success' : 'bg-slate-600'"></span>
      </div>

      <!-- Recursive Children -->
      <div v-if="category.children && category.children.length" class="pl-4 mt-1 border-l border-white/5 ml-4">
        <CategoryTree 
            :categories="category.children" 
            :activeId="activeId"
            @select="(c) => emit('select', c)"
        />
      </div>
    </li>
  </ul>
</template>
