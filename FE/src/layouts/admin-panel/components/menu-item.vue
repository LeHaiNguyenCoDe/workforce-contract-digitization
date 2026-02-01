<script setup lang="ts">
import { inject, type Ref } from 'vue'
import { useI18n } from 'vue-i18n'
import type { MenuItem } from '../../../router/autoRoutes'
import { useRouter } from 'vue-router'

defineOptions({
  name: 'MenuItem'
})

const props = defineProps<{
  item: MenuItem
}>()

const { t } = useI18n()
const router = useRouter()

const showUnderDevelopment = () => {
  router.push('/admin/under-development')
}

// Inject context from Menu.vue
const menuContext = inject<{
  isExpanded: (id: string) => boolean
  toggleMenu: (id: string, event?: Event) => void
  activePath: Ref<string[]>
}>('menuContext')

if (!menuContext) {
  throw new Error('MenuItem must be used within Menu component')
}

const { isExpanded, toggleMenu, activePath } = menuContext
</script>

<template>
  <li class="nav-item">
    <!-- Parent with children -->
    <template v-if="item.children && item.children.length > 0">
      <a
        class="nav-link menu-link"
        :class="{ active: activePath.includes(item.id) }"
        role="button"
        :aria-expanded="isExpanded(item.id)"
        href="#"
        @click="toggleMenu(item.id, $event)"
      >
        <i v-if="item.icon" :class="item.icon"></i>
        <span>{{ t('menu.' + item.label) }}</span>
        <span v-if="item.badge" class="badge ms-auto" :class="`bg-${item.badge.variant}`">
          {{ t('menu.' + item.badge.text) }}
        </span>
        <i v-else class="ri-arrow-right-s-line ms-auto fs-16 transition-all" :class="{ 'rotate-90': isExpanded(item.id) }"></i>
      </a>
      <div 
        class="collapse menu-dropdown" 
        :class="{ show: isExpanded(item.id) }" 
      >
        <ul class="nav nav-sm flex-column">
          <MenuItem 
            v-for="child in item.children" 
            :key="child.id" 
            :item="child" 
          />
        </ul>
      </div>
    </template>
    
    <!-- Direct link (no children) -->
    <template v-else>
      <router-link 
        v-if="item.to && item.to !== '#'"
        :to="item.to" 
        class="nav-link menu-link"
        :class="{ active: activePath.includes(item.id) }"
      >
        <i v-if="item.icon" :class="item.icon"></i>
        <span>{{ item.label ? t('menu.' + item.label) : item.id }}</span>
        <span v-if="item.badge" class="badge ms-auto" :class="`bg-${typeof item.badge === 'object' ? item.badge.variant : 'warning'}`">
          {{ typeof item.badge === 'string' ? item.badge : t('menu.' + item.badge.text) }}
        </span>
      </router-link>
      <a 
        v-else
        href="javascript:void(0);"
        class="nav-link menu-link"
        @click="showUnderDevelopment"
      >
        <i v-if="item.icon" :class="item.icon"></i>
        <span>{{ item.label ? t('menu.' + item.label) : item.id }}</span>
        <span v-if="item.badge" class="badge ms-auto" :class="`bg-${typeof item.badge === 'object' ? item.badge.variant : 'warning'}`">
          {{ typeof item.badge === 'string' ? item.badge : t('menu.' + item.badge.text) }}
        </span>
      </a>
    </template>
  </li>
</template>

<style scoped>
.transition-all {
  transition: all 0.2s ease-in-out;
}
.rotate-90 {
  transform: rotate(90deg);
}
</style>
