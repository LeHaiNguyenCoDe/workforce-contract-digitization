import type { RouteRecordRaw } from 'vue-router'

export const routes: RouteRecordRaw[] = [
  {
    path: 'sales/warranties',
    name: 'admin-sales-warranties',
    component: () => import('../views/WarrantiesView.vue'),
    meta: { title: 'Quản lý bảo hành' }
  }
]

export default routes
