import type { RouteRecordRaw } from 'vue-router'

export const routes: RouteRecordRaw[] = [
  {
    path: 'inventory/batches',
    name: 'admin-inventory-batches',
    component: () => import('../views/BatchesView.vue'),
    meta: { title: 'Quản lý lô hàng' }
  }
]

export default routes
