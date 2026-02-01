<template>
  <div v-if="show" class="modal fade show d-block" tabindex="-1">
    <div class="modal-dialog modal-lg">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title">
            <i class="ri-exchange-line me-2"></i>
            {{ $t('lead.convert_lead') }}
          </h5>
          <button @click="close" type="button" class="btn-close"></button>
        </div>
        <div class="modal-body">
          <!-- Lead Info -->
          <div class="alert alert-info">
            <strong>{{ $t('lead.converting') }}:</strong> {{ lead?.company_name || lead?.name }}
            <br />
            <small>{{ lead?.email }} • {{ lead?.phone }}</small>
          </div>

          <!-- Conversion Options -->
          <div class="mb-4">
            <h6 class="mb-3">{{ $t('lead.conversion_options') }}</h6>
            
            <div class="form-check mb-2">
              <input
                v-model="conversionData.create_account"
                class="form-check-input"
                type="checkbox"
                id="createAccount"
              />
              <label class="form-check-label" for="createAccount">
                <i class="ri-building-line me-1"></i>
                {{ $t('lead.create_account') }}
              </label>
            </div>

            <div class="form-check mb-2">
              <input
                v-model="conversionData.create_contact"
                class="form-check-input"
                type="checkbox"
                id="createContact"
              />
              <label class="form-check-label" for="createContact">
                <i class="ri-user-line me-1"></i>
                {{ $t('lead.create_contact') }}
              </label>
            </div>

            <div class="form-check mb-2">
              <input
                v-model="conversionData.create_opportunity"
                class="form-check-input"
                type="checkbox"
                id="createOpportunity"
              />
              <label class="form-check-label" for="createOpportunity">
                <i class="ri-money-dollar-circle-line me-1"></i>
                {{ $t('lead.create_opportunity') }}
              </label>
            </div>
          </div>

          <!-- Account Details (if creating account) -->
          <div v-if="conversionData.create_account" class="mb-4">
            <h6 class="mb-3">{{ $t('account.details') }}</h6>
            <div class="row g-3">
              <div class="col-md-6">
                <label class="form-label">{{ $t('account.fields.name') }} *</label>
                <input
                  v-model="conversionData.account_name"
                  type="text"
                  class="form-control"
                  :placeholder="lead?.company_name || ''"
                />
              </div>
              <div class="col-md-6">
                <label class="form-label">{{ $t('account.fields.type') }}</label>
                <select v-model="conversionData.account_type" class="form-select">
                  <option value="prospect">{{ $t('account.type.prospect') }}</option>
                  <option value="customer">{{ $t('account.type.customer') }}</option>
                  <option value="partner">{{ $t('account.type.partner') }}</option>
                </select>
              </div>
              <div class="col-md-6">
                <label class="form-label">{{ $t('account.fields.industry') }}</label>
                <input
                  v-model="conversionData.account_industry"
                  type="text"
                  class="form-control"
                  :placeholder="lead?.industry || ''"
                />
              </div>
              <div class="col-md-6">
                <label class="form-label">{{ $t('account.fields.website') }}</label>
                <input
                  v-model="conversionData.account_website"
                  type="url"
                  class="form-control"
                />
              </div>
            </div>
          </div>

          <!-- Contact Details (if creating contact) -->
          <div v-if="conversionData.create_contact" class="mb-4">
            <h6 class="mb-3">{{ $t('contact.details') }}</h6>
            <div class="row g-3">
              <div class="col-md-6">
                <label class="form-label">{{ $t('contact.fields.first_name') }} *</label>
                <input
                  v-model="conversionData.contact_first_name"
                  type="text"
                  class="form-control"
                />
              </div>
              <div class="col-md-6">
                <label class="form-label">{{ $t('contact.fields.last_name') }} *</label>
                <input
                  v-model="conversionData.contact_last_name"
                  type="text"
                  class="form-control"
                />
              </div>
              <div class="col-md-6">
                <label class="form-label">{{ $t('contact.fields.email') }}</label>
                <input
                  v-model="conversionData.contact_email"
                  type="email"
                  class="form-control"
                  :placeholder="lead?.email || ''"
                />
              </div>
              <div class="col-md-6">
                <label class="form-label">{{ $t('contact.fields.phone') }}</label>
                <input
                  v-model="conversionData.contact_phone"
                  type="tel"
                  class="form-control"
                  :placeholder="lead?.phone || ''"
                />
              </div>
              <div class="col-md-6">
                <label class="form-label">{{ $t('contact.fields.title') }}</label>
                <input
                  v-model="conversionData.contact_title"
                  type="text"
                  class="form-control"
                  :placeholder="lead?.title || ''"
                />
              </div>
              <div class="col-md-6">
                <label class="form-label">{{ $t('contact.fields.role') }}</label>
                <select v-model="conversionData.contact_role" class="form-select">
                  <option value="decision_maker">{{ $t('contact.role.decision_maker') }}</option>
                  <option value="influencer">{{ $t('contact.role.influencer') }}</option>
                  <option value="end_user">{{ $t('contact.role.end_user') }}</option>
                  <option value="champion">{{ $t('contact.role.champion') }}</option>
                </select>
              </div>
            </div>
          </div>

          <!-- Opportunity Details (if creating opportunity) -->
          <div v-if="conversionData.create_opportunity" class="mb-4">
            <h6 class="mb-3">{{ $t('opportunity.details') }}</h6>
            <div class="row g-3">
              <div class="col-md-6">
                <label class="form-label">{{ $t('opportunity.fields.name') }} *</label>
                <input
                  v-model="conversionData.opportunity_name"
                  type="text"
                  class="form-control"
                />
              </div>
              <div class="col-md-6">
                <label class="form-label">{{ $t('opportunity.fields.amount') }}</label>
                <input
                  v-model.number="conversionData.opportunity_amount"
                  type="number"
                  class="form-control"
                  :placeholder="lead?.estimated_value?.toString() || ''"
                />
              </div>
              <div class="col-md-6">
                <label class="form-label">{{ $t('opportunity.fields.close_date') }}</label>
                <input
                  v-model="conversionData.opportunity_close_date"
                  type="date"
                  class="form-control"
                />
              </div>
              <div class="col-md-6">
                <label class="form-label">{{ $t('opportunity.fields.stage') }}</label>
                <select v-model="conversionData.opportunity_stage" class="form-select">
                  <option value="qualification">{{ $t('opportunity.stage.qualification') }}</option>
                  <option value="proposal">{{ $t('opportunity.stage.proposal') }}</option>
                  <option value="negotiation">{{ $t('opportunity.stage.negotiation') }}</option>
                </select>
              </div>
            </div>
          </div>

          <!-- Lead Status After Conversion -->
          <div class="mb-3">
            <label class="form-label">{{ $t('lead.status_after_conversion') }}</label>
            <select v-model="conversionData.lead_status" class="form-select">
              <option value="converted">{{ $t('lead.status.converted') }}</option>
              <option value="qualified">{{ $t('lead.status.qualified') }}</option>
            </select>
          </div>
        </div>
        <div class="modal-footer">
          <button @click="close" type="button" class="btn btn-secondary">
            {{ $t('common.cancel') }}
          </button>
          <button @click="convert" type="button" class="btn btn-primary" :disabled="!isValid || converting">
            <span v-if="converting" class="spinner-border spinner-border-sm me-2"></span>
            <i v-else class="ri-exchange-line me-1"></i>
            {{ $t('lead.convert') }}
          </button>
        </div>
      </div>
    </div>
  </div>
  <div v-if="show" class="modal-backdrop fade show"></div>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import { useI18n } from 'vue-i18n'
