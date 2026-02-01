import type { ModuleManifest } from '@/types/module'

const manifest: ModuleManifest = {
  id: 'erp.catalog.attribute-sets',
  name: 'Bộ thuộc tính (Attribute Sets)',
  version: '1.0.0',
  description: 'Quản lý các nhóm thuộc tính cho từng loại sản phẩm',
  category: 'erp',
  icon: 'ri-file-list-3-line',
  author: {
    name: 'Antigravity Team'
  },
  dependencies: ['erp.catalog.attributes'],
  active: true,
  configurable: false
}

export default manifest
