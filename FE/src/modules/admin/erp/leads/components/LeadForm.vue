<template>
  <div class="lead-form">
    <form @submit.prevent="handleSubmit">
      <!-- Tabs Navigation -->
      <ul class="nav nav-tabs nav-tabs-custom mb-3" role="tablist">
        <li class="nav-item">
          <a
            class="nav-link"
            :class="{ active: activeTab === 'basic' }"
            @click="activeTab = 'basic'"
            role="tab"
          >
            <i class="ri-user-line me-1"></i>
            {{ $t('lead.tabs.basic_info') }}
          </a>
        </li>
        <li class="nav-item">
          <a
            class="nav-link"
            :class="{ active: activeTab === 'company' }"
            @click="activeTab = 'company'"
            role="tab"
          >
            <i class="ri-building-line me-1"></i>
            {{ $t('lead.tabs.company_details') }}
          </a>
        </li>
        <li class="nav-item">
          <a
            class="nav-link"
            :class="{ active: activeTab === 'opportunity' }"
            @click="activeTab = 'opportunity'"
            role="tab"
          >
            <i class="ri-money-dollar-circle-line me-1"></i>
            {{ $t('lead.tabs.opportunity') }}
          </a>
        </li>
        <li class="nav-item">
          <a
            class="nav-link"
            :class="{ active: activeTab === 'assignment' }"
            @click="activeTab = 'assignment'"
            role="tab"
          >
            <i class="ri-user-settings-line me-1"></i>
            {{ $t('lead.tabs.assignment') }}
          </a>
        </li>
      </ul>

      <!-- Tab Content -->
      <div class="tab-content">
        <!-- Basic Information Tab -->
        <div v-show="activeTab === 'basic'" class="tab-pane">
          <div class="row g-3">
            <div class="col-md-6">
              <label class="form-label">{{ $t('lead.fields.contact_name') }} <span class="text-danger">*</span></label>
              <input
                v-model="formData.contact_name"
                type="text"
                class="form-control"
                :class="{ 'is-invalid': errors.contact_name }"
                required
              />
              <div v-if="errors.contact_name" class="invalid-feedback">{{ errors.contact_name }}</div>
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('lead.fields.company_name') }} <span class="text-danger">*</span></label>
              <input
                v-model="formData.company_name"
                type="text"
                class="form-control"
                :class="{ 'is-invalid': errors.company_name }"
                required
              />
              <div v-if="errors.company_name" class="invalid-feedback">{{ errors.company_name }}</div>
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('lead.fields.title') }}</label>
              <input
                v-model="formData.title"
                type="text"
                class="form-control"
                placeholder="e.g. CEO, Marketing Manager"
              />
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('lead.fields.email') }} <span class="text-danger">*</span></label>
              <input
                v-model="formData.email"
                type="email"
                class="form-control"
                :class="{ 'is-invalid': errors.email }"
                required
              />
              <div v-if="errors.email" class="invalid-feedback">{{ errors.email }}</div>
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('lead.fields.phone') }}</label>
              <input
                v-model="formData.phone"
                type="tel"
                class="form-control"
              />
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('lead.fields.mobile') }}</label>
              <input
                v-model="formData.mobile"
                type="tel"
                class="form-control"
              />
            </div>

            <div class="col-md-12">
              <label class="form-label">{{ $t('lead.fields.website') }}</label>
              <input
                v-model="formData.website"
                type="url"
                class="form-control"
                placeholder="https://"
              />
            </div>
          </div>
        </div>

        <!-- Company Details Tab -->
        <div v-show="activeTab === 'company'" class="tab-pane">
          <div class="row g-3">
            <div class="col-md-6">
              <label class="form-label">{{ $t('lead.fields.industry') }}</label>
              <select v-model="formData.industry" class="form-select">
                <option value="">{{ $t('common.select') }}</option>
                <option v-for="industry in INDUSTRIES" :key="industry" :value="industry">
                  {{ industry }}
                </option>
              </select>
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('lead.fields.company_size') }}</label>
              <select v-model="formData.company_size" class="form-select">
                <option value="">{{ $t('common.select') }}</option>
                <option v-for="size in COMPANY_SIZES" :key="size.value" :value="size.value">
                  {{ size.label }}
                </option>
              </select>
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('lead.fields.annual_revenue') }}</label>
              <input
                v-model.number="formData.annual_revenue"
                type="number"
                class="form-control"
                placeholder="USD"
              />
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('lead.fields.number_of_employees') }}</label>
              <input
                v-model.number="formData.number_of_employees"
                type="number"
                class="form-control"
              />
            </div>
          </div>
        </div>

        <!-- Opportunity Details Tab -->
        <div v-show="activeTab === 'opportunity'" class="tab-pane">
          <div class="row g-3">
            <div class="col-md-6">
              <label class="form-label">{{ $t('lead.fields.budget_range') }}</label>
              <input
                v-model="formData.budget_range"
                type="text"
                class="form-control"
                placeholder="e.g. $10,000 - $50,000"
              />
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('lead.fields.timeline') }}</label>
              <select v-model="formData.timeline" class="form-select">
                <option value="">{{ $t('common.select') }}</option>
                <option v-for="timeline in TIMELINES" :key="timeline.value" :value="timeline.value">
                  {{ $t(timeline.label) }}
                </option>
              </select>
            </div>

            <div class="col-md-12">
              <label class="form-label">{{ $t('lead.fields.pain_points') }}</label>
              <textarea
                v-model="painPointsText"
                class="form-control"
                rows="3"
                placeholder="Enter pain points (one per line)"
              ></textarea>
              <small class="text-muted">{{ $t('common.one_per_line') }}</small>
            </div>

            <div class="col-md-12">
              <label class="form-label">{{ $t('lead.fields.requirements') }}</label>
              <textarea
                v-model="formData.requirements"
                class="form-control"
                rows="4"
              ></textarea>
            </div>
          </div>
        </div>

        <!-- Assignment & Tracking Tab -->
        <div v-show="activeTab === 'assignment'" class="tab-pane">
          <div class="row g-3">
            <div class="col-md-6">
              <label class="form-label">{{ $t('lead.fields.source') }}</label>
              <select v-model="formData.source" class="form-select">
                <option v-for="source in LEAD_SOURCES" :key="source.value" :value="source.value">
                  {{ $t(source.label) }}
                </option>
              </select>
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('lead.fields.source_detail') }}</label>
              <input
                v-model="formData.source_detail"
                type="text"
                class="form-control"
                placeholder="e.g. Google Ads, Facebook Campaign"
              />
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('lead.fields.status') }}</label>
              <select v-model="formData.status" class="form-select">
                <option v-for="(config, status) in LEAD_STATUSES" :key="status" :value="status">
                  {{ $t(config.label) }}
                </option>
              </select>
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('lead.fields.assigned_to') }}</label>
              <input
                v-model.number="formData.assigned_to"
                type="number"
                class="form-control"
                placeholder="User ID"
              />
              <small class="text-muted">TODO: Replace with user selector</small>
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('lead.fields.next_follow_up') }}</label>
              <input
                v-model="formData.next_follow_up_date"
                type="date"
                class="form-control"
              />
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('lead.fields.tags') }}</label>
              <input
                v-model="tagsText"
                type="text"
                class="form-control"
                placeholder="tag1, tag2, tag3"
              />
              <small class="text-muted">{{ $t('common.comma_separated') }}</small>
            </div>

            <div class="col-md-12">
              <label class="form-label">{{ $t('lead.fields.notes') }}</label>
              <textarea
                v-model="formData.notes"
                class="form-control"
                rows="4"
              ></textarea>
            </div>
          </div>
        </div>
      </div>

      <!-- Form Actions -->
      <div class="mt-4 d-flex gap-2">
        <button type="submit" class="btn btn-primary" :disabled="loading">
          <span v-if="loading" class="spinner-border spinner-border-sm me-1"></span>
          <i v-else class="ri-save-line me-1"></i>
          {{ submitLabel || $t('common.save') }}
        </button>
        <button type="button" class="btn btn-outline-secondary" @click="handleCancel">
          {{ $t('common.cancel') }}
        </button>
      </div>
    </form>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import type { Lead } from '../types/lead'
