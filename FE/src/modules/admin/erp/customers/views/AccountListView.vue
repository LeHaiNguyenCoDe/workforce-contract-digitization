<template>
  <div class="account-list-view">
    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
      <div>
        <h4 class="mb-1">{{ $t('account.title') }}</h4>
        <p class="text-muted mb-0">{{ $t('account.subtitle') }}</p>
      </div>
      <router-link to="/admin/accounts/create" class="btn btn-primary">
        <i class="ri-add-line me-1"></i>
        {{ $t('account.create') }}
      </router-link>
    </div>

    <div class="row">
      <!-- Filters Sidebar -->
      <div class="col-lg-3 mb-4">
        <AccountFilters
          v-model="filters"
          @apply="applyFilters(filters)"
          @reset="resetFilters"
        />
      </div>

      <!-- Main Content -->
      <div class="col-lg-9">
        <!-- Toolbar -->
        <div class="card mb-3">
          <div class="card-body">
            <div class="row g-3 align-items-center">
              <!-- Search -->
              <div class="col-md-6">
                <div class="input-group">
                  <span class="input-group-text">
                    <i class="ri-search-line"></i>
                  </span>
                  <input
                    v-model="filters.search"
                    type="text"
                    class="form-control"
                    :placeholder="$t('account.search_placeholder')"
                    @keyup.enter="applyFilters(filters)"
                  />
                </div>
              </div>

              <!-- Bulk Actions -->
              <div class="col-md-3">
                <select
                  v-model="bulkAction"
                  class="form-select"
                  :disabled="selectedAccounts.length === 0"
                  @change="handleBulkAction"
                >
                  <option value="">{{ $t('common.bulk_actions') }}</option>
                  <option value="assign">{{ $t('account.bulk.assign') }}</option>
                  <option value="update_stage">{{ $t('account.bulk.update_stage') }}</option>
                  <option value="delete">{{ $t('common.delete') }}</option>
                </select>
              </div>

              <!-- Export -->
              <div class="col-md-3">
                <button @click="exportAccounts('csv')" class="btn btn-outline-secondary w-100">
                  <i class="ri-download-line me-1"></i>
                  {{ $t('common.export') }}
                </button>
              </div>
            </div>
          </div>
        </div>

        <!-- Data Table -->
        <div class="card">
          <div class="card-body">
            <!-- Loading State -->
            <div v-if="loading" class="text-center py-5">
              <div class="spinner-border text-primary" role="status">
                <span class="visually-hidden">{{ $t('common.loading') }}</span>
              </div>
            </div>

            <!-- Empty State -->
            <div v-else-if="accounts.length === 0" class="text-center py-5">
              <i class="ri-inbox-line" style="font-size: 48px; color: #ccc;"></i>
              <p class="text-muted mt-3">{{ $t('account.no_accounts') }}</p>
            </div>

            <!-- Table -->
            <div v-else class="table-responsive">
              <table class="table table-hover align-middle">
                <thead>
                  <tr>
                    <th style="width: 40px;">
                      <input
                        v-model="selectAll"
                        type="checkbox"
                        class="form-check-input"
                        @change="toggleSelectAll"
                      />
                    </th>
                    <th>{{ $t('account.fields.name') }}</th>
                    <th>{{ $t('account.fields.type') }}</th>
                    <th>{{ $t('account.fields.industry') }}</th>
                    <th>{{ $t('account.fields.health_score') }}</th>
                    <th>{{ $t('account.fields.lifecycle_stage') }}</th>
                    <th>{{ $t('account.fields.revenue') }}</th>
                    <th>{{ $t('common.actions') }}</th>
                  </tr>
                </thead>
                <tbody>
                  <tr v-for="account in accounts" :key="account.id">
                    <td>
                      <input
                        v-model="selectedAccounts"
                        type="checkbox"
                        class="form-check-input"
                        :value="account.id"
                      />
                    </td>
                    <td>
                      <router-link
                        :to="`/admin/accounts/${account.id}`"
                        class="text-decoration-none fw-semibold"
                      >
                        {{ account.name }}
                      </router-link>
                      <div v-if="account.parent_account" class="text-muted small">
                        <i class="ri-building-line me-1"></i>
                        {{ account.parent_account.name }}
                      </div>
                    </td>
                    <td>
                      <span :class="`badge bg-${ACCOUNT_TYPES[account.type].color}`">
                        <i :class="ACCOUNT_TYPES[account.type].icon" class="me-1"></i>
                        {{ $t(ACCOUNT_TYPES[account.type].label) }}
                      </span>
                    </td>
                    <td>{{ account.industry || '-' }}</td>
                    <td>
                      <AccountHealthBadge
                        :score="account.health_score"
                        :status="account.health_status"
                      />
                    </td>
                    <td>
                      <span :class="`badge bg-${LIFECYCLE_STAGES[account.lifecycle_stage].color}`">
                        <i :class="LIFECYCLE_STAGES[account.lifecycle_stage].icon" class="me-1"></i>
                        {{ $t(LIFECYCLE_STAGES[account.lifecycle_stage].label) }}
                      </span>
                    </td>
                    <td>{{ formatCurrency(account.total_revenue || 0) }}</td>
                    <td>
                      <div class="btn-group btn-group-sm">
                        <router-link
                          :to="`/admin/accounts/${account.id}`"
                          class="btn btn-outline-primary"
                          :title="$t('common.view')"
                        >
                          <i class="ri-eye-line"></i>
                        </router-link>
                        <router-link
                          :to="`/admin/accounts/${account.id}/edit`"
                          class="btn btn-outline-secondary"
                          :title="$t('common.edit')"
                        >
                          <i class="ri-edit-line"></i>
                        </router-link>
                        <button
                          @click="deleteAccount(account.id!)"
                          class="btn btn-outline-danger"
                          :title="$t('common.delete')"
                        >
                          <i class="ri-delete-bin-line"></i>
                        </button>
                      </div>
                    </td>
                  </tr>
                </tbody>
              </table>
            </div>

            <!-- Pagination -->
            <div v-if="pagination.last_page > 1" class="d-flex justify-content-between align-items-center mt-3">
              <div class="text-muted small">
                {{ $t('common.showing') }}
                {{ (pagination.current_page - 1) * pagination.per_page + 1 }}
                {{ $t('common.to') }}
                {{ Math.min(pagination.current_page * pagination.per_page, pagination.total) }}
                {{ $t('common.of') }}
                {{ pagination.total }}
                {{ $t('common.results') }}
              </div>
              <nav>
                <ul class="pagination pagination-sm mb-0">
                  <li class="page-item" :class="{ disabled: pagination.current_page === 1 }">
                    <a class="page-link" href="#" @click.prevent="changePage(pagination.current_page - 1)">
                      {{ $t('common.previous') }}
                    </a>
                  </li>
                  <li
                    v-for="page in visiblePages"
                    :key="page"
                    class="page-item"
                    :class="{ active: page === pagination.current_page }"
                  >
                    <a class="page-link" href="#" @click.prevent="changePage(page)">
                      {{ page }}
                    </a>
                  </li>
                  <li class="page-item" :class="{ disabled: pagination.current_page === pagination.last_page }">
                    <a class="page-link" href="#" @click.prevent="changePage(pagination.current_page + 1)">
                      {{ $t('common.next') }}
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
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { useAccounts } from '../composables/useAccounts'
import { ACCOUNT_TYPES, LIFECYCLE_STAGES } from '../configs/accountConfig'
import AccountHealthBadge from '../components/AccountHealthBadge.vue'
import AccountFilters from '../components/AccountFilters.vue'

