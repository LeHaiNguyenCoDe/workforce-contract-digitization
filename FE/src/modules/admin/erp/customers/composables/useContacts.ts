/**
 * useContacts Composable
 * Contact Data Management
 */
import { ref, computed } from 'vue'
import { contactService } from '../services/contactService'
import type { Contact, ContactFilters, ContactBulkAction } from '../types/contact'
import Swal from 'sweetalert2'

export function useContacts() {
  // State
  const contacts = ref<Contact[]>([])
  const loading = ref(false)
  const currentContact = ref<Contact | null>(null)
  
  // Pagination
  const pagination = ref({
    current_page: 1,
    last_page: 1,
    per_page: 15,
    total: 0
  })
  
  // Filters
  const filters = ref<ContactFilters>({
    search: '',
    account_id: undefined,
    role: [],
    is_primary: undefined,
    department: [],
    tags: [],
    has_email: undefined,
    has_phone: undefined
  })
  
  // Computed
  const hasFilters = computed(() => {
    return !!(
      filters.value.search ||
      filters.value.account_id ||
      filters.value.role?.length ||
      filters.value.is_primary !== undefined ||
      filters.value.department?.length ||
      filters.value.tags?.length ||
      filters.value.has_email !== undefined ||
      filters.value.has_phone !== undefined
    )
  })
  
  /**
   * Fetch contacts with filters and pagination
   */
  const fetchContacts = async (page = 1) => {
    loading.value = true
    try {
      const response = await contactService.getContacts({
        ...filters.value,
        page,
        per_page: pagination.value.per_page
      })
      
      contacts.value = response.items
      pagination.value = response.meta
    } catch (error: any) {
      console.error('Error fetching contacts:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to fetch contacts'
      })
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Fetch single contact by ID
   */
  const fetchContactById = async (id: number) => {
    loading.value = true
    try {
      currentContact.value = await contactService.getContactById(id)
      return currentContact.value
    } catch (error: any) {
      console.error('Error fetching contact:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to fetch contact'
      })
      return null
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Create new contact
   */
  const createContact = async (data: Partial<Contact>) => {
    loading.value = true
    try {
      const newContact = await contactService.createContact(data)
      
      Swal.fire({
        icon: 'success',
        title: 'Success',
        text: 'Contact created successfully',
        timer: 2000
      })
      
      await fetchContacts(pagination.value.current_page)
      return newContact
    } catch (error: any) {
      console.error('Error creating contact:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to create contact'
      })
      return null
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Update contact
   */
  const updateContact = async (id: number, data: Partial<Contact>) => {
    loading.value = true
    try {
      const updatedContact = await contactService.updateContact(id, data)
      
      Swal.fire({
        icon: 'success',
        title: 'Success',
        text: 'Contact updated successfully',
        timer: 2000
      })
      
      // Update in list if present
      const index = contacts.value.findIndex(c => c.id === id)
      if (index !== -1) {
        contacts.value[index] = updatedContact
      }
      
      // Update current contact if it's the same
      if (currentContact.value?.id === id) {
        currentContact.value = updatedContact
      }
      
      return updatedContact
    } catch (error: any) {
      console.error('Error updating contact:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to update contact'
      })
      return null
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Delete contact
   */
  const deleteContact = async (id: number) => {
    const result = await Swal.fire({
      title: 'Are you sure?',
      text: 'This contact will be deleted',
      icon: 'warning',
      showCancelButton: true,
      confirmButtonColor: '#d33',
      cancelButtonColor: '#3085d6',
      confirmButtonText: 'Yes, delete it!'
    })
    
    if (!result.isConfirmed) return false
    
    loading.value = true
    try {
      await contactService.deleteContact(id)
      
      Swal.fire({
        icon: 'success',
        title: 'Deleted!',
        text: 'Contact has been deleted',
        timer: 2000
      })
      
      await fetchContacts(pagination.value.current_page)
      return true
    } catch (error: any) {
      console.error('Error deleting contact:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to delete contact'
      })
      return false
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Set contact as primary
   */
  const setPrimaryContact = async (accountId: number, contactId: number) => {
    loading.value = true
    try {
      await contactService.setPrimaryContact(accountId, contactId)
      
      Swal.fire({
        icon: 'success',
        title: 'Success',
        text: 'Primary contact updated',
        timer: 2000
      })
      
      await fetchContacts(pagination.value.current_page)
    } catch (error: any) {
      console.error('Error setting primary contact:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to set primary contact'
      })
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Bulk assign role
   */
  const bulkAssignRole = async (contactIds: number[], role: string) => {
    loading.value = true
    try {
      await contactService.bulkAssignRole(contactIds, role)
      
      Swal.fire({
        icon: 'success',
        title: 'Success',
        text: `${contactIds.length} contacts updated successfully`,
        timer: 2000
      })
      
      await fetchContacts(pagination.value.current_page)
    } catch (error: any) {
      console.error('Error bulk assigning role:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to assign role'
      })
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Bulk delete contacts
   */
  const bulkDelete = async (contactIds: number[]) => {
    const result = await Swal.fire({
      title: 'Are you sure?',
      text: `${contactIds.length} contacts will be deleted`,
      icon: 'warning',
      showCancelButton: true,
      confirmButtonColor: '#d33',
      cancelButtonColor: '#3085d6',
      confirmButtonText: 'Yes, delete them!'
    })
    
    if (!result.isConfirmed) return
    
    loading.value = true
    try {
      await contactService.bulkDelete(contactIds)
      
      Swal.fire({
        icon: 'success',
        title: 'Deleted!',
        text: `${contactIds.length} contacts have been deleted`,
        timer: 2000
      })
      
      await fetchContacts(pagination.value.current_page)
    } catch (error: any) {
      console.error('Error bulk deleting:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to delete contacts'
      })
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Export contacts
   */
  const exportContacts = async (format: 'csv' | 'excel' = 'csv') => {
    loading.value = true
    try {
      const blob = await contactService.exportContacts(format, filters.value)
      
      // Create download link
      const url = window.URL.createObjectURL(blob)
      const link = document.createElement('a')
      link.href = url
      link.download = `contacts_export_${Date.now()}.${format === 'csv' ? 'csv' : 'xlsx'}`
      link.click()
      window.URL.revokeObjectURL(url)
      
      Swal.fire({
        icon: 'success',
        title: 'Success',
        text: 'Contacts exported successfully',
        timer: 2000
      })
    } catch (error: any) {
      console.error('Error exporting contacts:', error)
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: error.response?.data?.message || 'Failed to export contacts'
      })
    } finally {
      loading.value = false
    }
  }
  
  /**
   * Search contacts
   */
  const searchContacts = async (query: string, limit = 10) => {
    try {
      return await contactService.searchContacts(query, limit)
    } catch (error: any) {
      console.error('Error searching contacts:', error)
      return []
    }
  }
  
  /**
   * Apply filters
   */
  const applyFilters = (newFilters: Partial<ContactFilters>) => {
    filters.value = { ...filters.value, ...newFilters }
    fetchContacts(1) // Reset to first page
  }
  
  /**
   * Reset filters
   */
  const resetFilters = () => {
    filters.value = {
      search: '',
      account_id: undefined,
      role: [],
      is_primary: undefined,
      department: [],
      tags: [],
      has_email: undefined,
      has_phone: undefined
    }
    fetchContacts(1)
  }
  
  /**
   * Change page
   */
  const changePage = (page: number) => {
    fetchContacts(page)
  }
  
  return {
    // State
    contacts,
    loading,
    currentContact,
    pagination,
    filters,
    
    // Computed
    hasFilters,
    
    // Methods
    fetchContacts,
    fetchContactById,
    createContact,
    updateContact,
    deleteContact,
    setPrimaryContact,
    bulkAssignRole,
    bulkDelete,
    exportContacts,
    searchContacts,
    applyFilters,
    resetFilters,
    changePage
  }
}
