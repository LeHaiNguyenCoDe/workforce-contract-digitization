import type { ModuleManifest } from '@/types/module'

const manifest: ModuleManifest = {
  id: 'erp.catalog.attributes',
  name: 'Thuộc tính Sản phẩm',
  version: '1.0.0',
  description: 'Định nghĩa thuộc tính động (EAV) cho sản phẩm',
  category: 'erp',
  icon: 'ri-list-settings-line',
  author: {
    name: 'Antigravity Team'
  },
  dependencies: ['erp.catalog.categories'],
  active: true,
  configurable: true
}

export default manifest
