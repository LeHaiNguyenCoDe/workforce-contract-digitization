/**
 * Contact Configuration Constants
 */
import type { ContactRole } from '../types/contact'

// Contact Role Configurations
export const CONTACT_ROLES: Record<ContactRole, { value: ContactRole; label: string; color: string; icon: string; description: string }> = {
  decision_maker: {
    value: 'decision_maker',
    label: 'contact.role.decision_maker',
    color: 'danger',
    icon: 'ri-vip-crown-line',
    description: 'contact.role.decision_maker_desc'
  },
  influencer: {
    value: 'influencer',
    label: 'contact.role.influencer',
    color: 'warning',
    icon: 'ri-user-star-line',
    description: 'contact.role.influencer_desc'
  },
  end_user: {
    value: 'end_user',
    label: 'contact.role.end_user',
    color: 'info',
    icon: 'ri-user-line',
    description: 'contact.role.end_user_desc'
  },
  champion: {
    value: 'champion',
    label: 'contact.role.champion',
    color: 'success',
    icon: 'ri-trophy-line',
    description: 'contact.role.champion_desc'
  },
  blocker: {
    value: 'blocker',
    label: 'contact.role.blocker',
    color: 'secondary',
    icon: 'ri-forbid-line',
    description: 'contact.role.blocker_desc'
  }
}

// Departments
export const DEPARTMENTS = [
  'Executive',
  'Sales',
  'Marketing',
  'Engineering',
  'Product',
  'Operations',
  'Finance',
  'Human Resources',
  'Customer Success',
  'IT',
  'Legal',
  'Other'
]

// Preferred Communication Methods
export const COMMUNICATION_METHODS = [
  { value: 'email', label: 'contact.comm.email', icon: 'ri-mail-line' },
  { value: 'phone', label: 'contact.comm.phone', icon: 'ri-phone-line' },
  { value: 'sms', label: 'contact.comm.sms', icon: 'ri-message-3-line' },
  { value: 'whatsapp', label: 'contact.comm.whatsapp', icon: 'ri-whatsapp-line' }
]

// Preferred Contact Times
export const CONTACT_TIMES = [
  { value: 'morning', label: 'contact.time.morning' },
  { value: 'afternoon', label: 'contact.time.afternoon' },
  { value: 'evening', label: 'contact.time.evening' },
  { value: 'anytime', label: 'contact.time.anytime' }
]

// Timezones (common ones)
export const TIMEZONES = [
  { value: 'America/New_York', label: 'Eastern Time (ET)' },
  { value: 'America/Chicago', label: 'Central Time (CT)' },
  { value: 'America/Denver', label: 'Mountain Time (MT)' },
  { value: 'America/Los_Angeles', label: 'Pacific Time (PT)' },
  { value: 'Europe/London', label: 'London (GMT)' },
  { value: 'Europe/Paris', label: 'Paris (CET)' },
  { value: 'Asia/Tokyo', label: 'Tokyo (JST)' },
  { value: 'Asia/Shanghai', label: 'Shanghai (CST)' },
  { value: 'Asia/Singapore', label: 'Singapore (SGT)' },
  { value: 'Asia/Ho_Chi_Minh', label: 'Ho Chi Minh (ICT)' }
]