import { LEAD_STATUSES, LEAD_SOURCES, COMPANY_SIZES, TIMELINES, INDUSTRIES } from '../configs/leadStatuses'

const props = defineProps<{
  modelValue?: Lead
  loading?: boolean
  submitLabel?: string
}>()

const emit = defineEmits<{
  'update:modelValue': [value: Lead]
  'submit': [value: Lead]
  'cancel': []
}>()

// State
const activeTab = ref('basic')
const errors = ref<Record<string, string>>({})

// Form Data
const formData = ref<Partial<Lead>>({
  contact_name: '',
  company_name: '',
  email: '',
  source: 'manual',
  status: 'new',
  tags: [],
  score: 0,
  ...props.modelValue
})

// Computed for array fields
const painPointsText = computed({
  get: () => formData.value.pain_points?.join('\n') || '',
  set: (value: string) => {
    formData.value.pain_points = value.split('\n').filter(p => p.trim())
  }
})

const tagsText = computed({
  get: () => formData.value.tags?.join(', ') || '',
  set: (value: string) => {
    formData.value.tags = value.split(',').map(t => t.trim()).filter(t => t)
  }
})

// Watch for external changes
watch(() => props.modelValue, (newVal) => {
  if (newVal) {
    formData.value = { ...newVal }
  }
}, { deep: true })

// Validation
const validate = (): boolean => {
  errors.value = {}

  if (!formData.value.contact_name?.trim()) {
    errors.value.contact_name = 'Contact name is required'
  }

  if (!formData.value.company_name?.trim()) {
    errors.value.company_name = 'Company name is required'
  }

  if (!formData.value.email?.trim()) {
    errors.value.email = 'Email is required'
  } else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(formData.value.email)) {
    errors.value.email = 'Email is invalid'
  }

  return Object.keys(errors.value).length === 0
}

// Handlers
const handleSubmit = () => {
  if (validate()) {
    emit('submit', formData.value as Lead)
  } else {
    // Switch to first tab with error
    if (errors.value.contact_name || errors.value.company_name || errors.value.email) {
      activeTab.value = 'basic'
    }
  }
}

const handleCancel = () => {
  emit('cancel')
}
</script>

<style scoped>
.nav-tabs-custom .nav-link {
  cursor: pointer;
}
</style>
