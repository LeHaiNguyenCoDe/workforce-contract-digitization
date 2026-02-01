import type { RouteRecordRaw } from 'vue-router'

export const routes: RouteRecordRaw[] = [
  {
    path: 'inventory/alerts',
    name: 'admin-inventory-alerts',
    component: () => import('../views/index.vue'),
    meta: { title: 'Cảnh báo tồn kho' }
  }
]

export default routes
