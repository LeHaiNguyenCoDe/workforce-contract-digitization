import type { RouteRecordRaw } from 'vue-router'

export const routes: RouteRecordRaw[] = [
  {
    path: 'inventory/reports',
    name: 'admin-inventory-reports',
    component: () => import('../views/index.vue'),
    meta: { title: 'Báo cáo tồn kho' }
  }
]

export default routes
