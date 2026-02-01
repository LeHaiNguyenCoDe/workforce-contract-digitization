/**
 * Lead Service - API Integration
 */

import api from '@/services/api'
import type { 
  Lead, 
  LeadFilters, 
  LeadListResponse, 
  LeadActivity,
  ConversionMapping,
  BulkAction
} from '../types/lead'
import { getMockLeadListResponse, getMockLeadById } from './mockLeadData'

// Flag to use mock data when API is not available
const USE_MOCK_DATA = import.meta.env.DEV

export const leadService = {
  /**
   * Get paginated list of leads with filters
   */
  async getLeads(params: LeadFilters & { page?: number; per_page?: number }): Promise<LeadListResponse> {
    try {
      const response = await api.get('/leads', { params })
      return response.data
    } catch (error: any) {
      // Use mock data in development when API is not available
      if (USE_MOCK_DATA && error.response?.status === 404) {
        console.warn('API not available, using mock data')
        return getMockLeadListResponse(params.page, params.per_page)
      }
      throw error
    }
  },

  /**
   * Get single lead by ID
   */
  async getLead(id: number): Promise<Lead> {
    try {
      const response = await api.get(`/leads/${id}`)
      return response.data
    } catch (error: any) {
      if (USE_MOCK_DATA && error.response?.status === 404) {
        console.warn('API not available, using mock data')
        return getMockLeadById(id)
      }
      throw error
    }
  },

  /**
   * Create new lead
   */
  async createLead(data: Partial<Lead>): Promise<Lead> {
    const response = await api.post('/leads', data)
    return response.data
  },

  /**
   * Update existing lead
   */
  async updateLead(id: number, data: Partial<Lead>): Promise<Lead> {
    const response = await api.put(`/leads/${id}`, data)
    return response.data
  },

  /**
   * Delete lead
   */
  async deleteLead(id: number): Promise<void> {
    await api.delete(`/leads/${id}`)
  },

  /**
   * Assign lead to user
   */
  async assignLead(id: number, userId: number): Promise<Lead> {
    const response = await api.post(`/leads/${id}/assign`, { user_id: userId })
    return response.data
  },

  /**
   * Convert lead to contact/account/opportunity
   */
  async convertLead(id: number, mapping: ConversionMapping): Promise<{
    contact_id?: number
    account_id?: number
    opportunity_id?: number
  }> {
    const response = await api.post(`/leads/${id}/convert`, mapping)
    return response.data
  },

  /**
   * Recalculate lead score
   */
  async updateScore(id: number): Promise<{ score: number; grade: string }> {
    const response = await api.post(`/leads/${id}/calculate-score`)
    return response.data
  },

  /**
   * Get lead activities
   */
  async getActivities(leadId: number): Promise<LeadActivity[]> {
    const response = await api.get(`/leads/${leadId}/activities`)
    return response.data
  },

  /**
   * Add activity to lead
   */
  async addActivity(leadId: number, activity: Partial<LeadActivity>): Promise<LeadActivity> {
    const response = await api.post(`/leads/${leadId}/activities`, activity)
    return response.data
  },

  /**
   * Bulk assign leads
   */
  async bulkAssign(leadIds: number[], userId: number): Promise<void> {
    await api.post('/leads/bulk-assign', { lead_ids: leadIds, user_id: userId })
  },

  /**
   * Bulk delete leads
   */
  async bulkDelete(leadIds: number[]): Promise<void> {
    await api.post('/leads/bulk-delete', { lead_ids: leadIds })
  },

  /**
   * Bulk update lead status
   */
  async bulkUpdateStatus(leadIds: number[], status: string): Promise<void> {
    await api.post('/leads/bulk-update-status', { lead_ids: leadIds, status })
  },

  /**
   * Execute bulk action
   */
  async bulkAction(action: BulkAction): Promise<void> {
    await api.post('/leads/bulk-action', action)
  },

  /**
   * Export leads to CSV/Excel
   */
  async export(params: LeadFilters, format: 'csv' | 'excel' = 'csv'): Promise<Blob> {
    const response = await api.get('/leads/export', { 
      params: { ...params, format }, 
      responseType: 'blob' 
    })
    return response.data
  },

  /**
   * Get lead statistics
   */
  async getStats(): Promise<{
    total: number
    by_status: Record<string, number>
    by_source: Record<string, number>
    by_grade: Record<string, number>
    conversion_rate: number
  }> {
    const response = await api.get('/leads/stats')
    return response.data
  }
}

export default leadService
