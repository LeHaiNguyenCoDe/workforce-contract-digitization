export interface LocalizedString {
  [lang: string]: string
}

export interface AttributeOption {
  id: number
  label: LocalizedString
  value: string
  position: number
  is_default: boolean
}

export type AttributeType = 'text' | 'textarea' | 'editor' | 'select' | 'multiselect' | 'date' | 'boolean' | 'image' | 'media_gallery'

export interface Attribute {
  id: number
  code: string // unique identifier e.g. 'color', 'cpu_speed'
  type: AttributeType
  label: LocalizedString
  
  // Validation
  is_required: boolean
  is_unique: boolean
  
  // Frontend Properties
  is_searchable: boolean
  is_filterable: boolean // For faceted search
  is_comparable: boolean // For product compare
  is_visible_on_front: boolean
  
  // Options (for select/multiselect)
  options?: AttributeOption[]
  
  group_id?: number // Attribute Group / Set
  position: number
}
