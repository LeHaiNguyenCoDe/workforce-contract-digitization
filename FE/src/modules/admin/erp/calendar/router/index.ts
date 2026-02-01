import type { RouteRecordRaw } from 'vue-router'

export const routes: RouteRecordRaw[] = [
  {
    path: 'calendar',
    name: 'admin-calendar',
    component: () => import('../views/index.vue'),
    meta: { title: 'Lịch biểu' }
  }
]

import type { MenuItem } from '@/router/autoRoutes'

export const menu: MenuItem = {
  id: 'calendar',
  label: 'admin.calendar.title',
  icon: 'ri-calendar-event-line',
  to: '/admin/calendar',
  order: 20,
  group: 'workplace'
}

export default routes
