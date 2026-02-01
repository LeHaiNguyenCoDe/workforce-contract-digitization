/**
 * Purchasing Module Routes
 * Quản lý mua hàng và nhà cung cấp
 */
import type { RouteRecordRaw } from 'vue-router'
import type { MenuItem } from '@/router/autoRoutes'

export const routes: RouteRecordRaw[] = [
  // Placeholder routes
]

// Purchasing menu structure
export const menu: MenuItem = {
  id: 'purchasing',
  label: 'admin.purchasing.title',
  icon: 'ri-shopping-basket-2-line',
  order: 25, // Between Customer Management and Warehouse
  group: 'crm',
  children: [
    { id: 'suppliers', label: 'admin.purchasing.suppliers', icon: 'ri-store-3-line', to: '/admin/purchasing/suppliers' },
    { id: 'purchase-orders', label: 'admin.purchasing.orders', icon: 'ri-file-list-2-line', to: '/admin/purchasing/orders' }
  ]
}

export default routes
