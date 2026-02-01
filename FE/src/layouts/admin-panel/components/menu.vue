<script setup lang="ts">
import { computed, onMounted, ref, watch, provide } from 'vue'
import { useRoute } from 'vue-router'
import { useLayoutStore } from '@/stores/layout'
import { useI18n } from 'vue-i18n'
import { getAdminMenus, type MenuItem } from '@/router/autoRoutes'
import MenuItemComponent from './menu-item.vue'

const { t } = useI18n()
const route = useRoute()
const layoutStore = useLayoutStore()

const layoutType = computed(() => layoutStore.layoutType || 'vertical')
const menuItems = computed(() => getAdminMenus()) 

// Currently expanded menu IDs
const expandedMenuIds = ref<string[]>([])
// Currently active menu path IDs
const currentlyActivePath = ref<string[]>([])

// Helper to get parents of a menu item
const getMenuPath = (menuId: string, items: MenuItem[] = menuItems.value, path: string[] = []): string[] | null => {
  for (const item of items) {
    if (item.id === menuId) return [...path, item.id]
    if (item.children) {
      const found = getMenuPath(menuId, item.children, [...path, item.id])
      if (found) return found
    }
  }
  return null
}

// Toggle menu expansion state (Strict Accordion)
const toggleMenu = (menuId: string, event?: Event) => {
  if (event) event.preventDefault()

  const path = getMenuPath(menuId)
  if (!path) return

  const isCurrentlyExpanded = expandedMenuIds.value.includes(menuId)

  if (isCurrentlyExpanded) {
    // Collapse: Keep only parents of the clicked item
    const index = path.indexOf(menuId)
    if (index > -1) {
        expandedMenuIds.value = path.slice(0, index)
    }
  } else {
    // Expand: Strict Accordion (Replace entire Expanded list with new path)
    expandedMenuIds.value = [...path]
  }
}

// Provide context to all menu items
provide('menuContext', {
  isExpanded: (itemId: string) => expandedMenuIds.value.includes(itemId),
  toggleMenu,
  activePath: currentlyActivePath
})

// Dashboard item computed
const dashboardItem = computed(() => menuItems.value.find(item => item.id === 'dashboard'))

const groupedMenus = computed(() => {
    const menus = menuItems.value
    const groups = {
        workplace: [] as MenuItem[],
        hrm: [] as MenuItem[],
        crm: [] as MenuItem[],
        finance: [] as MenuItem[],
        advance: [] as MenuItem[],
        other: [] as MenuItem[]
    }

    menus.forEach(item => {
        if (item.id === 'dashboard') return // Skip dashboard as it is hardcoded at top

        if (item.group === 'workplace') groups.workplace.push(item)
        else if (item.group === 'hrm') groups.hrm.push(item)
        else if (item.group === 'crm') groups.crm.push(item)
        else if (item.group === 'finance') groups.finance.push(item)
        else if (item.group === 'advance' || item.group === 'system') groups.advance.push(item)
        else groups.other.push(item)
    })
    
    return groups
})

// Check if menu item or any of its children matches current route
const isActive = (item: MenuItem): boolean => {
  if (!item.to) {
    return item.children ? item.children.some(child => isActive(child)) : false
  }

  const currentPath = route.path
  
  // Strict matching for root admin dashboard
  if (item.to === '/admin') {
    return currentPath === '/admin' || currentPath === '/admin/'
  }

  // Exact match or sub-path match
  return currentPath === item.to || currentPath.startsWith(item.to + '/')
}

// Find the best matching path for the current route
const findBestActivePath = (items: MenuItem[]): string[] | null => {
  let bestPath: string[] | null = null
  let maxMatchLength = -1

  const search = (currentItems: MenuItem[], currentPath: string[]): void => {
    for (const item of currentItems) {
      if (item.to) {
        if (route.path === item.to || route.path.startsWith(item.to + '/')) {
          if (item.to.length > maxMatchLength) {
            maxMatchLength = item.to.length
            bestPath = [...currentPath, item.id]
          }
        }
      }
      
      if (item.children) {
        search(item.children, [...currentPath, item.id])
      }
    }
  }

  search(items, [])
  return bestPath
}

// Ensure active menu is expanded on mount
onMounted(() => {
  const activePath = findBestActivePath(menuItems.value)
  if (activePath) {
    expandedMenuIds.value = [...activePath]
    currentlyActivePath.value = activePath
  }

  const overlay = document.getElementById('overlay')
  if (overlay) {
    overlay.addEventListener('click', () => {
      document.body.classList.remove('vertical-sidebar-enable')
    })
  }
})

// Auto-expand menu when route changes and close sidebar on mobile
watch(() => route.path, () => {
  const activePath = findBestActivePath(menuItems.value)
  // Strict sync: Only expand the path leading to the active route
  expandedMenuIds.value = activePath ? [...activePath] : []
  currentlyActivePath.value = activePath || []
  document.body.classList.remove('sidebar-enable', 'vertical-sidebar-enable')
})

// Collapse all menus (used when clicking dashboard or other root links)
const collapseAll = () => {
  expandedMenuIds.value = []
}

</script>

<template>
  <div class="menu-content-wrapper">
    <div id="two-column-menu"></div>
    <ul class="navbar-nav" id="navbar-nav">
        
        <!-- Dashboard Item (Dynamic) -->
        <MenuItemComponent v-if="dashboardItem" :item="dashboardItem" />

        <!-- Fallback if dashboardItem missing (should not happen) -->
        <li v-else class="nav-item">
            <router-link 
                to="/admin" 
                class="nav-link menu-link" 
                :class="{ active: route.path === '/admin' }"
                @click="collapseAll"
            >
                <i class="ri-dashboard-2-line"></i> <span>{{ t('menu.t-dashboards') }}</span>
            </router-link>
        </li>

      <!-- Group: WORKPLACE -->
      <li class="menu-title"><span>{{ t('menu.t-workplace') }}</span></li>
      <MenuItemComponent v-for="item in groupedMenus.workplace" :key="item.id" :item="item" />

      <!-- Group: HRM -->
      <li class="menu-title"><span>{{ t('menu.t-hrm') }}</span></li>
      <MenuItemComponent v-for="item in groupedMenus.hrm" :key="item.id" :item="item" />

      <!-- Group: CRM -->
      <li class="menu-title"><span>{{ t('menu.t-crm') }}</span></li>
      <MenuItemComponent v-for="item in groupedMenus.crm" :key="item.id" :item="item" />

      <!-- Group: FINANCE -->
      <li class="menu-title"><span>{{ t('menu.t-finance') }}</span></li>
      <MenuItemComponent v-for="item in groupedMenus.finance" :key="item.id" :item="item" />

      <!-- Group: ADVANCE -->
      <li class="menu-title"><span>{{ t('menu.t-advance') }}</span></li>
      <MenuItemComponent v-for="item in groupedMenus.advance" :key="item.id" :item="item" />

      <!-- Others -->
       <template v-if="groupedMenus.other.length">
          <li class="menu-title"><span>{{ t('menu.t-others') }}</span></li>
          <MenuItemComponent v-for="item in groupedMenus.other" :key="item.id" :item="item" />
      </template>

    </ul>
  </div>
</template>

<style scoped>
.menu-content-wrapper {
    /* Large padding bottom ensures the very last items can be scrolled into full view */
    padding-bottom: 80px;
}
</style>
