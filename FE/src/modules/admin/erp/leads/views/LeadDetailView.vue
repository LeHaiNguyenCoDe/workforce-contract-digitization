<template>
  <div class="page-content">
    <div class="container-fluid">
      <!-- Page Header -->
      <div class="row">
        <div class="col-12">
          <div class="page-title-box d-sm-flex align-items-center justify-content-between">
            <h4 class="mb-sm-0">{{ $t('lead.detail') }}</h4>
            <div class="page-title-right">
              <ol class="breadcrumb m-0">
                <li class="breadcrumb-item"><router-link to="/admin">{{ $t('menu.admin.dashboard') }}</router-link></li>
                <li class="breadcrumb-item"><router-link to="/admin/leads">{{ $t('lead.title') }}</router-link></li>
                <li class="breadcrumb-item active">{{ currentLead?.contact_name }}</li>
              </ol>
            </div>
          </div>
        </div>
      </div>

      <!-- Loading State -->
      <div v-if="loading && !currentLead" class="text-center py-5">
        <div class="spinner-border text-primary" role="status">
          <span class="visually-hidden">Loading...</span>
        </div>
      </div>

      <!-- Lead Details -->
      <div v-else-if="currentLead" class="row">
        <!-- Left Column - Main Info -->
        <div class="col-lg-8">
          <!-- Lead Header Card -->
          <div class="card">
            <div class="card-body">
              <div class="d-flex align-items-start justify-content-between">
                <div>
                  <h4 class="mb-1">{{ currentLead.contact_name }}</h4>
                  <p class="text-muted mb-2">{{ currentLead.title }} at {{ currentLead.company_name }}</p>
                  <div class="d-flex gap-2 align-items-center">
                    <LeadStatusBadge :status="currentLead.status" />
                    <span :class="`badge bg-${getGradeColor(currentLead.grade!)}`">
                      Grade {{ currentLead.grade }}
                    </span>
                  </div>
                </div>
                <div class="d-flex gap-2">
                  <router-link :to="`/admin/leads/${currentLead.id}/edit`" class="btn btn-primary">
                    <i class="ri-edit-line me-1"></i>
                    {{ $t('common.edit') }}
                  </router-link>
                  <button class="btn btn-outline-danger" @click="handleDelete">
                    <i class="ri-delete-bin-line me-1"></i>
                    {{ $t('common.delete') }}
                  </button>
                </div>
              </div>
            </div>
          </div>

          <!-- Contact Information -->
          <div class="card">
            <div class="card-header">
              <h5 class="card-title mb-0">{{ $t('lead.tabs.basic_info') }}</h5>
            </div>
            <div class="card-body">
              <div class="row g-3">
                <div class="col-md-6">
                  <label class="text-muted small">{{ $t('lead.fields.email') }}</label>
                  <p class="mb-0">
                    <a :href="`mailto:${currentLead.email}`" class="text-primary">
                      {{ currentLead.email }}
                    </a>
                  </p>
                </div>
                <div class="col-md-6">
                  <label class="text-muted small">{{ $t('lead.fields.phone') }}</label>
                  <p class="mb-0">{{ currentLead.phone || '-' }}</p>
                </div>
                <div class="col-md-6">
                  <label class="text-muted small">{{ $t('lead.fields.mobile') }}</label>
                  <p class="mb-0">{{ currentLead.mobile || '-' }}</p>
                </div>
                <div class="col-md-6">
                  <label class="text-muted small">{{ $t('lead.fields.website') }}</label>
                  <p class="mb-0">
                    <a v-if="currentLead.website" :href="currentLead.website" target="_blank" class="text-primary">
                      {{ currentLead.website }}
                    </a>
                    <span v-else>-</span>
                  </p>
                </div>
              </div>
            </div>
          </div>

          <!-- Company Details -->
          <div class="card">
            <div class="card-header">
              <h5 class="card-title mb-0">{{ $t('lead.tabs.company_details') }}</h5>
            </div>
            <div class="card-body">
              <div class="row g-3">
                <div class="col-md-6">
                  <label class="text-muted small">{{ $t('lead.fields.industry') }}</label>
                  <p class="mb-0">{{ currentLead.industry || '-' }}</p>
                </div>
                <div class="col-md-6">
                  <label class="text-muted small">{{ $t('lead.fields.company_size') }}</label>
                  <p class="mb-0">{{ currentLead.company_size || '-' }}</p>
                </div>
                <div class="col-md-6">
                  <label class="text-muted small">{{ $t('lead.fields.annual_revenue') }}</label>
                  <p class="mb-0">{{ formatCurrency(currentLead.annual_revenue) }}</p>
                </div>
                <div class="col-md-6">
                  <label class="text-muted small">{{ $t('lead.fields.number_of_employees') }}</label>
                  <p class="mb-0">{{ currentLead.number_of_employees || '-' }}</p>
                </div>
              </div>
            </div>
          </div>

          <!-- Opportunity Details -->
          <div class="card">
            <div class="card-header">
              <h5 class="card-title mb-0">{{ $t('lead.tabs.opportunity') }}</h5>
            </div>
            <div class="card-body">
              <div class="row g-3">
                <div class="col-md-6">
                  <label class="text-muted small">{{ $t('lead.fields.budget_range') }}</label>
                  <p class="mb-0">{{ currentLead.budget_range || '-' }}</p>
                </div>
                <div class="col-md-6">
                  <label class="text-muted small">{{ $t('lead.fields.timeline') }}</label>
                  <p class="mb-0">
                    {{ currentLead.timeline ? $t(`lead.timeline.${currentLead.timeline}`) : '-' }}
                  </p>
                </div>
                <div class="col-md-12">
                  <label class="text-muted small">{{ $t('lead.fields.pain_points') }}</label>
                  <ul v-if="currentLead.pain_points?.length" class="mb-0">
                    <li v-for="(point, index) in currentLead.pain_points" :key="index">{{ point }}</li>
                  </ul>
                  <p v-else class="mb-0">-</p>
                </div>
                <div class="col-md-12">
                  <label class="text-muted small">{{ $t('lead.fields.requirements') }}</label>
                  <p class="mb-0">{{ currentLead.requirements || '-' }}</p>
                </div>
              </div>
            </div>
          </div>

          <!-- Notes -->
          <div v-if="currentLead.notes" class="card">
            <div class="card-header">
              <h5 class="card-title mb-0">{{ $t('lead.tabs.notes') }}</h5>
            </div>
            <div class="card-body">
              <p class="mb-0">{{ currentLead.notes }}</p>
            </div>
          </div>
        </div>

        <!-- Right Column - Score & Meta -->
        <div class="col-lg-4">
          <!-- Lead Score Card -->
          <LeadScoreCard
            :score="currentLead.score"
            :grade="currentLead.grade!"
            :breakdown="currentLead.score_breakdown"
          />

          <!-- Source & Assignment -->
          <div class="card">
            <div class="card-header">
              <h5 class="card-title mb-0">{{ $t('lead.tabs.assignment') }}</h5>
            </div>
            <div class="card-body">
              <div class="mb-3">
                <label class="text-muted small">{{ $t('lead.fields.source') }}</label>
                <p class="mb-0">
                  <span class="badge bg-light text-dark">
                    {{ $t(`lead.source.${currentLead.source}`) }}
                  </span>
                </p>
                <small v-if="currentLead.source_detail" class="text-muted">
                  {{ currentLead.source_detail }}
                </small>
              </div>
              
              <div class="mb-3">
                <label class="text-muted small">{{ $t('lead.fields.assigned_to') }}</label>
                <p class="mb-0">
                  <span v-if="currentLead.assigned_to">User #{{ currentLead.assigned_to }}</span>
                  <span v-else class="text-muted">{{ $t('common.unassigned') }}</span>
                </p>
              </div>

              <div class="mb-3">
                <label class="text-muted small">{{ $t('lead.fields.next_follow_up') }}</label>
                <p class="mb-0">{{ formatDate(currentLead.next_follow_up_date) }}</p>
              </div>

              <div v-if="currentLead.tags?.length">
                <label class="text-muted small">{{ $t('lead.fields.tags') }}</label>
                <div class="d-flex flex-wrap gap-1">
                  <span
                    v-for="tag in currentLead.tags"
                    :key="tag"
                    class="badge bg-secondary"
                  >
                    {{ tag }}
                  </span>
                </div>
              </div>
            </div>
          </div>

          <!-- Metadata -->
          <div class="card">
            <div class="card-header">
              <h5 class="card-title mb-0">{{ $t('common.metadata') }}</h5>
            </div>
            <div class="card-body">
              <div class="mb-2">
                <label class="text-muted small">{{ $t('common.created_at') }}</label>
                <p class="mb-0">{{ formatDate(currentLead.created_at) }}</p>
              </div>
              <div class="mb-2">
                <label class="text-muted small">{{ $t('common.updated_at') }}</label>
                <p class="mb-0">{{ formatDate(currentLead.updated_at) }}</p>
              </div>
              <div v-if="currentLead.first_contact_date" class="mb-2">
                <label class="text-muted small">{{ $t('lead.first_contact') }}</label>
                <p class="mb-0">{{ formatDate(currentLead.first_contact_date) }}</p>
              </div>
              <div v-if="currentLead.conversion_date" class="mb-2">
                <label class="text-muted small">{{ $t('lead.conversion_date') }}</label>
                <p class="mb-0">{{ formatDate(currentLead.conversion_date) }}</p>
              </div>
            </div>
          </div>

          <!-- Actions -->
          <div class="card">
            <div class="card-header">
              <h5 class="card-title mb-0">{{ $t('common.actions') }}</h5>
            </div>
            <div class="card-body">
              <div class="d-grid gap-2">
                <button class="btn btn-success" @click="handleConvert">
                  <i class="ri-refresh-line me-1"></i>
                  {{ $t('lead.convert') }}
                </button>
                <button class="btn btn-outline-primary" @click="handleAssign">
                  <i class="ri-user-add-line me-1"></i>
                  {{ $t('lead.assign') }}
                </button>
                <button class="btn btn-outline-secondary" @click="handleRecalculateScore">
                  <i class="ri-calculator-line me-1"></i>
                  {{ $t('lead.recalculate_score') }}
                </button>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Error State -->
      <div v-else class="text-center py-5">
        <i class="ri-error-warning-line display-4 text-danger"></i>
        <h5 class="mt-3">{{ $t('common.not_found') }}</h5>
        <router-link to="/admin/leads" class="btn btn-primary mt-3">
          {{ $t('common.back_to_list') }}
        </router-link>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useLeads } from '../composables/useLeads'
