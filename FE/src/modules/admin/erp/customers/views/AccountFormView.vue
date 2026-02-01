<template>
  <div class="account-form-view">
    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
      <div>
        <h4 class="mb-1">{{ isEditMode ? $t('account.edit') : $t('account.create') }}</h4>
        <p class="text-muted mb-0">{{ isEditMode ? $t('account.edit_subtitle') : $t('account.create_subtitle') }}</p>
      </div>
      <router-link to="/admin/accounts" class="btn btn-outline-secondary">
        <i class="ri-arrow-left-line me-1"></i>
        {{ $t('common.back') }}
      </router-link>
    </div>

    <!-- Form -->
    <div class="card">
      <div class="card-body">
        <form @submit.prevent="handleSubmit">
          <!-- Basic Information -->
          <h6 class="mb-3">{{ $t('account.basic_info') }}</h6>
          <div class="row g-3 mb-4">
            <div class="col-md-6">
              <label class="form-label">{{ $t('account.fields.name') }} *</label>
              <input
                v-model="formData.name"
                type="text"
                class="form-control"
                :class="{ 'is-invalid': errors.name }"
                required
              />
              <div v-if="errors.name" class="invalid-feedback">{{ errors.name }}</div>
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('account.fields.type') }} *</label>
              <select v-model="formData.type" class="form-select" required>
                <option v-for="type in accountTypes" :key="type.value" :value="type.value">
                  {{ $t(type.label) }}
                </option>
              </select>
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('account.fields.industry') }}</label>
              <select v-model="formData.industry" class="form-select">
                <option value="">{{ $t('common.select') }}</option>
                <option v-for="industry in industries" :key="industry" :value="industry">
                  {{ industry }}
                </option>
              </select>
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('account.fields.lifecycle_stage') }}</label>
              <select v-model="formData.lifecycle_stage" class="form-select">
                <option v-for="stage in lifecycleStages" :key="stage.value" :value="stage.value">
                  {{ $t(stage.label) }}
                </option>
              </select>
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('account.fields.website') }}</label>
              <input v-model="formData.website" type="url" class="form-control" />
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('account.fields.parent_account') }}</label>
              <input v-model="formData.parent_account_id" type="number" class="form-control" />
            </div>

            <div class="col-12">
              <label class="form-label">{{ $t('account.fields.description') }}</label>
              <textarea v-model="formData.description" class="form-control" rows="3"></textarea>
            </div>
          </div>

          <!-- Financial Information -->
          <h6 class="mb-3">{{ $t('account.financial_info') }}</h6>
          <div class="row g-3 mb-4">
            <div class="col-md-4">
              <label class="form-label">{{ $t('account.fields.annual_revenue') }}</label>
              <input v-model.number="formData.annual_revenue" type="number" class="form-control" />
            </div>

            <div class="col-md-4">
              <label class="form-label">{{ $t('account.fields.employee_count') }}</label>
              <input v-model.number="formData.employee_count" type="number" class="form-control" />
            </div>

            <div class="col-md-4">
              <label class="form-label">{{ $t('account.fields.payment_terms') }}</label>
              <select v-model="formData.payment_terms" class="form-select">
                <option value="">{{ $t('common.select') }}</option>
                <option v-for="term in paymentTerms" :key="term" :value="term">
                  {{ term }}
                </option>
              </select>
            </div>
          </div>

          <!-- Address Information -->
          <h6 class="mb-3">{{ $t('account.address_info') }}</h6>
          <div class="row g-3 mb-4">
            <div class="col-md-6">
              <label class="form-label">{{ $t('account.fields.billing_address') }}</label>
              <input v-model="formData.billing_address.street" type="text" class="form-control mb-2" :placeholder="$t('common.street')" />
              <div class="row g-2">
                <div class="col-6">
                  <input v-model="formData.billing_address.city" type="text" class="form-control" :placeholder="$t('common.city')" />
                </div>
                <div class="col-6">
                  <input v-model="formData.billing_address.state" type="text" class="form-control" :placeholder="$t('common.state')" />
                </div>
                <div class="col-6">
                  <input v-model="formData.billing_address.postal_code" type="text" class="form-control" :placeholder="$t('common.postal_code')" />
                </div>
                <div class="col-6">
                  <input v-model="formData.billing_address.country" type="text" class="form-control" :placeholder="$t('common.country')" />
                </div>
              </div>
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('account.fields.shipping_address') }}</label>
              <div class="form-check mb-2">
                <input
                  v-model="sameAsBilling"
                  class="form-check-input"
                  type="checkbox"
                  id="sameAsBilling"
                  @change="copySameAsBilling"
                />
                <label class="form-check-label" for="sameAsBilling">
                  {{ $t('account.same_as_billing') }}
                </label>
              </div>
              <input v-model="formData.shipping_address.street" type="text" class="form-control mb-2" :placeholder="$t('common.street')" :disabled="sameAsBilling" />
              <div class="row g-2">
                <div class="col-6">
                  <input v-model="formData.shipping_address.city" type="text" class="form-control" :placeholder="$t('common.city')" :disabled="sameAsBilling" />
                </div>
                <div class="col-6">
                  <input v-model="formData.shipping_address.state" type="text" class="form-control" :placeholder="$t('common.state')" :disabled="sameAsBilling" />
                </div>
                <div class="col-6">
                  <input v-model="formData.shipping_address.postal_code" type="text" class="form-control" :placeholder="$t('common.postal_code')" :disabled="sameAsBilling" />
                </div>
                <div class="col-6">
                  <input v-model="formData.shipping_address.country" type="text" class="form-control" :placeholder="$t('common.country')" :disabled="sameAsBilling" />
                </div>
              </div>
            </div>
          </div>

          <!-- Actions -->
          <div class="d-flex gap-2">
            <button type="submit" class="btn btn-primary" :disabled="loading">
              <span v-if="loading" class="spinner-border spinner-border-sm me-2"></span>
              <i v-else class="ri-save-line me-1"></i>
              {{ isEditMode ? $t('common.update') : $t('common.create') }}
            </button>
            <router-link to="/admin/accounts" class="btn btn-outline-secondary">
              {{ $t('common.cancel') }}
            </router-link>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useAccounts } from '../composables/useAccounts'
