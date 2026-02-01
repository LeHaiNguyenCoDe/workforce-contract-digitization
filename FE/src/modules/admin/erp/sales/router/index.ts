import type { RouteRecordRaw } from 'vue-router'
import type { MenuItem } from '@/router/autoRoutes'

export const routes: RouteRecordRaw[] = [
  {
    path: 'sales',
    name: 'admin-sales-dashboard',
    component: () => import('../views/SalesDashboardView.vue'),
    meta: { title: 'Sales Overview' }
  },
  {
    path: 'sales/quotations',
    name: 'admin-sales-quotations',
    component: () => import('../views/QuotationsView.vue'),
    meta: { title: 'Quotations' }
  },
  {
    path: 'sales/orders',
    name: 'admin-sales-orders',
    component: () => import('../views/OrdersView.vue'),
    meta: { title: 'Sales Orders' }
  },
  {
    path: 'sales/invoices',
    name: 'admin-sales-invoices',
    component: () => import('../views/InvoicesView.vue'),
    meta: { title: 'Invoices' }
  },
  {
    path: 'sales/warranties',
    name: 'admin-sales-warranties',
    component: () => import('../views/WarrantiesView.vue'),
    meta: { title: 'Warranties' }
  },
  {
    path: 'sales/returns',
    name: 'admin-sales-returns',
    component: () => import('../views/ReturnsView.vue'),
    meta: { title: 'Returns (RMA)' }
  },
  {
    path: 'sales/reports',
    name: 'admin-sales-reports',
    component: () => import('../views/SalesReportView.vue'),
    meta: { title: 'Sales Reports' }
  }
]

export const menu: MenuItem = {
  id: 'sales',
  label: 'admin.sales.title',
  icon: 'ri-shopping-cart-2-line',
  order: 10,
  group: 'crm',
  children: [
    { id: 'sales-dashboard', label: 'admin.sales.dashboard', icon: 'ri-dashboard-3-line', to: '/admin/sales' },
    { id: 'quotations', label: 'admin.sales.quotations', icon: 'ri-file-list-3-line', to: '/admin/sales/quotations' },
    { id: 'orders', label: 'admin.sales.orders', icon: 'ri-shopping-cart-2-line', to: '/admin/sales/orders' },
    { id: 'invoices', label: 'admin.sales.invoices', icon: 'ri-bill-line', to: '/admin/sales/invoices' },
    { id: 'warranties', label: 'admin.sales.warranties', icon: 'ri-shield-check-line', to: '/admin/sales/warranties' },
    { id: 'returns', label: 'admin.sales.returns', icon: 'ri-arrow-go-back-line', to: '/admin/sales/returns' },
    { id: 'sales-reports', label: 'admin.sales.reports', icon: 'ri-bar-chart-groupped-line', to: '/admin/sales/reports' },
  ]
}

export default routes
