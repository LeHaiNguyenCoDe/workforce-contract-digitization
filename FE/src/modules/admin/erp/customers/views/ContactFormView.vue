<template>
  <div class="contact-form-view">
    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
      <div>
        <h4 class="mb-1">{{ isEditMode ? $t('contact.edit') : $t('contact.create') }}</h4>
        <p class="text-muted mb-0">{{ isEditMode ? $t('contact.edit_subtitle') : $t('contact.create_subtitle') }}</p>
      </div>
      <router-link to="/admin/contacts" class="btn btn-outline-secondary">
        <i class="ri-arrow-left-line me-1"></i>
        {{ $t('common.back') }}
      </router-link>
    </div>

    <!-- Form -->
    <div class="card">
      <div class="card-body">
        <form @submit.prevent="handleSubmit">
          <!-- Basic Information -->
          <h6 class="mb-3">{{ $t('contact.basic_info') }}</h6>
          <div class="row g-3 mb-4">
            <div class="col-md-6">
              <label class="form-label">{{ $t('contact.fields.first_name') }} *</label>
              <input
                v-model="formData.first_name"
                type="text"
                class="form-control"
                :class="{ 'is-invalid': errors.first_name }"
                required
              />
              <div v-if="errors.first_name" class="invalid-feedback">{{ errors.first_name }}</div>
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('contact.fields.last_name') }} *</label>
              <input
                v-model="formData.last_name"
                type="text"
                class="form-control"
                :class="{ 'is-invalid': errors.last_name }"
                required
              />
              <div v-if="errors.last_name" class="invalid-feedback">{{ errors.last_name }}</div>
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('contact.fields.account') }} *</label>
              <input
                v-model.number="formData.account_id"
                type="number"
                class="form-control"
                :class="{ 'is-invalid': errors.account_id }"
                required
              />
              <div v-if="errors.account_id" class="invalid-feedback">{{ errors.account_id }}</div>
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('contact.fields.title') }}</label>
              <input v-model="formData.title" type="text" class="form-control" />
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('contact.fields.role') }}</label>
              <select v-model="formData.role" class="form-select">
                <option v-for="role in contactRoles" :key="role.value" :value="role.value">
                  {{ $t(role.label) }}
                </option>
              </select>
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('contact.fields.department') }}</label>
              <select v-model="formData.department" class="form-select">
                <option value="">{{ $t('common.select') }}</option>
                <option v-for="dept in departments" :key="dept" :value="dept">
                  {{ dept }}
                </option>
              </select>
            </div>

            <div class="col-md-6">
              <div class="form-check mt-4">
                <input
                  v-model="formData.is_primary"
                  class="form-check-input"
                  type="checkbox"
                  id="isPrimary"
                />
                <label class="form-check-label" for="isPrimary">
                  {{ $t('contact.fields.is_primary') }}
                </label>
              </div>
            </div>
          </div>

          <!-- Contact Information -->
          <h6 class="mb-3">{{ $t('contact.contact_info') }}</h6>
          <div class="row g-3 mb-4">
            <div class="col-md-6">
              <label class="form-label">{{ $t('contact.fields.email') }}</label>
              <input v-model="formData.email" type="email" class="form-control" />
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('contact.fields.phone') }}</label>
              <input v-model="formData.phone" type="tel" class="form-control" />
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('contact.fields.mobile') }}</label>
              <input v-model="formData.mobile" type="tel" class="form-control" />
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('contact.fields.linkedin') }}</label>
              <input v-model="formData.linkedin_url" type="url" class="form-control" />
            </div>
          </div>

          <!-- Communication Preferences -->
          <h6 class="mb-3">{{ $t('contact.fields.communication_preferences') }}</h6>
          <div class="row g-3 mb-4">
            <div class="col-md-12">
              <div class="form-check form-check-inline">
                <input
                  v-model="formData.communication_preferences.email"
                  class="form-check-input"
                  type="checkbox"
                  id="prefEmail"
                />
                <label class="form-check-label" for="prefEmail">
                  <i class="ri-mail-line me-1"></i>
                  {{ $t('contact.comm.email') }}
                </label>
              </div>
              <div class="form-check form-check-inline">
                <input
                  v-model="formData.communication_preferences.phone"
                  class="form-check-input"
                  type="checkbox"
                  id="prefPhone"
                />
                <label class="form-check-label" for="prefPhone">
                  <i class="ri-phone-line me-1"></i>
                  {{ $t('contact.comm.phone') }}
                </label>
              </div>
              <div class="form-check form-check-inline">
                <input
                  v-model="formData.communication_preferences.sms"
                  class="form-check-input"
                  type="checkbox"
                  id="prefSms"
                />
                <label class="form-check-label" for="prefSms">
                  <i class="ri-message-line me-1"></i>
                  {{ $t('contact.comm.sms') }}
                </label>
              </div>
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('contact.preferred_time') }}</label>
              <select v-model="formData.communication_preferences.preferred_time" class="form-select">
                <option value="">{{ $t('common.select') }}</option>
                <option value="morning">{{ $t('contact.time.morning') }}</option>
                <option value="afternoon">{{ $t('contact.time.afternoon') }}</option>
                <option value="evening">{{ $t('contact.time.evening') }}</option>
                <option value="anytime">{{ $t('contact.time.anytime') }}</option>
              </select>
            </div>

            <div class="col-md-6">
              <label class="form-label">{{ $t('contact.timezone') }}</label>
              <input v-model="formData.communication_preferences.timezone" type="text" class="form-control" />
            </div>
          </div>

          <!-- Actions -->
          <div class="d-flex gap-2">
            <button type="submit" class="btn btn-primary" :disabled="loading">
              <span v-if="loading" class="spinner-border spinner-border-sm me-2"></span>
              <i v-else class="ri-save-line me-1"></i>
              {{ isEditMode ? $t('common.update') : $t('common.create') }}
            </button>
            <router-link to="/admin/contacts" class="btn btn-outline-secondary">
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
import { useContacts } from '../composables/useContacts'
import { CONTACT_ROLES, DEPARTMENTS } from '../configs/contactConfig'
import type { Contact } from '../types/contact'

