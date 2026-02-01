<template>
  <div class="card">
    <div class="card-header">
      <div class="row align-items-center">
        <div class="col">
          <h5 class="card-title mb-0">{{ $t('lead.filters') }}</h5>
        </div>
        <div class="col-auto">
          <button 
            v-if="hasFilters" 
            class="btn btn-sm btn-outline-secondary"
            @click="resetFilters"
          >
            <i class="ri-refresh-line me-1"></i>
            {{ $t('common.reset') }}
          </button>
        </div>
      </div>
    </div>
    <div class="card-body">
      <div class="row g-3">
        <!-- Search -->
        <div class="col-md-12">
          <input
            v-model="localFilters.search"
            type="text"
            class="form-control"
            :placeholder="$t('lead.search_placeholder')"
          />
        </div>
        
        <!-- Status Filter -->
        <div class="col-md-6">
          <label class="form-label">{{ $t('lead.fields.status') }}</label>
          <select 
            v-model="localFilters.status" 
            class="form-select"
            multiple
          >
            <option 
              v-for="status in LEAD_STATUSES" 
              :key="status.value" 
              :value="status.value"
            >
              {{ $t(status.label) }}
            </option>
          </select>
        </div>
        
        <!-- Source Filter -->
        <div class="col-md-6">
          <label class="form-label">{{ $t('lead.fields.source') }}</label>
          <select 
            v-model="localFilters.source" 
            class="form-select"
            multiple
          >
            <option 
              v-for="source in LEAD_SOURCES" 
              :key="source.value" 
              :value="source.value"
            >
              {{ $t(source.label) }}
            </option>
          </select>
        </div>
        
        <!-- Grade Filter -->
        <div class="col-md-6">
          <label class="form-label">{{ $t('lead.fields.grade') }}</label>
          <select 
            v-model="localFilters.grade" 
            class="form-select"
            multiple
          >
            <option value="A">A - {{ $t('lead.grade.A') }}</option>
            <option value="B">B - {{ $t('lead.grade.B') }}</option>
            <option value="C">C - {{ $t('lead.grade.C') }}</option>
            <option value="D">D - {{ $t('lead.grade.D') }}</option>
          </select>
        </div>
        
        <!-- Score Range -->
        <div class="col-md-6">
          <label class="form-label">{{ $t('lead.score_range') }}</label>
          <div class="row g-2">
            <div class="col-6">
              <input
                v-model.number="localFilters.score_min"
                type="number"
                class="form-control"
                :placeholder="$t('common.min')"
                min="0"
                max="100"
              />
            </div>
            <div class="col-6">
              <input
                v-model.number="localFilters.score_max"
                type="number"
                class="form-control"
                :placeholder="$t('common.max')"
                min="0"
                max="100"
              />
            </div>
          </div>
        </div>
        
        <!-- Apply Button -->
        <div class="col-12">
          <button 
            class="btn btn-primary w-100"
            @click="applyFilters"
          >
            <i class="ri-filter-3-line me-1"></i>
            {{ $t('common.apply_filters') }}
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import type { LeadFilters } from '../types/lead'
import { LEAD_STATUSES, LEAD_SOURCES } from '../configs/leadStatuses'

const props = defineProps<{
  modelValue: LeadFilters
}>()

const emit = defineEmits<{
  'update:modelValue': [value: LeadFilters]
  'apply': []
  'reset': []
}>()

const localFilters = ref<LeadFilters>({ ...props.modelValue })

const hasFilters = computed(() => {
  return !!(
    localFilters.value.search ||
    localFilters.value.status?.length ||
    localFilters.value.source?.length ||
    localFilters.value.grade?.length ||
    localFilters.value.score_min ||
    localFilters.value.score_max
  )
})

const applyFilters = () => {
  emit('update:modelValue', { ...localFilters.value })
  emit('apply')
}

const resetFilters = () => {
  localFilters.value = {
    search: '',
    status: [],
    source: [],
    grade: [],
    score_min: undefined,
    score_max: undefined
  }
  emit('update:modelValue', { ...localFilters.value })
  emit('reset')
}

// Watch for external changes
watch(() => props.modelValue, (newVal) => {
  localFilters.value = { ...newVal }
}, { deep: true })
</script>