import { LEAD_GRADES } from '../configs/leadStatuses'
import LeadStatusBadge from '../components/LeadStatusBadge.vue'
import LeadScoreCard from '../components/LeadScoreCard.vue'

defineOptions({
  name: 'LeadDetailView'
})

const route = useRoute()
const router = useRouter()
const {
  currentLead,
  loading,
  fetchLead,
  deleteLead: deleteLeadAction,
  assignLead,
  recalculateScore
} = useLeads()

const leadId = Number(route.params.id)

const getGradeColor = (grade: string) => {
  return LEAD_GRADES[grade as keyof typeof LEAD_GRADES]?.color || 'secondary'
}

const formatDate = (date?: string) => {
  if (!date) return '-'
  return new Date(date).toLocaleDateString()
}

const formatCurrency = (amount?: number) => {
  if (!amount) return '-'
  return new Intl.NumberFormat('en-US', {
    style: 'currency',
    currency: 'USD'
  }).format(amount)
}

const handleDelete = async () => {
  const success = await deleteLeadAction(leadId)
  if (success) {
    router.push('/admin/leads')
  }
}

const handleConvert = () => {
  // TODO: Show conversion modal
  console.log('Convert lead to contact/opportunity')
}

const handleAssign = async () => {
  // TODO: Show user selector modal
  const userId = 1 // Placeholder
  await assignLead(leadId, userId)
  await fetchLead(leadId)
}

const handleRecalculateScore = async () => {
  await recalculateScore(leadId)
  await fetchLead(leadId)
}

onMounted(async () => {
  await fetchLead(leadId)
})
</script>
