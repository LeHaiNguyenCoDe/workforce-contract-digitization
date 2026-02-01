/**
 * Lead Status Configuration
 */

import type { LeadStatus, LeadSource, LeadGrade, CompanySize, Timeline } from '../types/lead'

export interface StatusConfig {
  value: LeadStatus
  label: string
  color: string
  icon: string
  nextStatuses: LeadStatus[]
}

export const LEAD_STATUSES: Record<LeadStatus, StatusConfig> = {
  new: {
    value: 'new',
    label: 'lead.status.new',
    color: 'info',
    icon: 'ri-star-line',
    nextStatuses: ['contacted', 'unqualified', 'lost']
  },
  contacted: {
    value: 'contacted',
    label: 'lead.status.contacted',
    color: 'primary',
    icon: 'ri-phone-line',
    nextStatuses: ['qualified', 'unqualified', 'lost']
  },
  qualified: {
    value: 'qualified',
    label: 'lead.status.qualified',
    color: 'success',
    icon: 'ri-checkbox-circle-line',
    nextStatuses: ['converted', 'lost']
  },
  unqualified: {
    value: 'unqualified',
    label: 'lead.status.unqualified',
    color: 'warning',
    icon: 'ri-close-circle-line',
    nextStatuses: ['contacted', 'lost']
  },
  converted: {
    value: 'converted',
    label: 'lead.status.converted',
    color: 'success',
    icon: 'ri-check-double-line',
    nextStatuses: []
  },
  lost: {
    value: 'lost',
    label: 'lead.status.lost',
    color: 'danger',
    icon: 'ri-indeterminate-circle-line',
    nextStatuses: []
  }
}

export const LEAD_SOURCES: Array<{ value: LeadSource; label: string; icon: string }> = [
  { value: 'web_form', label: 'lead.source.web_form', icon: 'ri-global-line' },
  { value: 'referral', label: 'lead.source.referral', icon: 'ri-user-shared-line' },
  { value: 'campaign', label: 'lead.source.campaign', icon: 'ri-megaphone-line' },
  { value: 'manual', label: 'lead.source.manual', icon: 'ri-edit-line' },
  { value: 'import', label: 'lead.source.import', icon: 'ri-file-upload-line' },
  { value: 'api', label: 'lead.source.api', icon: 'ri-code-s-slash-line' }
]

export const LEAD_GRADES: Record<LeadGrade, { label: string; color: string; minScore: number }> = {
  A: { label: 'lead.grade.A', color: 'success', minScore: 80 },
  B: { label: 'lead.grade.B', color: 'primary', minScore: 60 },
  C: { label: 'lead.grade.C', color: 'warning', minScore: 40 },
  D: { label: 'lead.grade.D', color: 'danger', minScore: 0 }
}

export const COMPANY_SIZES: Array<{ value: CompanySize; label: string }> = [
  { value: '1-10', label: '1-10 employees' },
  { value: '11-50', label: '11-50 employees' },
  { value: '51-200', label: '51-200 employees' },
  { value: '201-500', label: '201-500 employees' },
  { value: '501-1000', label: '501-1000 employees' },
  { value: '1000+', label: '1000+ employees' }
]

export const TIMELINES: Array<{ value: Timeline; label: string }> = [
  { value: 'immediate', label: 'lead.timeline.immediate' },
  { value: '1-3_months', label: 'lead.timeline.1_3_months' },
  { value: '3-6_months', label: 'lead.timeline.3_6_months' },
  { value: '6-12_months', label: 'lead.timeline.6_12_months' },
  { value: '12+_months', label: 'lead.timeline.12_plus_months' }
]

export const INDUSTRIES = [
  'Technology',
  'Healthcare',
  'Finance',
  'Retail',
  'Manufacturing',
  'Education',
  'Real Estate',
  'Hospitality',
  'Transportation',
  'Energy',
  'Telecommunications',
  'Media & Entertainment',
  'Professional Services',
  'Government',
  'Non-Profit',
  'Other'
]
