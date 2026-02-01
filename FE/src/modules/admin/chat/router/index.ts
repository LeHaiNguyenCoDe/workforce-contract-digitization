import type { RouteRecordRaw } from 'vue-router'
import type { MenuItem } from '@/router/autoRoutes'

export const routes: RouteRecordRaw[] = [
  {
    path: 'chat',
    name: 'admin-chat',
    component: () => import('../views/ChatView.vue'),
    meta: {
      title: 'Chat',
      icon: 'message'
    }
  }
]

export const menu: MenuItem = {
  id: 'chat',
  label: 'admin.chat.title',
  icon: 'ri-discuss-line',
  to: '/admin/chat',
  order: 10,
  group: 'workplace'
}

export default routes
