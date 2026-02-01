/**
 * Activity Service
 * API integration for Activity/Communication Hub
 */
import api from '@/services/api'
import type {
  Activity,
  ActivityFilters,
  ActivityListResponse,
  ActivityStatistics,
  EmailActivity,
  CallActivity,
  MeetingActivity
} from '../types/activity'

export const activityService = {
  /**
   * Get paginated list of activities with filters
   */
  async getActivities(params: ActivityFilters & { page?: number; per_page?: number }): Promise<ActivityListResponse> {
    const response = await api.get('/activities', { params })
    return response.data
  },

  /**
   * Get single activity by ID
   */
  async getActivityById(id: number): Promise<Activity> {
    const response = await api.get(`/activities/${id}`)
    return response.data
  },

  /**
   * Create new activity
   */
  async createActivity(data: Partial<Activity>): Promise<Activity> {
    const response = await api.post('/activities', data)
    return response.data
  },

  /**
   * Update activity
   */
  async updateActivity(id: number, data: Partial<Activity>): Promise<Activity> {
    const response = await api.put(`/activities/${id}`, data)
    return response.data
  },

  /**
   * Delete activity
   */
  async deleteActivity(id: number): Promise<void> {
    await api.delete(`/activities/${id}`)
  },

  /**
   * Get activities for a specific entity
   */
  async getActivitiesForEntity(type: string, id: number): Promise<Activity[]> {
    const response = await api.get(`/activities/${type}/${id}`)
    return response.data
  },

  /**
   * Log email activity
   */
  async logEmail(data: Partial<EmailActivity>): Promise<EmailActivity> {
    const response = await api.post('/activities/email', data)
    return response.data
  },

  /**
   * Log call activity
   */
  async logCall(data: Partial<CallActivity>): Promise<CallActivity> {
    const response = await api.post('/activities/call', data)
    return response.data
  },

  /**
   * Schedule meeting
   */
  async scheduleMeeting(data: Partial<MeetingActivity>): Promise<MeetingActivity> {
    const response = await api.post('/activities/meeting', data)
    return response.data
  },

  /**
   * Create note
   */
  async createNote(data: Partial<Activity>): Promise<Activity> {
    const response = await api.post('/activities/note', data)
    return response.data
  },

  /**
   * Upload attachment
   */
  async uploadAttachment(activityId: number, file: File): Promise<any> {
    const formData = new FormData()
    formData.append('file', file)
    
    const response = await api.post(`/activities/${activityId}/attachments`, formData, {
      headers: {
        'Content-Type': 'multipart/form-data'
      }
    })
    return response.data
  },

  /**
   * Get activity statistics
   */
  async getStatistics(filters?: ActivityFilters): Promise<ActivityStatistics> {
    const response = await api.get('/activities/statistics', { params: filters })
    return response.data
  },

  /**
   * Export activities
   */
  async exportActivities(format: 'csv' | 'excel', filters?: ActivityFilters): Promise<Blob> {
    const response = await api.get('/activities/export', {
      params: { format, ...filters },
      responseType: 'blob'
    })
    return response.data
  }
}

export default activityService
