import type { AttributeSet } from '../types'
import { attributeService } from '../../attributes/services/attributeService'

const mockSets: AttributeSet[] = [
  {
    id: 1,
    name: 'Điện thoại thông minh',
    groups: [
      {
        id: 1,
        name: 'Thông tin chung',
        position: 0,
        attribute_ids: [1], // Brand
      },
      {
        id: 2,
        name: 'Cấu hình kỹ thuật',
        position: 1,
        attribute_ids: [],
      }
    ]
  },
  {
    id: 2,
    name: 'Thời trang (Áo/Quần)',
    groups: [
       {
        id: 3,
        name: 'General',
        position: 0,
        attribute_ids: [1, 2], // Brand, Material
      }
    ]
  }
]

export const attributeSetService = {
  async getAll(): Promise<AttributeSet[]> {
    return new Promise(resolve => setTimeout(() => resolve(mockSets), 500))
  },

  async getById(id: number): Promise<AttributeSet | null> {
    const set = mockSets.find(s => s.id === id)
    if (!set) return null
    return new Promise(resolve => setTimeout(() => resolve(JSON.parse(JSON.stringify(set))), 300))
  },
  
  async create(data: Partial<AttributeSet>): Promise<void> {
      console.log('Create set', data)
      return Promise.resolve()
  },
  
  async save(set: AttributeSet): Promise<void> {
      console.log('Save set', set)
      return Promise.resolve()
  }
}
