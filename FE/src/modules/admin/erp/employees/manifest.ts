import type { ModuleManifest } from '@/types/module'

const manifest: ModuleManifest = {
  id: 'hrm.employees',
  name: 'Quản lý Nhân sự',
  version: '1.0.0',
  description: 'Hồ sơ nhân viên, Hợp đồng, Chấm công',
  category: 'hrm',
  icon: 'ri-team-line',
  author: {
    name: 'Antigravity Team'
  },
  active: true,
  configurable: true
}

export default manifest
