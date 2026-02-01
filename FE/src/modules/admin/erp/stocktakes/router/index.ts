import type { RouteRecordRaw } from 'vue-router'
import type { MenuItem } from '@/router/autoRoutes'

export const routes: RouteRecordRaw[] = [
  {
    path: 'inventory/stocktakes',
    name: 'admin-inventory-stocktakes',
    component: () => import('../views/StocktakesView.vue'),
    meta: { title: 'Kiểm kê kho' }
  }
]

export const menu: MenuItem = {
  id: 'inventory',
  label: 'admin.inventory.title',
  icon: 'ri-archive-line',
  order: 30,
  group: 'crm',
  children: [
    { id: 'receipts', label: 'admin.inventory.receipts', icon: 'ri-download-2-line', to: '/admin/inventory/receipts' },
    { id: 'stocktakes', label: 'admin.inventory.stocktakes', icon: 'ri-file-list-3-line', to: '/admin/inventory/stocktakes' },
    { id: 'batches', label: 'admin.inventory.batches', icon: 'ri-inbox-line', to: '/admin/inventory/batches' },
    { id: 'transfers', label: 'admin.inventory.transfers', icon: 'ri-arrow-left-right-line', to: '/admin/inventory/transfers' },
    { id: 'shipment', label: 'admin.inventory.shipment', icon: 'ri-truck-line' },
  ]
}

export default routes
