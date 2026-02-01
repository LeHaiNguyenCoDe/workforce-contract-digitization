/**
 * Activity Types and Interfaces
 * For Communication Hub - Email, Call, Meeting, Note tracking
 */

export type ActivityType = 'email' | 'call' | 'meeting' | 'note' | 'task' | 'system'

export type ActivityDirection = 'inbound' | 'outbound'

export type CallOutcome = 'connected' | 'voicemail' | 'no_answer' | 'busy' | 'failed'

export type MeetingStatus = 'scheduled' | 'completed' | 'cancelled' | 'no_show'

export interface Activity {
  id?: number
  type: ActivityType
  title: string
  description?: string
  
  // Relations
  related_to_type: 'lead' | 'account' | 'contact' | 'opportunity'
  related_to_id: number
  
  // Metadata
  metadata?: ActivityMetadata
  
  // Attachments
  attachments?: Attachment[]
  
  // Audit
  created_by?: { id: number; name: string }
  created_at: string
  updated_at?: string
}

export interface ActivityMetadata {
  // Email specific
  from?: string
  to?: string
  cc?: string
  bcc?: string
  subject?: string
  body?: string
  direction?: ActivityDirection
  
  // Call specific
  phone_number?: string
  duration?: number // in minutes
  outcome?: CallOutcome
  recording_url?: string
  
  // Meeting specific
  start_time?: string
  end_time?: string
  location?: string
  attendees?: string[]
  meeting_url?: string
  status?: MeetingStatus
  
  // Task specific
  due_date?: string
  priority?: 'low' | 'medium' | 'high'
  completed?: boolean
  
  // Common
  tags?: string[]
  custom_fields?: Record<string, any>
}

export interface Attachment {
  id: number
  name: string
  url: string
  size: number
  mime_type: string
  created_at: string
}

export interface ActivityFilters {
  search?: string
  type?: ActivityType[]
  related_to_type?: string
  related_to_id?: number
  created_by?: number
  date_from?: string
  date_to?: string
  tags?: string[]
}

export interface ActivityListResponse {
  items: Activity[]
  meta: {
    current_page: number
    last_page: number
    per_page: number
    total: number
  }
}

export interface ActivityStatistics {
  total_activities: number
  by_type: Record<ActivityType, number>
  recent_activities: Activity[]
  upcoming_meetings: Activity[]
  pending_tasks: Activity[]
}

// Email specific interfaces
export interface EmailActivity extends Activity {
  type: 'email'
  metadata: {
    from: string
    to: string
    cc?: string
    bcc?: string
    subject: string
    body: string
    direction: ActivityDirection
  }
}

// Call specific interfaces
export interface CallActivity extends Activity {
  type: 'call'
  metadata: {
    phone_number: string
    duration: number
    outcome: CallOutcome
    direction: ActivityDirection
    recording_url?: string
  }
}

// Meeting specific interfaces
export interface MeetingActivity extends Activity {
  type: 'meeting'
  metadata: {
    start_time: string
    end_time: string
    location?: string
    attendees: string[]
    meeting_url?: string
    status: MeetingStatus
  }
}

// Note specific interfaces
export interface NoteActivity extends Activity {
  type: 'note'
  description: string
}
