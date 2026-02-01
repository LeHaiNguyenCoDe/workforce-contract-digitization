/**
 * Account Type Definitions
 * Enterprise CRM - Account Management
 */

// Account Types
export type AccountType = 'prospect' | 'customer' | 'partner' | 'competitor'

// Lifecycle Stages
export type AccountLifecycleStage = 
  | 'lead'           // Converted from lead
  | 'opportunity'    // Active opportunity
  | 'customer'       // Paying customer
  | 'at_risk'        // At risk of churning
  | 'churned'        // Lost customer

// Health Status
export type AccountHealthStatus = 'healthy' | 'at_risk' | 'critical'

// Address Interface
export interface Address {
  street?: string
  city?: string
  state?: string
  postal_code?: string
  country?: string
}

// Account Interface
export interface Account {
  id?: number
  
  // Basic Information
  name: string
  type: AccountType
  industry?: string
  website?: string
  description?: string
  
  // Business Details
  annual_revenue?: number
  employee_count?: number
  fiscal_year_end?: string
  
  // Hierarchy
  parent_account_id?: number
  parent_account?: Account
  child_accounts?: Account[]
  
  // Addresses
  billing_address?: Address
  shipping_address?: Address
  
  // Financial
  payment_terms?: string
  credit_limit?: number
  currency?: string
  
  // Relationship Management
  account_manager_id?: number
  account_manager?: any // User type
  
  // Health & Lifecycle
  health_score: number // 0-100
  health_status?: AccountHealthStatus
  lifecycle_stage: AccountLifecycleStage
  
  // Engagement Metrics
  last_contact_date?: string
  last_activity_date?: string
  next_follow_up_date?: string
  
  // Statistics
  total_opportunities?: number
  total_revenue?: number
  total_contracts?: number
  total_tickets?: number
  
  // Additional
  tags: string[]
  custom_fields?: Record<string, any>
  
  // Metadata
  created_by?: number
  created_at?: string
  updated_at?: string
}

// Account Health Score Breakdown
export interface AccountHealthBreakdown {
  engagement_score: number    // 0-40 points
  revenue_score: number        // 0-30 points
  support_score: number        // 0-20 points
  product_usage_score: number  // 0-10 points
}

// Account Hierarchy Node
export interface AccountHierarchyNode {
  account: Account
  children: AccountHierarchyNode[]
  level: number
}

// Account Filters
export interface AccountFilters {
  search?: string
  type?: AccountType[]
  lifecycle_stage?: AccountLifecycleStage[]
  health_status?: AccountHealthStatus[]
  industry?: string[]
  account_manager_id?: number
  parent_account_id?: number
  revenue_min?: number
  revenue_max?: number
  employee_count_min?: number
  employee_count_max?: number
  health_score_min?: number
  health_score_max?: number
  tags?: string[]
  created_after?: string
  created_before?: string
}

// Account List Response
export interface AccountListResponse {
  items: Account[]
  meta: {
    current_page: number
    last_page: number
    per_page: number
    total: number
  }
}

// Account Statistics
export interface AccountStatistics {
  total_accounts: number
  by_type: Record<AccountType, number>
  by_lifecycle_stage: Record<AccountLifecycleStage, number>
  by_health_status: Record<AccountHealthStatus, number>
  total_revenue: number
  average_health_score: number
}

// Bulk Action
export interface AccountBulkAction {
  action: 'assign' | 'update_stage' | 'update_type' | 'add_tags' | 'delete'
  account_ids: number[]
  data?: any
}
