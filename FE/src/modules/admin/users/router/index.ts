import type { RouteRecordRaw } from 'vue-router'
import type { MenuItem } from '@/router/autoRoutes'

export const routes: RouteRecordRaw[] = [
  {
    path: 'users',
    name: 'admin-users',
    component: () => import('../views/management/UserListView.vue'),
    meta: { layout: 'admin', title: 'Người dùng' }
  }
]

// Redundant menu removed - merged into advance settings menu

export default routes
