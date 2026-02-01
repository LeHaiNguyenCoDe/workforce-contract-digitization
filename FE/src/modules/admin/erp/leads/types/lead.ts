/**
 * Lead Management - Type Definitions
 */

export type LeadSource = 'web_form' | 'referral' | 'campaign' | 'manual' | 'import' | 'api'
export type LeadStatus = 'new' | 'contacted' | 'qualified' | 'unqualified' | 'converted' | 'lost'
export type LeadGrade = 'A' | 'B' | 'C' | 'D'
export type CompanySize = '1-10' | '11-50' | '51-200' | '201-500' | '501-1000' | '1000+'
export type Timeline = 'immediate' | '1-3_months' | '3-6_months' | '6-12_months' | '12+_months'

export interface LeadScoreBreakdown {
  demographic: number
  behavioral: number
  engagement: number
}

export interface Lead {
  id?: number
  
  // Source & Status
  source: LeadSource
  source_detail?: string
  status: LeadStatus
  
  // Lead Information
  company_name: string
  contact_name: string
  title?: string
  email: string
  phone?: string
  mobile?: string
  website?: string
  
  // Company Details
  industry?: string
  company_size?: CompanySize
  annual_revenue?: number
  number_of_employees?: number
  
  // Opportunity Details
  budget_range?: string
  timeline?: Timeline
  pain_points?: string[]
  requirements?: string
  
  // Scoring & Assignment
  score: number
  score_breakdown?: LeadScoreBreakdown
  grade?: LeadGrade
  assigned_to?: number
  assigned_at?: string
  
  // Tracking
  first_contact_date?: string
  last_contact_date?: string
  next_follow_up_date?: string
  conversion_date?: string
  converted_to_contact_id?: number
  
  // Additional
  tags: string[]
  notes?: string
  custom_fields?: Record<string, any>
  
  // Metadata
  created_by?: number
  created_at?: string
  updated_at?: string
}

export interface LeadActivity {
  id?: number
  lead_id: number
  type: 'email' | 'call' | 'meeting' | 'note' | 'status_change' | 'score_update' | 'assignment_change'
  subject: string
  description?: string
  performed_by: number
  performed_at: string
  metadata?: Record<string, any>
}

export interface LeadFilters {
  search?: string
  status?: LeadStatus[]
  source?: LeadSource[]
  assigned_to?: number
  score_min?: number
  score_max?: number
  grade?: LeadGrade[]
  created_from?: string
  created_to?: string
  tags?: string[]
  industry?: string[]
  company_size?: CompanySize[]
}

export interface LeadListResponse {
  data: Lead[]
  total: number
  per_page: number
  current_page: number
  last_page: number
}

export interface ConversionMapping {
  lead: Lead
  createContact: boolean
  createAccount: boolean
  createOpportunity: boolean
  opportunityDetails?: {
    name: string
    amount?: number
    close_date?: string
    stage?: string
  }
}

export interface AssignmentRule {
  type: 'manual' | 'round_robin' | 'territory' | 'skill_based'
  criteria?: {
    territory?: string[]
    industry?: string[]
    skills?: string[]
  }
  users: number[]
}

export interface BulkAction {
  action: 'assign' | 'delete' | 'change_status' | 'add_tag'
  lead_ids: number[]
  payload?: {
    user_id?: number
    status?: LeadStatus
    tag?: string
  }
}
