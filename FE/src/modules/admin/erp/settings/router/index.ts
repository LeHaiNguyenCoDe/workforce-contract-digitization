import type { RouteRecordRaw } from 'vue-router'
import type { MenuItem } from '@/router/autoRoutes'

export const routes: RouteRecordRaw[] = [
  {
    path: 'settings/general',
    name: 'admin-settings-general',
    component: () => import('../views/index.vue'),
    meta: { title: 'Cấu hình chung' }
  },
  {
    path: 'system/modules',
    name: 'admin-system-modules',
    component: () => import('../views/ModuleStoreView.vue'),
    meta: { title: 'Quản lý Module' }
  }
]

// Settings menu structure split into Business and System
export const menu: MenuItem[] = [
  {
    id: 'business-settings',
    label: 'admin.business_settings.title',
    icon: 'ri-building-4-line',
    order: 90,
    group: 'advance',
    children: [
      { id: 'bs-general', label: 'admin.business_settings.general', icon: 'ri-profile-line', to: '/admin/settings/general' },
      { id: 'bs-shipping', label: 'admin.business_settings.shipping', icon: 'ri-truck-line', to: '/admin/settings/shipping' },
      { id: 'bs-email', label: 'admin.business_settings.email', icon: 'ri-mail-settings-line', to: '/admin/settings/email' },
      { id: 'bs-workflows', label: 'admin.business_settings.workflows', icon: 'ri-flow-chart', to: '/admin/settings/workflows' }
    ]
  },
  {
    id: 'system-admin',
    label: 'admin.system_admin.title',
    icon: 'ri-admin-line',
    order: 100,
    group: 'advance',
    children: [
      { id: 'sys-users', label: 'admin.system_admin.users', icon: 'ri-user-settings-line', to: '/admin/settings/users' },
      { id: 'sys-modules', label: 'admin.system_admin.modules', icon: 'ri-apps-2-line', to: '/admin/system/modules' },
      { 
        id: 'sys-security', 
        label: 'admin.system_admin.security.title', 
        icon: 'ri-shield-keyhole-line',
        children: [
          { id: 'sec-2fa', label: 'admin.system_admin.security.2fa', icon: 'ri-smartphone-line', to: '/admin/settings/security/2fa' },
          { id: 'sec-ip', label: 'admin.system_admin.security.ip_whitelist', icon: 'ri-global-line', to: '/admin/settings/security/ip' },
          { id: 'sec-audit', label: 'admin.system_admin.security.audit_logs', icon: 'ri-history-line', to: '/admin/settings/audit-logs' }
        ]
      },
      { id: 'sys-monitor', label: 'admin.system_admin.monitor', icon: 'ri-pulse-line', to: '/admin/settings/monitor' }
    ]
  }
]

export default routes
