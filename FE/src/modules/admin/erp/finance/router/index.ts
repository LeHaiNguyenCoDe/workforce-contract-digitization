import type { RouteRecordRaw } from 'vue-router'
import type { MenuItem } from '@/router/autoRoutes'

export const routes: RouteRecordRaw[] = [
  {
    path: 'finance',
    name: 'admin-finance-dashboard',
    component: () => import('../views/Dashboard.vue'),
    meta: { title: 'Tổng quan Tài chính' }
  },
  {
    path: 'finance/receivables',
    name: 'admin-finance-receivables',
    component: () => import('../views/ReceivablesList.vue'),
    meta: { title: 'Công nợ phải thu' }
  },
  {
    path: 'finance/payables',
    name: 'admin-finance-payables',
    component: () => import('../views/PayablesList.vue'),
    meta: { title: 'Công nợ phải trả' }
  },
  {
    path: 'finance/cod-reconciliation',
    name: 'admin-finance-cod-reconciliation',
    component: () => import('../views/CODReconciliationView.vue'),
    meta: { title: 'Đối soát COD' }
  },
  {
    path: 'finance/pnl-report',
    name: 'admin-finance-pnl-report',
    component: () => import('../views/PnLReportView.vue'),
    meta: { title: 'Báo cáo Lãi Lỗ' }
  }
]

// Menu configuration for this module - with submenu
export const menu: MenuItem = {
  id: 'finance',
  label: 'admin.finance.title',
  icon: 'ri-money-dollar-circle-line',
  order: 60,
  group: 'finance',
  children: [
    { id: 'finance-dashboard', label: 'admin.finance.dashboard', icon: 'ri-dashboard-line', to: '/admin/finance' },
    { id: 'receivables', label: 'admin.finance.receivables', icon: 'ri-hand-coin-line', to: '/admin/finance/receivables' },
    { id: 'payables', label: 'admin.finance.payables', icon: 'ri-exchange-dollar-line', to: '/admin/finance/payables' },
    { id: 'reports', label: 'admin.finance.reports', icon: 'ri-file-chart-line' },
    { id: 'pnl-report', label: 'admin.finance.pnl_report', icon: 'ri-line-chart-line', to: '/admin/finance/pnl' },
  ]
}

export default routes
