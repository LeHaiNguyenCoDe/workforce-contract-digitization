<template>
  <div class="page-content">
    <div class="container-fluid">
      <!-- Page Header -->
      <div class="row">
        <div class="col-12">
          <div class="page-title-box d-sm-flex align-items-center justify-content-between">
            <h4 class="mb-sm-0">{{ $t('lead.title') }}</h4>
            <div class="page-title-right">
              <ol class="breadcrumb m-0">
                <li class="breadcrumb-item"><router-link to="/admin">{{ $t('menu.admin.dashboard') }}</router-link></li>
                <li class="breadcrumb-item active">{{ $t('lead.title') }}</li>
              </ol>
            </div>
          </div>
        </div>
      </div>

      <!-- Actions Bar -->
      <div class="row mb-3">
        <div class="col-lg-12">
          <div class="d-flex align-items-center justify-content-between">
            <div class="d-flex gap-2">
              <router-link to="/admin/leads/create" class="btn btn-primary">
                <i class="ri-add-line me-1"></i>
                {{ $t('lead.create') }}
              </router-link>
              
              <button 
                v-if="selectedLeads.length > 0" 
                class="btn btn-outline-secondary"
                @click="showBulkActions = !showBulkActions"
              >
                <i class="ri-checkbox-multiple-line me-1"></i>
                {{ $t('common.bulk_actions') }} ({{ selectedLeads.length }})
              </button>
            </div>
            
            <div class="d-flex gap-2">
              <button class="btn btn-outline-secondary" @click="exportLeads('csv')">
                <i class="ri-file-excel-line me-1"></i>
                {{ $t('common.export') }}
              </button>
              
              <button class="btn btn-outline-secondary" @click="showFilters = !showFilters">
                <i class="ri-filter-3-line me-1"></i>
                {{ $t('common.filters') }}
                <span v-if="hasFilters" class="badge bg-primary ms-1">{{ filterCount }}</span>
              </button>
            </div>
          </div>
        </div>
      </div>

      <!-- Bulk Actions Panel -->
      <div v-if="showBulkActions && selectedLeads.length > 0" class="row mb-3">
        <div class="col-12">
          <div class="card">
            <div class="card-body">
              <div class="d-flex gap-2">
                <button class="btn btn-sm btn-outline-primary" @click="handleBulkAssign">
                  <i class="ri-user-add-line me-1"></i>
                  {{ $t('lead.bulk_assign') }}
                </button>
                <button class="btn btn-sm btn-outline-danger" @click="handleBulkDelete">
                  <i class="ri-delete-bin-line me-1"></i>
                  {{ $t('common.delete') }}
                </button>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div class="row">
        <!-- Filters Sidebar -->
        <div v-if="showFilters" class="col-lg-3">
          <LeadFilters
            v-model="filters"
            @apply="fetchLeads(1)"
            @reset="resetFilters"
          />
        </div>

        <!-- Leads Table -->
        <div :class="showFilters ? 'col-lg-9' : 'col-lg-12'">
          <div class="card">
            <div class="card-body">
              <!-- Loading State -->
              <div v-if="loading" class="text-center py-5">
                <div class="spinner-border text-primary" role="status">
                  <span class="visually-hidden">Loading...</span>
                </div>
              </div>

              <!-- Empty State -->
              <div v-else-if="leads.length === 0" class="text-center py-5">
                <i class="ri-user-search-line display-4 text-muted"></i>
                <h5 class="mt-3">{{ $t('lead.no_leads') }}</h5>
                <p class="text-muted">{{ $t('lead.no_leads_desc') }}</p>
                <router-link to="/admin/leads/create" class="btn btn-primary">
                  <i class="ri-add-line me-1"></i>
                  {{ $t('lead.create_first') }}
                </router-link>
              </div>

              <!-- Data Table -->
              <div v-else class="table-responsive">
                <table class="table table-hover align-middle">
                  <thead class="table-light">
                    <tr>
                      <th style="width: 40px;">
                        <input
                          type="checkbox"
                          class="form-check-input"
                          :checked="allSelected"
                          @change="toggleSelectAll"
                        />
                      </th>
                      <th>{{ $t('lead.fields.contact_name') }}</th>
                      <th>{{ $t('lead.fields.company_name') }}</th>
                      <th>{{ $t('lead.fields.email') }}</th>
                      <th>{{ $t('lead.fields.source') }}</th>
                      <th>{{ $t('lead.fields.score') }}</th>
                      <th>{{ $t('lead.fields.status') }}</th>
                      <th>{{ $t('lead.fields.assigned_to') }}</th>
                      <th>{{ $t('common.created_at') }}</th>
                      <th style="width: 120px;">{{ $t('common.actions') }}</th>
                    </tr>
                  </thead>
                  <tbody>
                    <tr v-for="lead in leads" :key="lead.id">
                      <td>
                        <input
                          type="checkbox"
                          class="form-check-input"
                          :checked="selectedLeads.includes(lead.id!)"
                          @change="toggleSelect(lead.id!)"
                        />
                      </td>
                      <td>
                        <router-link :to="`/admin/leads/${lead.id}`" class="fw-semibold text-dark">
                          {{ lead.contact_name }}
                        </router-link>
                        <div v-if="lead.title" class="text-muted small">{{ lead.title }}</div>
                      </td>
                      <td>{{ lead.company_name }}</td>
                      <td>
                        <a :href="`mailto:${lead.email}`" class="text-primary">{{ lead.email }}</a>
                        <div v-if="lead.phone" class="text-muted small">{{ lead.phone }}</div>
                      </td>
                      <td>
                        <span class="badge bg-light text-dark">
                          {{ $t(`lead.source.${lead.source}`) }}
                        </span>
                      </td>
                      <td>
                        <div class="d-flex align-items-center gap-2">
                          <span class="fw-semibold">{{ lead.score }}</span>
                          <span :class="`badge bg-${getGradeColor(lead.grade!)}`">
                            {{ lead.grade }}
                          </span>
                        </div>
                      </td>
                      <td>
                        <LeadStatusBadge :status="lead.status" />
                      </td>
                      <td>
                        <span v-if="lead.assigned_to" class="text-muted">
                          User #{{ lead.assigned_to }}
                        </span>
                        <span v-else class="text-muted">-</span>
                      </td>
                      <td>
                        <span class="text-muted">{{ formatDate(lead.created_at) }}</span>
                      </td>
                      <td>
                        <div class="dropdown">
                          <button
                            class="btn btn-sm btn-light dropdown-toggle"
                            type="button"
                            :id="`dropdown-${lead.id}`"
                            data-bs-toggle="dropdown"
                          >
                            <i class="ri-more-2-fill"></i>
                          </button>
                          <ul class="dropdown-menu" :aria-labelledby="`dropdown-${lead.id}`">
                            <li>
                              <router-link :to="`/admin/leads/${lead.id}`" class="dropdown-item">
                                <i class="ri-eye-line me-2"></i>{{ $t('common.view') }}
                              </router-link>
                            </li>
                            <li>
                              <router-link :to="`/admin/leads/${lead.id}/edit`" class="dropdown-item">
                                <i class="ri-edit-line me-2"></i>{{ $t('common.edit') }}
                              </router-link>
                            </li>
                            <li><hr class="dropdown-divider"></li>
                            <li>
                              <a href="#" class="dropdown-item text-danger" @click.prevent="deleteLead(lead.id!)">
                                <i class="ri-delete-bin-line me-2"></i>{{ $t('common.delete') }}
                              </a>
                            </li>
                          </ul>
                        </div>
                      </td>
                    </tr>
                  </tbody>
                </table>
              </div>

              <!-- Pagination -->
              <div v-if="pagination.last_page > 1" class="row mt-3">
                <div class="col-sm-6">
                  <div class="text-muted">
                    {{ $t('common.showing') }} {{ (pagination.current_page - 1) * pagination.per_page + 1 }}
                    {{ $t('common.to') }} {{ Math.min(pagination.current_page * pagination.per_page, pagination.total) }}
                    {{ $t('common.of') }} {{ pagination.total }} {{ $t('common.results') }}
                  </div>
                </div>
                <div class="col-sm-6">
                  <nav>
                    <ul class="pagination justify-content-end mb-0">
                      <li class="page-item" :class="{ disabled: pagination.current_page === 1 }">
                        <a class="page-link" href="#" @click.prevent="fetchLeads(pagination.current_page - 1)">
                          <i class="ri-arrow-left-s-line"></i>
                        </a>
                      </li>
                      <li
                        v-for="page in visiblePages"
                        :key="page"
                        class="page-item"
                        :class="{ active: page === pagination.current_page }"
                      >
                        <a class="page-link" href="#" @click.prevent="fetchLeads(page)">{{ page }}</a>
                      </li>
                      <li class="page-item" :class="{ disabled: pagination.current_page === pagination.last_page }">
                        <a class="page-link" href="#" @click.prevent="fetchLeads(pagination.current_page + 1)">
                          <i class="ri-arrow-right-s-line"></i>
                        </a>
                      </li>
                    </ul>
                  </nav>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { useI18n } from 'vue-i18n'