const route = useRoute()
const router = useRouter()
const { createContact, updateContact, fetchContactById, loading } = useContacts()

const isEditMode = computed(() => !!route.params.id)
const contactRoles = Object.values(CONTACT_ROLES)
const departments = DEPARTMENTS

const formData = ref<Partial<Contact>>({
  first_name: '',
  last_name: '',
  account_id: undefined,
  title: '',
  role: 'end_user',
  department: '',
  email: '',
  phone: '',
  mobile: '',
  linkedin_url: '',
  is_primary: false,
  communication_preferences: {
    email: true,
    phone: true,
    sms: false,
    preferred_time: '',
    timezone: ''
  }
})

const errors = ref<Record<string, string>>({})

const handleSubmit = async () => {
  errors.value = {}
  
  // Validation
  if (!formData.value.first_name) {
    errors.value.first_name = 'First name is required'
    return
  }
  if (!formData.value.last_name) {
    errors.value.last_name = 'Last name is required'
    return
  }
  if (!formData.value.account_id) {
    errors.value.account_id = 'Account is required'
    return
  }

  if (isEditMode.value) {
    const result = await updateContact(Number(route.params.id), formData.value)
    if (result) {
      router.push(`/admin/contacts/${result.id}`)
    }
  } else {
    const result = await createContact(formData.value)
    if (result) {
      router.push(`/admin/contacts/${result.id}`)
    }
  }
}

onMounted(async () => {
  if (isEditMode.value) {
    const contact = await fetchContactById(Number(route.params.id))
    if (contact) {
      formData.value = { ...contact }
    }
  }
})
</script>
