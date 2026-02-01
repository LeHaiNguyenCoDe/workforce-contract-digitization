/**
 * Contact Service
 * API integration for Contact Management
 */
import api from '@/services/api'
import type {
  Contact,
  ContactFilters,
  ContactListResponse,
  ContactActivitySummary,
  ContactStatistics,
  ContactBulkAction
} from '../types/contact'
import { getMockContactListResponse, getMockContactById } from './mockContactData'

const USE_MOCK_DATA = import.meta.env.DEV

export const contactService = {
  /**
   * Get paginated list of contacts with filters
   */
  async getContacts(params: ContactFilters & { page?: number; per_page?: number }): Promise<ContactListResponse> {
    try {
      const response = await api.get('/contacts', { params })
      return response.data
    } catch (error: any) {
      if (USE_MOCK_DATA && error.response?.status === 404) {
        console.warn('API not available, using mock data')
        return getMockContactListResponse(params.page, params.per_page)
      }
      throw error
    }
  },

  /**
   * Get single contact by ID
   */
  async getContactById(id: number): Promise<Contact> {
    try {
      const response = await api.get(`/contacts/${id}`)
      return response.data
    } catch (error: any) {
      if (USE_MOCK_DATA && error.response?.status === 404) {
        console.warn('API not available, using mock data')
        return getMockContactById(id)
      }
      throw error
    }
  },

  /**
   * Create new contact
   */
  async createContact(data: Partial<Contact>): Promise<Contact> {
    const response = await api.post('/contacts', data)
    return response.data
  },

  /**
   * Update contact
   */
  async updateContact(id: number, data: Partial<Contact>): Promise<Contact> {
    const response = await api.put(`/contacts/${id}`, data)
    return response.data
  },

  /**
   * Delete contact
   */
  async deleteContact(id: number): Promise<void> {
    await api.delete(`/contacts/${id}`)
  },

  /**
   * Set contact as primary for account
   */
  async setPrimaryContact(accountId: number, contactId: number): Promise<void> {
    await api.post(`/accounts/${accountId}/contacts/${contactId}/set-primary`)
  },

  /**
   * Get contact activities
   */
  async getContactActivities(id: number, params?: { type?: string; limit?: number }): Promise<any[]> {
    const response = await api.get(`/contacts/${id}/activities`, { params })
    return response.data
  },

  /**
   * Get contact activity summary
   */
  async getActivitySummary(id: number): Promise<ContactActivitySummary> {
    const response = await api.get(`/contacts/${id}/activity-summary`)
    return response.data
  },

  /**
   * Get contact opportunities
   */
  async getContactOpportunities(id: number): Promise<any[]> {
    const response = await api.get(`/contacts/${id}/opportunities`)
    return response.data
  },

  /**
   * Bulk assign role to contacts
   */
  async bulkAssignRole(contactIds: number[], role: string): Promise<void> {
    await api.post('/contacts/bulk/assign-role', {
      contact_ids: contactIds,
      role
    })
  },

  /**
   * Bulk add tags to contacts
   */
  async bulkAddTags(contactIds: number[], tags: string[]): Promise<void> {
    await api.post('/contacts/bulk/add-tags', {
      contact_ids: contactIds,
      tags
    })
  },

  /**
   * Bulk update communication preferences
   */
  async bulkUpdatePreferences(contactIds: number[], preferences: any): Promise<void> {
    await api.post('/contacts/bulk/update-preferences', {
      contact_ids: contactIds,
      communication_preferences: preferences
    })
  },

  /**
   * Bulk delete contacts
   */
  async bulkDelete(contactIds: number[]): Promise<void> {
    await api.post('/contacts/bulk/delete', {
      contact_ids: contactIds
    })
  },

  /**
   * Execute bulk action
   */
  async executeBulkAction(action: ContactBulkAction): Promise<void> {
    await api.post('/contacts/bulk/execute', action)
  },

  /**
   * Export contacts to CSV/Excel
   */
  async exportContacts(format: 'csv' | 'excel', filters?: ContactFilters): Promise<Blob> {
    const response = await api.get('/contacts/export', {
      params: { format, ...filters },
      responseType: 'blob'
    })
    return response.data
  },

  /**
   * Get contact statistics
   */
  async getStatistics(filters?: ContactFilters): Promise<ContactStatistics> {
    const response = await api.get('/contacts/statistics', { params: filters })
    return response.data
  },

  /**
   * Search contacts by name or email
   */
  async searchContacts(query: string, limit = 10): Promise<Contact[]> {
    const response = await api.get('/contacts/search', {
      params: { q: query, limit }
    })
    return response.data
  }
}

export default contactService