import type { Lead } from '../types/lead'

const props = defineProps<{
  show: boolean
  lead: Lead | null
}>()

const emit = defineEmits<{
  'close': []
  'convert': [data: any]
}>()

const { t } = useI18n()

const converting = ref(false)
const conversionData = ref({
  create_account: true,
  create_contact: true,
  create_opportunity: false,
  
  // Account fields
  account_name: '',
  account_type: 'prospect',
  account_industry: '',
  account_website: '',
  
  // Contact fields
  contact_first_name: '',
  contact_last_name: '',
  contact_email: '',
  contact_phone: '',
  contact_title: '',
  contact_role: 'decision_maker',
  
  // Opportunity fields
  opportunity_name: '',
  opportunity_amount: 0,
  opportunity_close_date: '',
  opportunity_stage: 'qualification',
  
  // Lead status
  lead_status: 'converted'
})

const isValid = computed(() => {
  if (conversionData.value.create_account && !conversionData.value.account_name) {
    return false
  }
  if (conversionData.value.create_contact && (!conversionData.value.contact_first_name || !conversionData.value.contact_last_name)) {
    return false
  }
  if (conversionData.value.create_opportunity && !conversionData.value.opportunity_name) {
    return false
  }
  return true
})

watch(() => props.lead, (newLead) => {
  if (newLead) {
    // Pre-fill data from lead
    conversionData.value.account_name = newLead.company_name || ''
    conversionData.value.account_industry = newLead.industry || ''
    
    const nameParts = (newLead.name || '').split(' ')
    conversionData.value.contact_first_name = nameParts[0] || ''
    conversionData.value.contact_last_name = nameParts.slice(1).join(' ') || ''
    conversionData.value.contact_email = newLead.email || ''
    conversionData.value.contact_phone = newLead.phone || ''
    conversionData.value.contact_title = newLead.title || ''
    
    conversionData.value.opportunity_name = `${newLead.company_name || newLead.name} - Opportunity`
    conversionData.value.opportunity_amount = newLead.estimated_value || 0
  }
})

const close = () => {
  emit('close')
}

const convert = async () => {
  if (!isValid.value) return
  
  converting.value = true
  try {
    emit('convert', {
      lead_id: props.lead?.id,
      ...conversionData.value
    })
  } finally {
    converting.value = false
  }
}
</script>

<style scoped>
.modal.show {
  background: rgba(0, 0, 0, 0.5);
}

.modal-backdrop {
  z-index: 1040;
}

.modal {
  z-index: 1050;
}
</style>
