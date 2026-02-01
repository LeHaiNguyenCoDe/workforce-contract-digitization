import type { ModuleManifest } from '@/types/module'

const manifest: ModuleManifest = {
  id: 'erp.sales',
  name: 'Quản lý Bán hàng',
  version: '1.2.0',
  description: 'Báo giá, Đơn hàng, Doanh thu',
  category: 'erp',
  icon: 'ri-shopping-cart-2-line',
  author: {
    name: 'Antigravity Team'
  },
  dependencies: ['erp.catalog.categories'], // Usually needs Products/Customers too
  active: true,
  configurable: true
}

export default manifest
