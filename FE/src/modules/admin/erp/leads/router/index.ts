/**
 * Leads Module Routes
 */
import type { RouteRecordRaw } from 'vue-router'
import type { MenuItem } from '@/router/autoRoutes'

export const routes: RouteRecordRaw[] = [
  {
    path: 'leads',
    name: 'admin-leads',
    component: () => import('../views/LeadListView.vue'),
    meta: { title: 'Leads', requiresAuth: true }
  },
  {
    path: 'leads/create',
    name: 'admin-leads-create',
    component: () => import('../views/LeadCreateView.vue'),
    meta: { title: 'Create Lead', requiresAuth: true }
  },
  {
    path: 'leads/:id/edit',
    name: 'admin-leads-edit',
    component: () => import('../views/LeadEditView.vue'),
    meta: { title: 'Edit Lead', requiresAuth: true }
  },
  {
    path: 'leads/:id',
    name: 'admin-leads-detail',
    component: () => import('../views/LeadDetailView.vue'),
    meta: { title: 'Lead Details', requiresAuth: true }
  }
]

// Menu for Leads is now exported from customers/router/index.ts
// to keep all CRM-related menus in one place

export default routes