import { ACCOUNT_TYPES, LIFECYCLE_STAGES, INDUSTRIES, PAYMENT_TERMS } from '../configs/accountConfig'
import type { Account } from '../types/account'

const route = useRoute()
const router = useRouter()
const { createAccount, updateAccount, fetchAccountById, loading } = useAccounts()

const isEditMode = computed(() => !!route.params.id)
const accountTypes = Object.values(ACCOUNT_TYPES)
const lifecycleStages = Object.values(LIFECYCLE_STAGES)
const industries = INDUSTRIES
const paymentTerms = PAYMENT_TERMS

const formData = ref<Partial<Account>>({
  name: '',
  type: 'prospect',
  industry: '',
  lifecycle_stage: 'lead',
  website: '',
  description: '',
  annual_revenue: undefined,
  employee_count: undefined,
  payment_terms: '',
  parent_account_id: undefined,
  billing_address: {
    street: '',
    city: '',
    state: '',
    postal_code: '',
    country: ''
  },
  shipping_address: {
    street: '',
    city: '',
    state: '',
    postal_code: '',
    country: ''
  }
})

const errors = ref<Record<string, string>>({})
const sameAsBilling = ref(false)

const copySameAsBilling = () => {
  if (sameAsBilling.value) {
    formData.value.shipping_address = { ...formData.value.billing_address }
  }
}

const handleSubmit = async () => {
  errors.value = {}
  
  // Validation
  if (!formData.value.name) {
    errors.value.name = 'Account name is required'
    return
  }

  if (isEditMode.value) {
    const result = await updateAccount(Number(route.params.id), formData.value)
    if (result) {
      router.push(`/admin/accounts/${result.id}`)
    }
  } else {
    const result = await createAccount(formData.value)
    if (result) {
      router.push(`/admin/accounts/${result.id}`)
    }
  }
}

onMounted(async () => {
  if (isEditMode.value) {
    const account = await fetchAccountById(Number(route.params.id))
    if (account) {
      formData.value = { ...account }
    }
  }
})
</script>