import { useLeads } from '../composables/useLeads'
import { LEAD_GRADES } from '../configs/leadStatuses'
import LeadStatusBadge from '../components/LeadStatusBadge.vue'
import LeadFilters from '../components/LeadFilters.vue'

defineOptions({
  name: 'LeadListView'
})

const { t } = useI18n()
const {
  leads,
  loading,
  pagination,
  filters,
  hasFilters,
  fetchLeads,
  deleteLead: deleteLeadAction,
  bulkAssign,
  bulkDelete,
  exportLeads: exportLeadsAction,
  resetFilters: resetFiltersAction
} = useLeads()

// UI State
const showFilters = ref(false)
const showBulkActions = ref(false)
const selectedLeads = ref<number[]>([])

// Computed
const allSelected = computed(() => {
  return leads.value.length > 0 && selectedLeads.value.length === leads.value.length
})

const filterCount = computed(() => {
  let count = 0
  if (filters.value.search) count++
  if (filters.value.status?.length) count++
  if (filters.value.source?.length) count++
  if (filters.value.grade?.length) count++
  if (filters.value.score_min || filters.value.score_max) count++
  return count
})

const visiblePages = computed(() => {
  const pages: number[] = []
  const current = pagination.value.current_page
  const last = pagination.value.last_page
  
  // Show max 5 pages
  let start = Math.max(1, current - 2)
  let end = Math.min(last, current + 2)
  
  for (let i = start; i <= end; i++) {
    pages.push(i)
  }
  
  return pages
})

