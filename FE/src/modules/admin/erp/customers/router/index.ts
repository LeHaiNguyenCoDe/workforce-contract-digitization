/**
 * Customers Module Routes
 */
import type { RouteRecordRaw } from 'vue-router'
import type { MenuItem } from '@/router/autoRoutes'

export const routes: RouteRecordRaw[] = [
  // Legacy Customer route (deprecated)
  {
    path: 'customers',
    name: 'admin-customers',
    component: () => import('../views/management/List.vue'),
    meta: { title: 'Khách hàng' }
  },
  
  // Account routes
  {
    path: 'accounts',
    name: 'admin-accounts',
    component: () => import('../views/AccountListView.vue'),
    meta: { title: 'Accounts' }
  },
  {
    path: 'accounts/create',
    name: 'admin-accounts-create',
    component: () => import('../views/AccountFormView.vue'),
    meta: { title: 'Create Account' }
  },
  {
    path: 'accounts/:id',
    name: 'admin-accounts-detail',
    component: () => import('../views/AccountDetailView.vue'),
    meta: { title: 'Account Details' }
  },
  {
    path: 'accounts/:id/edit',
    name: 'admin-accounts-edit',
    component: () => import('../views/AccountFormView.vue'),
    meta: { title: 'Edit Account' }
  },
  
  // Contact routes
  {
    path: 'contacts',
    name: 'admin-contacts',
    component: () => import('../views/ContactListView.vue'),
    meta: { title: 'Contacts' }
  },
  {
    path: 'contacts/create',
    name: 'admin-contacts-create',
    component: () => import('../views/ContactFormView.vue'),
    meta: { title: 'Create Contact' }
  },
  {
    path: 'contacts/:id',
    name: 'admin-contacts-detail',
    component: () => import('../views/ContactDetailView.vue'),
    meta: { title: 'Contact Details' }
  },
  {
    path: 'contacts/:id/edit',
    name: 'admin-contacts-edit',
    component: () => import('../views/ContactFormView.vue'),
    meta: { title: 'Edit Contact' }
  },
  {
    path: 'customers/segmentation',
    name: 'admin-customers-segmentation',
    component: () => import('../views/SegmentationView.vue'),
    meta: { title: 'Customer Segmentation' }
  },
  {
    path: 'customers/support',
    name: 'admin-customers-support',
    component: () => import('../views/SupportView.vue'),
    meta: { title: 'Customer Support' }
  },
  {
    path: 'customers/reports',
    name: 'admin-customers-reports',
    component: () => import('../views/ReportingView.vue'),
    meta: { title: 'Customer Analytics' }
  }
]

// Export only Customer Management menu with all CRM-related items as children
export const menu: MenuItem = {
  id: 'customer-management',
  label: 'admin.crm.customer_management.title',
  icon: 'ri-user-heart-line',
  order: 17,
  group: 'crm',
  children: [
    { id: 'leads', label: 'admin.crm.leads', icon: 'ri-user-search-line', to: '/admin/leads' },
    { id: 'customers', label: 'admin.crm.customers', icon: 'ri-user-line', to: '/admin/customers' },
    { id: 'customer-info', label: 'admin.crm.customer_management.customer_info', icon: 'ri-profile-line', to: '/admin/accounts' },
    { id: 'segmentation', label: 'admin.crm.customer_management.segmentation', icon: 'ri-group-line', to: '/admin/customers/segmentation' },
    { id: 'interaction-history', label: 'admin.crm.customer_management.interaction_history', icon: 'ri-history-line', to: '/admin/contacts' },
    { id: 'support', label: 'admin.crm.customer_management.support', icon: 'ri-customer-service-2-line', to: '/admin/customers/support' },
    { id: 'reporting-analytics', label: 'admin.crm.customer_management.reporting_analytics', icon: 'ri-bar-chart-box-line', to: '/admin/customers/reports' }
  ]
}

export default routes
