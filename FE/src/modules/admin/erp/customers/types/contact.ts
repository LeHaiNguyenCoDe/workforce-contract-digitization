/**
 * Contact Type Definitions
 * Enterprise CRM - Contact Management
 */

// Contact Role
export type ContactRole = 
  | 'decision_maker'  // Final decision authority
  | 'influencer'      // Influences decision
  | 'end_user'        // Uses the product/service
  | 'champion'        // Internal advocate
  | 'blocker'         // Opposes the deal

// Communication Preferences
export interface CommunicationPreferences {
  email: boolean
  phone: boolean
  sms: boolean
  whatsapp: boolean
  preferred_method?: 'email' | 'phone' | 'sms' | 'whatsapp'
  preferred_time?: string // e.g., "morning", "afternoon", "evening"
  timezone?: string
}

// Contact Interface
export interface Contact {
  id?: number
  
  // Account Relationship
  account_id: number
  account?: any // Account type (avoid circular dependency)
  
  // Basic Information
  first_name: string
  last_name: string
  full_name?: string // Computed: first_name + last_name
  title?: string
  department?: string
  
  // Role & Influence
  role: ContactRole
  is_primary: boolean
  influence_level?: number // 1-10
  
  // Contact Details
  email: string
  phone?: string
  mobile?: string
  fax?: string
  
  // Social & Professional
  linkedin_url?: string
  twitter_handle?: string
  
  // Communication
  communication_preferences: CommunicationPreferences
  
  // Engagement
  last_contact_date?: string
  last_activity_date?: string
  next_follow_up_date?: string
  
  // Statistics
  total_opportunities?: number
  total_activities?: number
  
  // Additional
  tags: string[]
  notes?: string
  custom_fields?: Record<string, any>
  
  // Metadata
  created_by?: number
  created_at?: string
  updated_at?: string
}

// Contact Filters
export interface ContactFilters {
  search?: string
  account_id?: number
  role?: ContactRole[]
  is_primary?: boolean
  department?: string[]
  tags?: string[]
  has_email?: boolean
  has_phone?: boolean
  created_after?: string
  created_before?: string
}

// Contact List Response
export interface ContactListResponse {
  items: Contact[]
  meta: {
    current_page: number
    last_page: number
    per_page: number
    total: number
  }
}

// Contact Activity Summary
export interface ContactActivitySummary {
  total_emails: number
  total_calls: number
  total_meetings: number
  last_email_date?: string
  last_call_date?: string
  last_meeting_date?: string
}

// Contact Statistics
export interface ContactStatistics {
  total_contacts: number
  by_role: Record<ContactRole, number>
  primary_contacts: number
  with_email: number
  with_phone: number
}

// Bulk Action
export interface ContactBulkAction {
  action: 'assign_role' | 'add_tags' | 'update_preferences' | 'delete'
  contact_ids: number[]
  data?: any
}