// Methods
const toggleSelect = (id: number) => {
  const index = selectedLeads.value.indexOf(id)
  if (index > -1) {
    selectedLeads.value.splice(index, 1)
  } else {
    selectedLeads.value.push(id)
  }
}

const toggleSelectAll = () => {
  if (allSelected.value) {
    selectedLeads.value = []
  } else {
    selectedLeads.value = leads.value.map(l => l.id!).filter(id => id !== undefined)
  }
}

const handleBulkAssign = async () => {
  // TODO: Show user selector modal
  const userId = 1 // Placeholder
  await bulkAssign(selectedLeads.value, userId)
  selectedLeads.value = []
  showBulkActions.value = false
}

const handleBulkDelete = async () => {
  const success = await bulkDelete(selectedLeads.value)
  if (success) {
    selectedLeads.value = []
    showBulkActions.value = false
  }
}

const getGradeColor = (grade: string) => {
  return LEAD_GRADES[grade as keyof typeof LEAD_GRADES]?.color || 'secondary'
}

const formatDate = (date?: string) => {
  if (!date) return '-'
  return new Date(date).toLocaleDateString()
}

const resetFilters = () => {
  resetFiltersAction()
  selectedLeads.value = []
}

const exportLeads = (format: 'csv' | 'excel') => {
  exportLeadsAction(format)
}

// Lifecycle
onMounted(() => {
  fetchLeads(1)
})
</script>
