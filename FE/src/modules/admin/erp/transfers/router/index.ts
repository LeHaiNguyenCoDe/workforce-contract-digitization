import type { RouteRecordRaw } from 'vue-router'

export const routes: RouteRecordRaw[] = [
  {
    path: 'inventory/transfers',
    name: 'admin-inventory-transfers',
    component: () => import('../views/TransfersView.vue'),
    meta: { title: 'Chuyển kho' }
  }
]

export default routes