const {
  accounts,
  loading,
  pagination,
  filters,
  fetchAccounts,
  deleteAccount,
  bulkDelete,
  exportAccounts,
  applyFilters,
  resetFilters,
  changePage
} = useAccounts()

const selectedAccounts = ref<number[]>([])
const selectAll = ref(false)
const bulkAction = ref('')

const visiblePages = computed(() => {
  const pages: number[] = []
  const current = pagination.value.current_page
  const last = pagination.value.last_page
  const delta = 2

  for (let i = Math.max(1, current - delta); i <= Math.min(last, current + delta); i++) {
    pages.push(i)
  }

  return pages
})

const toggleSelectAll = () => {
  if (selectAll.value) {
    selectedAccounts.value = accounts.value.map(a => a.id!).filter(id => id !== undefined)
  } else {
    selectedAccounts.value = []
  }
}

const handleBulkAction = async () => {
  if (!bulkAction.value || selectedAccounts.value.length === 0) return

  switch (bulkAction.value) {
    case 'delete':
      await bulkDelete(selectedAccounts.value)
      selectedAccounts.value = []
      selectAll.value = false
      break
    // Add other bulk actions as needed
  }

  bulkAction.value = ''
}

const formatCurrency = (amount: number): string => {
  return new Intl.NumberFormat('en-US', {
    style: 'currency',
    currency: 'USD',
    minimumFractionDigits: 0
  }).format(amount)
}

onMounted(() => {
  fetchAccounts()
})
</script>

<style scoped>
.table th {
  font-weight: 600;
  background-color: #f8f9fa;
}

.table tbody tr:hover {
  background-color: #f8f9fa;
}
</style>
