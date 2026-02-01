export interface ProductImage {
  id?: number
  url: string
  alt?: string
  is_primary: boolean
  sort_order: number
}

export interface ProductVariant {
  id?: number
  sku: string
  name: string
  price: number
  cost?: number
  stock: number
  attributes: Record<string, string> // e.g., { "color": "Red", "size": "L" }
  image?: string
  is_active: boolean
}

export interface Product {
  id?: number
  sku: string
  name: string
  slug?: string
  description?: string
  short_description?: string
  
  // Pricing
  price: number
  cost?: number
  compare_at_price?: number
  
  // Inventory
  stock: number
  track_inventory: boolean
  allow_backorder: boolean
  low_stock_threshold?: number
  
  // Categorization
  category_id?: number
  category?: {
    id: number
    name: string
  }
  
  // Attributes
  attribute_set_id?: number
  attributes?: Record<string, any>
  
  // Media
  images: ProductImage[]
  featured_image?: string
  
  // Variants
  has_variants: boolean
  variants?: ProductVariant[]
  
  // SEO
  meta_title?: string
  meta_description?: string
  meta_keywords?: string
  
  // Status
  is_active: boolean
  is_featured: boolean
  status: 'draft' | 'active' | 'inactive' | 'archived'
  
  // Timestamps
  created_at?: string
  updated_at?: string
}

export interface ProductFilters {
  search?: string
  category_id?: number
  status?: string
  min_price?: number
  max_price?: number
  is_featured?: boolean
  has_stock?: boolean
}

export interface ProductListResponse {
  data: Product[]
  total: number
  per_page: number
  current_page: number
  last_page: number
}
