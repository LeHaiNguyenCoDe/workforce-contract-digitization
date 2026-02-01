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
            :placeholder="$t('account.search_placeholder')"
          />
        </div>

        <!-- Account Type -->
        <div class="col-md-6">
          <label class="form-label">{{ $t('account.fields.type') }}</label>
          <select v-model="localFilters.type" class="form-select" multiple size="4">
            <option v-for="type in accountTypes" :key="type.value" :value="type.value">
              {{ $t(type.label) }}
            </option>
          </select>
        </div>

        <!-- Lifecycle Stage -->
        <div class="col-md-6">
          <label class="form-label">{{ $t('account.fields.lifecycle_stage') }}</label>
          <select v-model="localFilters.lifecycle_stage" class="form-select" multiple size="4">
            <option v-for="stage in lifecycleStages" :key="stage.value" :value="stage.value">
              {{ $t(stage.label) }}
            </option>
          </select>
        </div>

        <!-- Health Status -->
        <div class="col-md-6">
          <label class="form-label">{{ $t('account.fields.health_status') }}</label>
          <select v-model="localFilters.health_status" class="form-select" multiple size="3">
            <option v-for="status in healthStatuses" :key="status.value" :value="status.value">
              {{ $t(status.label) }}
            </option>
          </select>
        </div>

        <!-- Industry -->
        <div class="col-md-6">
          <label class="form-label">{{ $t('account.fields.industry') }}</label>
          <select v-model="localFilters.industry" class="form-select" multiple size="3">
            <option v-for="industry in industries" :key="industry" :value="industry">
              {{ industry }}
            </option>
          </select>
        </div>

        <!-- Health Score Range -->
        <div class="col-md-6">
          <label class="form-label">{{ $t('account.health_score_range') }}</label>
          <div class="row g-2">
            <div class="col-6">
              <input
                v-model.number="localFilters.health_score_min"
                type="number"
                class="form-control"
                :placeholder="$t('common.min')"
                min="0"
                max="100"
              />
            </div>
            <div class="col-6">
              <input
                v-model.number="localFilters.health_score_max"
                type="number"
                class="form-control"
                :placeholder="$t('common.max')"
                min="0"
                max="100"
              />
            </div>
          </div>
        </div>

        <!-- Revenue Range -->
        <div class="col-md-6">
          <label class="form-label">{{ $t('account.revenue_range') }}</label>
          <div class="row g-2">
            <div class="col-6">
              <input
                v-model.number="localFilters.revenue_min"
                type="number"
                class="form-control"
                :placeholder="$t('common.min')"
                min="0"
              />
            </div>
            <div class="col-6">
              <input
                v-model.number="localFilters.revenue_max"
                type="number"
                class="form-control"
                :placeholder="$t('common.max')"
                min="0"
              />
            </div>
          </div>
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
import type { AccountFilters } from '../types/account'
import { ACCOUNT_TYPES, LIFECYCLE_STAGES, HEALTH_STATUSES, INDUSTRIES } from '../configs/accountConfig'

const props = defineProps<{
  modelValue: AccountFilters
}>()

const emit = defineEmits<{
  'update:modelValue': [value: AccountFilters]
  'apply': []
  'reset': []
}>()

const localFilters = ref<AccountFilters>({ ...props.modelValue })

const accountTypes = Object.values(ACCOUNT_TYPES)
const lifecycleStages = Object.values(LIFECYCLE_STAGES)
const healthStatuses = Object.values(HEALTH_STATUSES)
const industries = INDUSTRIES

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
    type: [],
    lifecycle_stage: [],
    health_status: [],
    industry: [],
    account_manager_id: undefined,
    health_score_min: undefined,
    health_score_max: undefined,
    tags: []
  }
  emit('update:modelValue', localFilters.value)
  emit('reset')
}
</script>
