/**
 * Account Configuration Constants
 */
import type { AccountType, AccountLifecycleStage, AccountHealthStatus } from '../types/account'

// Account Type Configurations
export const ACCOUNT_TYPES: Record<AccountType, { value: AccountType; label: string; color: string; icon: string }> = {
  prospect: {
    value: 'prospect',
    label: 'account.type.prospect',
    color: 'info',
    icon: 'ri-eye-line'
  },
  customer: {
    value: 'customer',
    label: 'account.type.customer',
    color: 'success',
    icon: 'ri-user-heart-line'
  },
  partner: {
    value: 'partner',
    label: 'account.type.partner',
    color: 'primary',
    icon: 'ri-handshake-line'
  },
  competitor: {
    value: 'competitor',
    label: 'account.type.competitor',
    color: 'warning',
    icon: 'ri-shield-line'
  }
}

// Lifecycle Stage Configurations
export const LIFECYCLE_STAGES: Record<AccountLifecycleStage, { value: AccountLifecycleStage; label: string; color: string; icon: string }> = {
  lead: {
    value: 'lead',
    label: 'account.lifecycle.lead',
    color: 'secondary',
    icon: 'ri-user-search-line'
  },
  opportunity: {
    value: 'opportunity',
    label: 'account.lifecycle.opportunity',
    color: 'info',
    icon: 'ri-money-dollar-circle-line'
  },
  customer: {
    value: 'customer',
    label: 'account.lifecycle.customer',
    color: 'success',
    icon: 'ri-user-heart-line'
  },
  at_risk: {
    value: 'at_risk',
    label: 'account.lifecycle.at_risk',
    color: 'warning',
    icon: 'ri-alert-line'
  },
  churned: {
    value: 'churned',
    label: 'account.lifecycle.churned',
    color: 'danger',
    icon: 'ri-user-unfollow-line'
  }
}

// Health Status Configurations
export const HEALTH_STATUSES: Record<AccountHealthStatus, { value: AccountHealthStatus; label: string; color: string; icon: string }> = {
  healthy: {
    value: 'healthy',
    label: 'account.health.healthy',
    color: 'success',
    icon: 'ri-heart-line'
  },
  at_risk: {
    value: 'at_risk',
    label: 'account.health.at_risk',
    color: 'warning',
    icon: 'ri-heart-pulse-line'
  },
  critical: {
    value: 'critical',
    label: 'account.health.critical',
    color: 'danger',
    icon: 'ri-heart-crack-line'
  }
}

// Industries
export const INDUSTRIES = [
  'Technology',
  'Healthcare',
  'Finance',
  'Manufacturing',
  'Retail',
  'Education',
  'Real Estate',
  'Telecommunications',
  'Transportation',
  'Energy',
  'Media & Entertainment',
  'Hospitality',
  'Agriculture',
  'Construction',
  'Professional Services',
  'Other'
]

// Payment Terms
export const PAYMENT_TERMS = [
  { value: 'net_15', label: 'Net 15' },
  { value: 'net_30', label: 'Net 30' },
  { value: 'net_45', label: 'Net 45' },
  { value: 'net_60', label: 'Net 60' },
  { value: 'net_90', label: 'Net 90' },
  { value: 'due_on_receipt', label: 'Due on Receipt' },
  { value: 'custom', label: 'Custom' }
]

// Company Size Ranges
export const COMPANY_SIZES = [
  { value: '1-10', label: '1-10 employees' },
  { value: '11-50', label: '11-50 employees' },
  { value: '51-200', label: '51-200 employees' },
  { value: '201-500', label: '201-500 employees' },
  { value: '501-1000', label: '501-1000 employees' },
  { value: '1000+', label: '1000+ employees' }
]

// Currencies
export const CURRENCIES = [
  { value: 'USD', label: 'USD - US Dollar', symbol: '$' },
  { value: 'EUR', label: 'EUR - Euro', symbol: '€' },
  { value: 'GBP', label: 'GBP - British Pound', symbol: '£' },
  { value: 'VND', label: 'VND - Vietnamese Dong', symbol: '₫' },
  { value: 'JPY', label: 'JPY - Japanese Yen', symbol: '¥' }
]
