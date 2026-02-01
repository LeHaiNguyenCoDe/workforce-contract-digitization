import type { RouteRecordRaw } from 'vue-router'

export const routes: RouteRecordRaw[] = [
  {
    path: 'tasks',
    name: 'admin-tasks',
    component: () => import('../views/index.vue'),
    meta: { title: 'Quản lý công việc' }
  }
]

import type { MenuItem } from '@/router/autoRoutes'

export const menu: MenuItem = {
  id: 'tasks',
  label: 'admin.tasks.title',
  icon: 'ri-task-line',
  to: '/admin/tasks',
  order: 30, // After Calendar
  group: 'workplace'
}

export default routes
