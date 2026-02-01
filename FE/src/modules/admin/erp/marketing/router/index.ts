import type { RouteRecordRaw } from 'vue-router'
import type { MenuItem } from '@/router/autoRoutes'

export const routes: RouteRecordRaw[] = [
  {
    path: 'marketing/campaigns',
    name: 'admin-marketing-campaigns',
    component: () => import('../views/index.vue'),
    meta: { title: 'Marketing Campaigns' }
  },
  {
    path: 'marketing/automations',
    name: 'admin-marketing-automations',
    component: () => import('../views/AutomationsView.vue'),
    meta: { title: 'Marketing Automations' }
  },
  {
    path: 'marketing/analytics',
    name: 'admin-marketing-analytics',
    component: () => import('../views/AnalyticsView.vue'),
    meta: { title: 'Marketing Analytics' }
  }
]

export const menu: MenuItem = {
  id: 'marketing',
  label: 'admin.marketing.title',
  icon: 'ri-megaphone-line',
  order: 50,
  group: 'crm',
  children: [
    { id: 'campaigns', label: 'admin.marketing.campaigns', icon: 'ri-mail-send-line', to: '/admin/marketing/campaigns' },
    { id: 'automations', label: 'admin.marketing.automations', icon: 'ri-robot-line', to: '/admin/marketing/automations' },
    { id: 'analytics', label: 'admin.marketing.analytics', icon: 'ri-bar-chart-box-line', to: '/admin/marketing/analytics' },
  ]
}

export default routes
