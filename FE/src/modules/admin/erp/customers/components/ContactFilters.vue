<template>
  <div class="card">
    <div class="card-header">
      <h6 class="mb-0">
        <i class="ri-filter-3-line me-2"></i>
        {{ $t('common.filters') }}
      </h6>
    </div>
    <div class="card-body">
      <div class="row g-3">
        <!-- Search -->
        <div class="col-md-12">
          <label class="form-label">{{ $t('common.search') }}</label>
          <input
            v-model="localFilters.search"
            type="text"
            class="form-control"
            :placeholder="$t('contact.search_placeholder')"
          />
        </div>

        <!-- Contact Role -->
        <div class="col-md-6">
          <label class="form-label">{{ $t('contact.fields.role') }}</label>
          <select v-model="localFilters.role" class="form-select" multiple size="5">
            <option v-for="role in contactRoles" :key="role.value" :value="role.value">
              {{ $t(role.label) }}
            </option>
          </select>
        </div>

        <!-- Department -->
        <div class="col-md-6">
          <label class="form-label">{{ $t('contact.fields.department') }}</label>
          <select v-model="localFilters.department" class="form-select" multiple size="5">
            <option v-for="dept in departments" :key="dept" :value="dept">
              {{ dept }}
            </option>
          </select>
        </div>

        <!-- Primary Contact -->
        <div class="col-md-6">
          <label class="form-label">{{ $t('contact.fields.is_primary') }}</label>
          <select v-model="localFilters.is_primary" class="form-select">
            <option :value="undefined">{{ $t('common.all') }}</option>
            <option :value="true">{{ $t('common.yes') }}</option>
            <option :value="false">{{ $t('common.no') }}</option>
          </select>
        </div>

        <!-- Has Email -->
        <div class="col-md-6">
          <label class="form-label">{{ $t('contact.has_email') }}</label>
          <select v-model="localFilters.has_email" class="form-select">
            <option :value="undefined">{{ $t('common.all') }}</option>
            <option :value="true">{{ $t('common.yes') }}</option>
            <option :value="false">{{ $t('common.no') }}</option>
          </select>
        </div>
      </div>

      <!-- Actions -->
      <div class="mt-3 d-flex gap-2">
        <button @click="apply" class="btn btn-primary flex-grow-1">
          <i class="ri-check-line me-1"></i>
          {{ $t('common.apply_filters') }}
        </button>
        <button @click="reset" class="btn btn-outline-secondary">
          <i class="ri-refresh-line me-1"></i>
          {{ $t('common.reset') }}
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, watch } from 'vue'
import type { ContactFilters } from '../types/contact'
import { CONTACT_ROLES, DEPARTMENTS } from '../configs/contactConfig'

const props = defineProps<{
  modelValue: ContactFilters
}>()

const emit = defineEmits<{
  'update:modelValue': [value: ContactFilters]
  'apply': []
  'reset': []
}>()

const localFilters = ref<ContactFilters>({ ...props.modelValue })

const contactRoles = Object.values(CONTACT_ROLES)
const departments = DEPARTMENTS

watch(() => props.modelValue, (newValue) => {
  localFilters.value = { ...newValue }
}, { deep: true })

const apply = () => {
  emit('update:modelValue', localFilters.value)
  emit('apply')
}

const reset = () => {
  localFilters.value = {
    search: '',
    account_id: undefined,
    role: [],
    is_primary: undefined,
    department: [],
    tags: [],
    has_email: undefined,
    has_phone: undefined
  }
  emit('update:modelValue', localFilters.value)
  emit('reset')
}
</script>
