/**
 * useAccounts Composable
 * Account Data Management
 */
import { ref, computed } from 'vue'
import { accountService } from '../services/accountService'
import { useAccountHealth } from './useAccountHealth'
import type { Account, AccountFilters, AccountBulkAction } from '../types/account'
import Swal from 'sweetalert2'

export function useAccounts() {
  // State
  const accounts = ref<Account[]>([])
  const loading = ref(false)
  const currentAccount = ref<Account | null>(null)
  
  // Pagination
  const pagination = ref({
    current_page: 1,
    last_page: 1,
    per_page: 15,
    total: 0
  })
  
  // Filters
  const filters = ref<AccountFilters>({
    search: '',
    type: [],
    lifecycle_stage: [],
    health_status: [],
    industry: [],
    account_manager_id: undefined,
    health_score_min: undefined,
    health_score_max: undefined,
    tags: []
  })
  
  // Health scoring
  const { calculateHealthScore, getHealthBreakdown, getHealthStatus, getHealthColor } = useAccountHealth()
  
  // Computed
  const hasFilters = computed(() => {
    return !!(
      filters.value.search ||
      filters.value.type?.length ||
      filters.value.lifecycle_stage?.length ||
      filters.value.health_status?.length ||
      filters.value.industry?.length ||
      filters.value.account_manager_id ||
      filters.value.health_score_min ||
      filters.value.health_score_max ||
      filters.value.tags?.length
    )
  })
  
  /**
   * Fetch accounts with filters and pagination
   */
  const fetchAccounts = async (page = 1) => {
    loading.value = true
    try {
      const response = await accountService.getAccounts({
        ...filters.value,
        page,
        per_page: pagination.value.per_page
      })
      
      accounts.value = response.items
      pagination.value = response.meta
    } catch (error: any) {
      console.error('Error fetching accounts:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to fetch accounts'
      })
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Fetch single account by ID
   */
  const fetchAccountById = async (id: number) => {
    loading.value = true
    try {
      currentAccount.value = await accountService.getAccountById(id)
      return currentAccount.value
    } catch (error: any) {
      console.error('Error fetching account:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to fetch account'
      })
      return null
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Create new account
   */
  const createAccount = async (data: Partial<Account>) => {
    loading.value = true
    try {
      const newAccount = await accountService.createAccount(data)
      
      Swal.fire({
        icon: 'success',
        title: 'Success',
        text: 'Account created successfully',
        timer: 2000
      })
      
      await fetchAccounts(pagination.value.current_page)
      return newAccount
    } catch (error: any) {
      console.error('Error creating account:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to create account'
      })
      return null
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Update account
   */
  const updateAccount = async (id: number, data: Partial<Account>) => {
    loading.value = true
    try {
      const updatedAccount = await accountService.updateAccount(id, data)
      
      Swal.fire({
        icon: 'success',
        title: 'Success',
        text: 'Account updated successfully',
        timer: 2000
      })
      
      // Update in list if present
      const index = accounts.value.findIndex(a => a.id === id)
      if (index !== -1) {
        accounts.value[index] = updatedAccount
      }
      
      // Update current account if it's the same
      if (currentAccount.value?.id === id) {
        currentAccount.value = updatedAccount
      }
      
      return updatedAccount
    } catch (error: any) {
      console.error('Error updating account:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to update account'
      })
      return null
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Delete account
   */
  const deleteAccount = async (id: number) => {
    const result = await Swal.fire({
      title: 'Are you sure?',
      text: 'This account will be deleted',
      icon: 'warning',
      showCancelButton: true,
      confirmButtonColor: '#d33',
      cancelButtonColor: '#3085d6',
      confirmButtonText: 'Yes, delete it!'
    })
    
    if (!result.isConfirmed) return false
    
    loading.value = true
    try {
      await accountService.deleteAccount(id)
      
      Swal.fire({
        icon: 'success',
        title: 'Deleted!',
        text: 'Account has been deleted',
        timer: 2000
      })
      
      await fetchAccounts(pagination.value.current_page)
      return true
    } catch (error: any) {
      console.error('Error deleting account:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to delete account'
      })
      return false
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Recalculate account health score
   */
  const recalculateHealthScore = async (id: number) => {
    loading.value = true
    try {
      const result = await accountService.updateHealthScore(id)
      
      Swal.fire({
        icon: 'success',
        title: 'Success',
        text: `Health score updated: ${result.score}`,
        timer: 2000
      })
      
      // Refresh account data
      if (currentAccount.value?.id === id) {
        await fetchAccountById(id)
      }
      
      return result
    } catch (error: any) {
      console.error('Error recalculating health score:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to recalculate health score'
      })
      return null
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Bulk assign accounts to manager
   */
  const bulkAssign = async (accountIds: number[], managerId: number) => {
    loading.value = true
    try {
      await accountService.bulkAssign(accountIds, managerId)
      
      Swal.fire({
        icon: 'success',
        title: 'Success',
        text: `${accountIds.length} accounts assigned successfully`,
        timer: 2000
      })
      
      await fetchAccounts(pagination.value.current_page)
    } catch (error: any) {
      console.error('Error bulk assigning:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to assign accounts'
      })
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Bulk update lifecycle stage
   */
  const bulkUpdateStage = async (accountIds: number[], stage: string) => {
    loading.value = true
    try {
      await accountService.bulkUpdateStage(accountIds, stage)
      
      Swal.fire({
        icon: 'success',
        title: 'Success',
        text: `${accountIds.length} accounts updated successfully`,
        timer: 2000
      })
      
      await fetchAccounts(pagination.value.current_page)
    } catch (error: any) {
      console.error('Error bulk updating stage:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to update accounts'
      })
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Bulk delete accounts
   */
  const bulkDelete = async (accountIds: number[]) => {
    const result = await Swal.fire({
      title: 'Are you sure?',
      text: `${accountIds.length} accounts will be deleted`,
      icon: 'warning',
      showCancelButton: true,
      confirmButtonColor: '#d33',
      cancelButtonColor: '#3085d6',
      confirmButtonText: 'Yes, delete them!'
    })
    
    if (!result.isConfirmed) return
    
    loading.value = true
    try {
      await accountService.bulkDelete(accountIds)
      
      Swal.fire({
        icon: 'success',
        title: 'Deleted!',
        text: `${accountIds.length} accounts have been deleted`,
        timer: 2000
      })
      
      await fetchAccounts(pagination.value.current_page)
    } catch (error: any) {
      console.error('Error bulk deleting:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to delete accounts'
      })
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Export accounts
   */
  const exportAccounts = async (format: 'csv' | 'excel' = 'csv') => {
    loading.value = true
    try {
      const blob = await accountService.exportAccounts(format, filters.value)
      
      // Create download link
      const url = window.URL.createObjectURL(blob)
      const link = document.createElement('a')
      link.href = url
      link.download = `accounts_export_${Date.now()}.${format === 'csv' ? 'csv' : 'xlsx'}`
      link.click()
      window.URL.revokeObjectURL(url)
      
      Swal.fire({
        icon: 'success',
        title: 'Success',
        text: 'Accounts exported successfully',
        timer: 2000
      })
    } catch (error: any) {
      console.error('Error exporting accounts:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to export accounts'
      })
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Apply filters
   */
  const applyFilters = (newFilters: Partial<AccountFilters>) => {
    filters.value = { ...filters.value, ...newFilters }
    fetchAccounts(1) // Reset to first page
  }
  
  /**
   * Reset filters
   */
  const resetFilters = () => {
    filters.value = {
      search: '',
      type: [],
      lifecycle_stage: [],
      health_status: [],
      industry: [],
      account_manager_id: undefined,
      health_score_min: undefined,
      health_score_max: undefined,
      tags: []
    }
    fetchAccounts(1)
  }
  
  /**
   * Change page
   */
  const changePage = (page: number) => {
    fetchAccounts(page)
  }
  
  return {
    // State
    accounts,
    loading,
    currentAccount,
    pagination,
    filters,
    
    // Computed
    hasFilters,
    
    // Methods
    fetchAccounts,
    fetchAccountById,
    createAccount,
    updateAccount,
    deleteAccount,
    recalculateHealthScore,
    bulkAssign,
    bulkUpdateStage,
    bulkDelete,
    exportAccounts,
    applyFilters,
    resetFilters,
    changePage,
    
    // Health scoring helpers
    calculateHealthScore,
    getHealthBreakdown,
    getHealthStatus,
    getHealthColor
  }
}
