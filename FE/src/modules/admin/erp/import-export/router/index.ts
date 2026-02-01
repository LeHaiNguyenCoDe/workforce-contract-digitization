import type { RouteRecordRaw } from 'vue-router'

export const routes: RouteRecordRaw[] = [
  {
    path: 'inventory/import-export',
    name: 'admin-inventory-import-export',
    component: () => import('../views/index.vue'),
    meta: { title: 'Nhập/Xuất dữ liệu' }
  }
]

export default routes
