import type { ModuleManifest } from '@/types/module'

const manifest: ModuleManifest = {
  id: 'erp.catalog.categories',
  name: 'Danh mục Sản phẩm',
  version: '1.0.0',
  description: 'Quản lý cây danh mục đa cấp, SEO và hiển thị',
  category: 'erp',
  icon: 'ri-node-tree',
  author: {
    name: 'Antigravity Team'
  },
  active: true,
  configurable: true
}

export default manifest
