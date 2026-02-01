<template>
  <div class="contact-list-view">
    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
      <div>
        <h4 class="mb-1">{{ $t('contact.title') }}</h4>
        <p class="text-muted mb-0">{{ $t('contact.subtitle') }}</p>
      </div>
      <router-link to="/admin/contacts/create" class="btn btn-primary">
        <i class="ri-add-line me-1"></i>
        {{ $t('contact.create') }}
      </router-link>
    </div>

    <div class="row">
      <!-- Filters Sidebar -->
      <div class="col-lg-3 mb-4">
        <ContactFilters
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
                    :placeholder="$t('contact.search_placeholder')"
                    @keyup.enter="applyFilters(filters)"
                  />
                </div>
              </div>

              <!-- Bulk Actions -->
              <div class="col-md-3">
                <select
                  v-model="bulkAction"
                  class="form-select"
                  :disabled="selectedContacts.length === 0"
                  @change="handleBulkAction"
                >
                  <option value="">{{ $t('common.bulk_actions') }}</option>
                  <option value="assign_role">{{ $t('contact.bulk.assign_role') }}</option>
                  <option value="delete">{{ $t('common.delete') }}</option>
                </select>
              </div>

              <!-- Export -->
              <div class="col-md-3">
                <button @click="exportContacts('csv')" class="btn btn-outline-secondary w-100">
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
            <div v-else-if="contacts.length === 0" class="text-center py-5">
              <i class="ri-inbox-line" style="font-size: 48px; color: #ccc;"></i>
              <p class="text-muted mt-3">{{ $t('contact.no_contacts') }}</p>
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
                    <th>{{ $t('contact.fields.name') }}</th>
                    <th>{{ $t('contact.fields.title') }}</th>
                    <th>{{ $t('contact.fields.account') }}</th>
                    <th>{{ $t('contact.fields.role') }}</th>
                    <th>{{ $t('contact.fields.email') }}</th>
                    <th>{{ $t('contact.fields.phone') }}</th>
                    <th>{{ $t('contact.fields.primary') }}</th>
                    <th>{{ $t('common.actions') }}</th>
                  </tr>
                </thead>
                <tbody>
                  <tr v-for="contact in contacts" :key="contact.id">
                    <td>
                      <input
                        v-model="selectedContacts"
                        type="checkbox"
                        class="form-check-input"
                        :value="contact.id"
                      />
                    </td>
                    <td>
                      <router-link
                        :to="`/admin/contacts/${contact.id}`"
                        class="text-decoration-none fw-semibold"
                      >
                        {{ contact.first_name }} {{ contact.last_name }}
                      </router-link>
                    </td>
                    <td>{{ contact.title || '-' }}</td>
                    <td>
                      <router-link
                        v-if="contact.account"
                        :to="`/admin/accounts/${contact.account_id}`"
                        class="text-decoration-none"
                      >
                        {{ contact.account.name }}
                      </router-link>
                      <span v-else>-</span>
                    </td>
                    <td>
                      <ContactRoleBadge :role="contact.role" />
                    </td>
                    <td>
                      <a v-if="contact.email" :href="`mailto:${contact.email}`" class="text-decoration-none">
                        {{ contact.email }}
                      </a>
                      <span v-else>-</span>
                    </td>
                    <td>
                      <a v-if="contact.phone" :href="`tel:${contact.phone}`" class="text-decoration-none">
                        {{ contact.phone }}
                      </a>
                      <span v-else>-</span>
                    </td>
                    <td>
                      <span v-if="contact.is_primary" class="badge bg-success">
                        <i class="ri-star-fill"></i>
                      </span>
                      <span v-else>-</span>
                    </td>
                    <td>
                      <div class="btn-group btn-group-sm">
                        <router-link
                          :to="`/admin/contacts/${contact.id}`"
                          class="btn btn-outline-primary"
                          :title="$t('common.view')"
                        >
                          <i class="ri-eye-line"></i>
                        </router-link>
                        <router-link
                          :to="`/admin/contacts/${contact.id}/edit`"
                          class="btn btn-outline-secondary"
                          :title="$t('common.edit')"
                        >
                          <i class="ri-edit-line"></i>
                        </router-link>
                        <button
                          @click="deleteContact(contact.id!)"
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
import { useContacts } from '../composables/useContacts'
import ContactRoleBadge from '../components/ContactRoleBadge.vue'
import ContactFilters from '../components/ContactFilters.vue'

const {
  contacts,
  loading,
  pagination,
  filters,
  fetchContacts,
  deleteContact,
  bulkDelete,
  exportContacts,
  applyFilters,
  resetFilters,
  changePage
} = useContacts()

const selectedContacts = ref<number[]>([])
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
    selectedContacts.value = contacts.value.map(c => c.id!).filter(id => id !== undefined)
  } else {
    selectedContacts.value = []
  }
}

const handleBulkAction = async () => {
  if (!bulkAction.value || selectedContacts.value.length === 0) return

  switch (bulkAction.value) {
    case 'delete':
      await bulkDelete(selectedContacts.value)
      selectedContacts.value = []
      selectAll.value = false
      break
    // Add other bulk actions as needed
  }

  bulkAction.value = ''
}

onMounted(() => {
  fetchContacts()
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
