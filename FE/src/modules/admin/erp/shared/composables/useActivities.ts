/**
 * useActivities Composable
 * Activity Data Management for Communication Hub
 */
import { ref, computed } from 'vue'
import { activityService } from '../services/activityService'
import type { Activity, ActivityFilters } from '../types/activity'
import Swal from 'sweetalert2'

export function useActivities() {
  // State
  const activities = ref<Activity[]>([])
  const loading = ref(false)
  const currentActivity = ref<Activity | null>(null)
  
  // Pagination
  const pagination = ref({
    current_page: 1,
    last_page: 1,
    per_page: 20,
    total: 0
  })
  
  // Filters
  const filters = ref<ActivityFilters>({
    search: '',
    type: [],
    related_to_type: undefined,
    related_to_id: undefined,
    created_by: undefined,
    date_from: undefined,
    date_to: undefined,
    tags: []
  })
  
  // Computed
  const hasFilters = computed(() => {
    return !!(
      filters.value.search ||
      filters.value.type?.length ||
      filters.value.related_to_type ||
      filters.value.related_to_id ||
      filters.value.created_by ||
      filters.value.date_from ||
      filters.value.date_to ||
      filters.value.tags?.length
    )
  })
  
  /**
   * Fetch activities with filters and pagination
   */
  const fetchActivities = async (page = 1) => {
    loading.value = true
    try {
      const response = await activityService.getActivities({
        ...filters.value,
        page,
        per_page: pagination.value.per_page
      })
      
      activities.value = response.items
      pagination.value = response.meta
    } catch (error: any) {
      console.error('Error fetching activities:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to fetch activities'
      })
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Fetch activities for specific entity
   */
  const fetchActivitiesForEntity = async (type: string, id: number) => {
    loading.value = true
    try {
      activities.value = await activityService.getActivitiesForEntity(type, id)
    } catch (error: any) {
      console.error('Error fetching activities:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to fetch activities'
      })
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Create new activity
   */
  const createActivity = async (data: Partial<Activity>) => {
    loading.value = true
    try {
      const newActivity = await activityService.createActivity(data)
      
      Swal.fire({
        icon: 'success',
        title: 'Success',
        text: 'Activity logged successfully',
        timer: 2000
      })
      
      await fetchActivities(pagination.value.current_page)
      return newActivity
    } catch (error: any) {
      console.error('Error creating activity:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to log activity'
      })
      return null
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Log email activity
   */
  const logEmail = async (data: any) => {
    loading.value = true
    try {
      const email = await activityService.logEmail(data)
      
      Swal.fire({
        icon: 'success',
        title: 'Success',
        text: 'Email logged successfully',
        timer: 2000
      })
      
      return email
    } catch (error: any) {
      console.error('Error logging email:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to log email'
      })
      return null
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Log call activity
   */
  const logCall = async (data: any) => {
    loading.value = true
    try {
      const call = await activityService.logCall(data)
      
      Swal.fire({
        icon: 'success',
        title: 'Success',
        text: 'Call logged successfully',
        timer: 2000
      })
      
      return call
    } catch (error: any) {
      console.error('Error logging call:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to log call'
      })
      return null
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Schedule meeting
   */
  const scheduleMeeting = async (data: any) => {
    loading.value = true
    try {
      const meeting = await activityService.scheduleMeeting(data)
      
      Swal.fire({
        icon: 'success',
        title: 'Success',
        text: 'Meeting scheduled successfully',
        timer: 2000
      })
      
      return meeting
    } catch (error: any) {
      console.error('Error scheduling meeting:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to schedule meeting'
      })
      return null
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Create note
   */
  const createNote = async (data: any) => {
    loading.value = true
    try {
      const note = await activityService.createNote(data)
      
      Swal.fire({
        icon: 'success',
        title: 'Success',
        text: 'Note created successfully',
        timer: 2000
      })
      
      return note
    } catch (error: any) {
      console.error('Error creating note:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to create note'
      })
      return null
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Delete activity
   */
  const deleteActivity = async (id: number) => {
    const result = await Swal.fire({
      title: 'Are you sure?',
      text: 'This activity will be deleted',
      icon: 'warning',
      showCancelButton: true,
      confirmButtonColor: '#d33',
      cancelButtonColor: '#3085d6',
      confirmButtonText: 'Yes, delete it!'
    })
    
    if (!result.isConfirmed) return false
    
    loading.value = true
    try {
      await activityService.deleteActivity(id)
      
      Swal.fire({
        icon: 'success',
        title: 'Deleted!',
        text: 'Activity has been deleted',
        timer: 2000
      })
      
      await fetchActivities(pagination.value.current_page)
      return true
    } catch (error: any) {
      console.error('Error deleting activity:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to delete activity'
      })
      return false
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Apply filters
   */
  const applyFilters = (newFilters: Partial<ActivityFilters>) => {
    filters.value = { ...filters.value, ...newFilters }
    fetchActivities(1)
  }
  
  /**
   * Reset filters
   */
  const resetFilters = () => {
    filters.value = {
      search: '',
      type: [],
      related_to_type: undefined,
      related_to_id: undefined,
      created_by: undefined,
      date_from: undefined,
      date_to: undefined,
      tags: []
    }
    fetchActivities(1)
  }
  
  /**
   * Change page
   */
  const changePage = (page: number) => {
    fetchActivities(page)
  }
  
  return {
    // State
    activities,
    loading,
    currentActivity,
    pagination,
    filters,
    
    // Computed
    hasFilters,
    
    // Methods
    fetchActivities,
    fetchActivitiesForEntity,
    createActivity,
    logEmail,
    logCall,
    scheduleMeeting,
    createNote,
    deleteActivity,
    applyFilters,
    resetFilters,
    changePage
  }
}
