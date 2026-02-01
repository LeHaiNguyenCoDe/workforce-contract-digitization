/**
 * Account Service
 * API integration for Account Management
 */
import api from '@/services/api'
import type {
  Account,
  AccountFilters,
  AccountListResponse,
  AccountHierarchyNode,
  AccountStatistics,
  AccountBulkAction,
  AccountHealthBreakdown
} from '../types/account'
import { getMockAccountListResponse, getMockAccountById } from './mockAccountData'

const USE_MOCK_DATA = import.meta.env.DEV

export const accountService = {
  /**
   * Get paginated list of accounts with filters
   */
  async getAccounts(params: AccountFilters & { page?: number; per_page?: number }): Promise<AccountListResponse> {
    try {
      const response = await api.get('/accounts', { params })
      return response.data
    } catch (error: any) {
      if (USE_MOCK_DATA && error.response?.status === 404) {
        console.warn('API not available, using mock data')
        return getMockAccountListResponse(params.page, params.per_page)
      }
      throw error
    }
  },

  /**
   * Get single account by ID with related data
   */
  async getAccountById(id: number): Promise<Account> {
    try {
      const response = await api.get(`/accounts/${id}`)
      return response.data
    } catch (error: any) {
      if (USE_MOCK_DATA && error.response?.status === 404) {
        console.warn('API not available, using mock data')
        return getMockAccountById(id)
      }
      throw error
    }
  },

  /**
   * Create new account
   */
  async createAccount(data: Partial<Account>): Promise<Account> {
    const response = await api.post('/accounts', data)
    return response.data
  },

  /**
   * Update account
   */
  async updateAccount(id: number, data: Partial<Account>): Promise<Account> {
    const response = await api.put(`/accounts/${id}`, data)
    return response.data
  },

  /**
   * Delete account (soft delete)
   */
  async deleteAccount(id: number): Promise<void> {
    await api.delete(`/accounts/${id}`)
  },

  /**
   * Get account hierarchy (parent and children)
   */
  async getAccountHierarchy(id: number): Promise<AccountHierarchyNode> {
    const response = await api.get(`/accounts/${id}/hierarchy`)
    return response.data
  },

  /**
   * Get all contacts for an account
   */
  async getAccountContacts(id: number): Promise<any[]> {
    const response = await api.get(`/accounts/${id}/contacts`)
    return response.data
  },

  /**
   * Get all opportunities for an account
   */
  async getAccountOpportunities(id: number): Promise<any[]> {
    const response = await api.get(`/accounts/${id}/opportunities`)
    return response.data
  },

  /**
   * Get all contracts for an account
   */
  async getAccountContracts(id: number): Promise<any[]> {
    const response = await api.get(`/accounts/${id}/contracts`)
    return response.data
  },

  /**
   * Get all tickets for an account
   */
  async getAccountTickets(id: number): Promise<any[]> {
    const response = await api.get(`/accounts/${id}/tickets`)
    return response.data
  },

  /**
   * Get account activities
   */
  async getAccountActivities(id: number, params?: { type?: string; limit?: number }): Promise<any[]> {
    const response = await api.get(`/accounts/${id}/activities`, { params })
    return response.data
  },

  /**
   * Recalculate account health score
   */
  async updateHealthScore(id: number): Promise<{ score: number; breakdown: AccountHealthBreakdown }> {
    const response = await api.post(`/accounts/${id}/health-score/recalculate`)
    return response.data
  },

  /**
   * Convert lead to account
   */
  async convertLeadToAccount(leadId: number, mapping: any): Promise<Account> {
    const response = await api.post(`/leads/${leadId}/convert-to-account`, mapping)
    return response.data
  },

  /**
   * Bulk assign accounts to account manager
   */
  async bulkAssign(accountIds: number[], managerId: number): Promise<void> {
    await api.post('/accounts/bulk/assign', {
      account_ids: accountIds,
      account_manager_id: managerId
    })
  },

  /**
   * Bulk update lifecycle stage
   */
  async bulkUpdateStage(accountIds: number[], stage: string): Promise<void> {
    await api.post('/accounts/bulk/update-stage', {
      account_ids: accountIds,
      lifecycle_stage: stage
    })
  },

  /**
   * Bulk update account type
   */
  async bulkUpdateType(accountIds: number[], type: string): Promise<void> {
    await api.post('/accounts/bulk/update-type', {
      account_ids: accountIds,
      type
    })
  },

  /**
   * Bulk add tags
   */
  async bulkAddTags(accountIds: number[], tags: string[]): Promise<void> {
    await api.post('/accounts/bulk/add-tags', {
      account_ids: accountIds,
      tags
    })
  },

  /**
   * Bulk delete accounts
   */
  async bulkDelete(accountIds: number[]): Promise<void> {
    await api.post('/accounts/bulk/delete', {
      account_ids: accountIds
    })
  },

  /**
   * Execute bulk action
   */
  async executeBulkAction(action: AccountBulkAction): Promise<void> {
    await api.post('/accounts/bulk/execute', action)
  },

  /**
   * Export accounts to CSV/Excel
   */
  async exportAccounts(format: 'csv' | 'excel', filters?: AccountFilters): Promise<Blob> {
    const response = await api.get('/accounts/export', {
      params: { format, ...filters },
      responseType: 'blob'
    })
    return response.data
  },

  /**
   * Get account statistics
   */
  async getStatistics(filters?: AccountFilters): Promise<AccountStatistics> {
    const response = await api.get('/accounts/statistics', { params: filters })
    return response.data
  }
}

export default accountService
