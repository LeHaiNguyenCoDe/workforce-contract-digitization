import type { Attribute } from '../types'

const mockAttributes: Attribute[] = [
  {
    id: 1,
    code: 'brand',
    type: 'select',
    label: { en: 'Brand', vi: 'Thương hiệu' },
    is_required: true,
    is_unique: false,
    is_searchable: true,
    is_filterable: true,
    is_comparable: false,
    is_visible_on_front: true,
    position: 1,
    options: [
        { id: 1, label: { en: 'Samsung', vi: 'Samsung' }, value: 'samsung', position: 1, is_default: false },
        { id: 2, label: { en: 'Apple', vi: 'Apple' }, value: 'apple', position: 2, is_default: false },
        { id: 3, label: { en: 'Sony', vi: 'Sony' }, value: 'sony', position: 3, is_default: false },
    ]
  },
  {
    id: 2,
    code: 'material',
    type: 'multiselect',
    label: { en: 'Material', vi: 'Chất liệu' },
    is_required: false,
    is_unique: false,
    is_searchable: true,
    is_filterable: true,
    is_comparable: true,
    is_visible_on_front: true,
    position: 2,
    options: [
        { id: 4, label: { en: 'Cotton', vi: 'Cotton' }, value: 'cotton', position: 1, is_default: false },
        { id: 5, label: { en: 'Polyester', vi: 'Polyester' }, value: 'polyester', position: 2, is_default: false },
    ]
  },
  {
      id: 3,
      code: 'weight',
      type: 'text',
      label: { en: 'Weight (kg)', vi: 'Trọng lượng (kg)' },
      is_required: false,
      is_unique: false,
      is_searchable: false,
      is_filterable: true,
      is_comparable: true,
      is_visible_on_front: true,
      position: 3
  }
]

export const attributeService = {
  async getAll(): Promise<Attribute[]> {
    return new Promise(resolve => setTimeout(() => resolve(mockAttributes), 500))
  },
  
  async delete(id: number): Promise<void> {
      console.log('Delete attribute', id)
      return Promise.resolve()
  }
}
