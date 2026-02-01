import type { Category } from '../types'

// Mock Data
const mockCategories: Category[] = [
  {
    id: 1,
    parent_id: null,
    name: { en: 'Electronics', vi: 'Điện tử' },
    slug: 'electronics',
    level: 1,
    position: 0,
    is_active: true,
    is_visible_on_menu: true,
    children: [
      {
        id: 11,
        parent_id: 1,
        name: { en: 'Computers', vi: 'Máy tính' },
        slug: 'computers',
        level: 2,
        position: 0,
        is_active: true,
        is_visible_on_menu: true,
        children: []
      },
      {
        id: 12,
        parent_id: 1,
        name: { en: 'Phones', vi: 'Điện thoại' },
        slug: 'phones',
        level: 2,
        position: 1,
        is_active: true,
        is_visible_on_menu: true,
        children: []
      }
    ]
  },
  {
    id: 2,
    parent_id: null,
    name: { en: 'Fashion', vi: 'Thời trang' },
    slug: 'fashion',
    level: 1,
    position: 1,
    is_active: true,
    is_visible_on_menu: true,
    children: []
  }
]

export const categoryService = {
  async getTree(): Promise<Category[]> {
    // Simulate API call
    return new Promise(resolve => setTimeout(() => resolve(mockCategories), 500))
  },

  async getById(id: number): Promise<Category | null> {
    return new Promise(resolve => {
      setTimeout(() => {
        // Flatten mock search
        const find = (cats: Category[]): Category | undefined => {
            for (const c of cats) {
                if (c.id === id) return c
                if (c.children) {
                    const found = find(c.children)
                    if (found) return found
                }
            }
        }
        resolve(find(mockCategories) || null)
      }, 300)
    })
  },

  async update(id: number, data: Partial<Category>): Promise<void> { 
     console.log('Update', id, data)
     return Promise.resolve() 
  },
  
  async create(data: Partial<Category>): Promise<void> { 
     console.log('Create', data)
     return Promise.resolve() 
  },
  
  async delete(id: number): Promise<void> { 
     console.log('Delete', id)
     return Promise.resolve() 
  }
}
