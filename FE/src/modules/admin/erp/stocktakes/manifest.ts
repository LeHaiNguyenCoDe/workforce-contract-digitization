import type { ModuleManifest } from '@/types/module'

const manifest: ModuleManifest = {
  id: 'erp.inventory.stocktakes',
  name: 'Kiểm kê Kho',
  version: '1.0.0',
  description: 'Quy trình kiểm kho định kỳ và điều chỉnh tồn kho',
  category: 'erp',
  icon: 'ri-clipboard-line',
  author: {
    name: 'Antigravity Team'
  },
  active: true,
  configurable: false
}

export default manifest
