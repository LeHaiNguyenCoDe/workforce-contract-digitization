import type { RouteRecordRaw } from 'vue-router'

export const routes: RouteRecordRaw[] = [
  {
    path: 'system/api-logs',
    name: 'admin-system-api-logs',
    component: () => import('../views/index.vue'),
    meta: { title: 'Nhật ký API' }
  }
]

export default routes
