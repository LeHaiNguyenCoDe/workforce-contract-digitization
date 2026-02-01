export interface LocalizedString {
  [lang: string]: string
}

export interface CategorySEO {
  meta_title: LocalizedString
  meta_description: LocalizedString
  meta_keywords: LocalizedString
  canonical_url?: string
  schema_markup?: string
}

export interface CategoryAttribute {
  id: number
  code: string
  name: string
  type: 'text' | 'number' | 'select' | 'boolean'
  is_filterable: boolean
  is_required: boolean
}

export interface Category {
  id: number
  parent_id: number | null
  name: LocalizedString
  slug: string
  description?: LocalizedString
  image?: string
  banner?: string
  icon?: string
  level: number
  position: number
  is_active: boolean
  is_visible_on_menu: boolean
  
  // Enterprise fields
  attributes?: CategoryAttribute[] // Inheritable attributes
  seo?: CategorySEO
  channels?: string[] // e.g. ['web', 'app', 'pos']
  customer_groups?: string[] // e.g. ['b2b', 'b2c']

  children?: Category[]
}
