/**
 * Leads Composable - Main data management
 */

import { ref, computed } from 'vue'
import { useI18n } from 'vue-i18n'
import leadService from '../services/leadService'
import { useLeadScoring } from './useLeadScoring'
import type { Lead, LeadFilters, LeadListResponse } from '../types/lead'
import { useSwal } from '@/utils/useSwal'

export function useLeads() {
  const { t } = useI18n()
  const swal = useSwal()
  const { calculateScore, getGrade } = useLeadScoring()

  // State
  const leads = ref<Lead[]>([])
  const currentLead = ref<Lead | null>(null)
  const loading = ref(false)
  const pagination = ref({
    total: 0,
    per_page: 20,
    current_page: 1,
    last_page: 1
  })

  const filters = ref<LeadFilters>({
    search: '',
    status: [],
    source: [],
    grade: [],
    assigned_to: undefined,
    score_min: undefined,
    score_max: undefined
  })

  // Computed
  const hasFilters = computed(() => {
    return !!(
      filters.value.search ||
      filters.value.status?.length ||
      filters.value.source?.length ||
      filters.value.grade?.length ||
      filters.value.assigned_to ||
      filters.value.score_min ||
      filters.value.score_max
    )
  })

  /**
   * Fetch leads with filters and pagination
   */
  const fetchLeads = async (page = 1) => {
    loading.value = true
    try {
      const response = await leadService.getLeads({
        ...filters.value,
        page,
        per_page: pagination.value.per_page
      })

      leads.value = response.data
      pagination.value = {
        total: response.total,
        per_page: response.per_page,
        current_page: response.current_page,
        last_page: response.last_page
      }
    } catch (error: any) {
      swal.error(error.message || t('lead.errors.fetch_failed'))
    } finally {
      loading.value = false
    }
  }

  /**
   * Fetch single lead
   */
  const fetchLead = async (id: number) => {
    loading.value = true
    try {
      currentLead.value = await leadService.getLead(id)
      return currentLead.value
    } catch (error: any) {
      swal.error(error.message || t('lead.errors.fetch_failed'))
      return null
    } finally {
      loading.value = false
    }
  }

  /**
   * Create new lead
   */
  const createLead = async (data: Partial<Lead>) => {
    loading.value = true
    try {
      // Calculate initial score
      const score = calculateScore(data as Lead)
      const grade = getGrade(score)

      const newLead = await leadService.createLead({
        ...data,
        score,
        grade,
        status: data.status || 'new',
        tags: data.tags || []
      })

      swal.success(t('lead.messages.create_success'))
      return newLead
    } catch (error: any) {
      swal.error(error.message || t('lead.errors.create_failed'))
      return null
    } finally {
      loading.value = false
    }
  }

  /**
   * Update existing lead
   */
  const updateLead = async (id: number, data: Partial<Lead>) => {
    loading.value = true
    try {
      const updatedLead = await leadService.updateLead(id, data)
      
      // Update in list if exists
      const index = leads.value.findIndex(l => l.id === id)
      if (index !== -1) {
        leads.value[index] = updatedLead
      }

      // Update current lead if it's the same
      if (currentLead.value?.id === id) {
        currentLead.value = updatedLead
      }

      swal.success(t('lead.messages.update_success'))
      return updatedLead
    } catch (error: any) {
      swal.error(error.message || t('lead.errors.update_failed'))
      return null
    } finally {
      loading.value = false
    }
  }

  /**
   * Delete lead
   */
  const deleteLead = async (id: number) => {
    const confirmed = await swal.confirm(
      t('lead.messages.delete_confirm'),
      t('common.warning')
    )

    if (!confirmed) return false

    loading.value = true
    try {
      await leadService.deleteLead(id)
      
      // Remove from list
      leads.value = leads.value.filter(l => l.id !== id)
      
      swal.success(t('lead.messages.delete_success'))
      return true
    } catch (error: any) {
      swal.error(error.message || t('lead.errors.delete_failed'))
      return false
    } finally {
      loading.value = false
    }
  }

  /**
   * Assign lead to user
   */
  const assignLead = async (id: number, userId: number) => {
    loading.value = true
    try {
      const updatedLead = await leadService.assignLead(id, userId)
      
      // Update in list
      const index = leads.value.findIndex(l => l.id === id)
      if (index !== -1) {
        leads.value[index] = updatedLead
      }

      swal.success(t('lead.messages.assign_success'))
      return updatedLead
    } catch (error: any) {
      swal.error(error.message || t('lead.errors.assign_failed'))
      return null
    } finally {
      loading.value = false
    }
  }

  /**
   * Convert lead to contact/account/opportunity
   */
  const convertLead = async (id: number, mapping: any) => {
    loading.value = true
    try {
      const result = await leadService.convertLead(id, mapping)
      
      // Remove from list or update status
      const index = leads.value.findIndex(l => l.id === id)
      if (index !== -1) {
        leads.value[index].status = 'converted'
      }

      swal.success(t('lead.messages.convert_success'))
      return result
    } catch (error: any) {
      swal.error(error.message || t('lead.errors.convert_failed'))
      return null
    } finally {
      loading.value = false
    }
  }

  /**
   * Recalculate lead score
   */
  const recalculateScore = async (id: number) => {
    loading.value = true
    try {
      const result = await leadService.updateScore(id)
      
      // Update in list
      const index = leads.value.findIndex(l => l.id === id)
      if (index !== -1) {
        leads.value[index].score = result.score
        leads.value[index].grade = result.grade as any
      }

      return result
    } catch (error: any) {
      swal.error(error.message || t('lead.errors.score_update_failed'))
      return null
    } finally {
      loading.value = false
    }
  }

  /**
   * Bulk assign leads
   */
  const bulkAssign = async (leadIds: number[], userId: number) => {
    loading.value = true
    try {
      await leadService.bulkAssign(leadIds, userId)
      await fetchLeads(pagination.value.current_page)
      swal.success(t('lead.messages.bulk_assign_success'))
      return true
    } catch (error: any) {
      swal.error(error.message || t('lead.errors.bulk_assign_failed'))
      return false
    } finally {
      loading.value = false
    }
  }

  /**
   * Bulk delete leads
   */
  const bulkDelete = async (leadIds: number[]) => {
    const confirmed = await swal.confirm(
      t('lead.messages.bulk_delete_confirm', { count: leadIds.length }),
      t('common.warning')
    )

    if (!confirmed) return false

    loading.value = true
    try {
      await leadService.bulkDelete(leadIds)
      await fetchLeads(pagination.value.current_page)
      swal.success(t('lead.messages.bulk_delete_success'))
      return true
    } catch (error: any) {
      swal.error(error.message || t('lead.errors.bulk_delete_failed'))
      return false
    } finally {
      loading.value = false
    }
  }

  /**
   * Export leads
   */
  const exportLeads = async (format: 'csv' | 'excel' = 'csv') => {
    loading.value = true
    try {
      const blob = await leadService.export(filters.value, format)
      
      // Create download link
      const url = window.URL.createObjectURL(blob)
      const link = document.createElement('a')
      link.href = url
      link.download = `leads_export_${new Date().toISOString().split('T')[0]}.${format}`
      link.click()
      window.URL.revokeObjectURL(url)

      swal.success(t('lead.messages.export_success'))
    } catch (error: any) {
      swal.error(error.message || t('lead.errors.export_failed'))
    } finally {
      loading.value = false
    }
  }

  /**
   * Reset filters
   */
  const resetFilters = () => {
    filters.value = {
      search: '',
      status: [],
      source: [],
      grade: [],
      assigned_to: undefined,
      score_min: undefined,
      score_max: undefined
    }
    fetchLeads(1)
  }

  return {
    // State
    leads,
    currentLead,
    loading,
    pagination,
    filters,
    hasFilters,

    // Methods
    fetchLeads,
    fetchLead,
    createLead,
    updateLead,
    deleteLead,
    assignLead,
    convertLead,
    recalculateScore,
    bulkAssign,
    bulkDelete,
    exportLeads,
    resetFilters
  }
}
