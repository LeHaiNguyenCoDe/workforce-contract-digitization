<template>
  <div class="contact-detail-view">
    <!-- Loading State -->
    <div v-if="loading" class="text-center py-5">
      <div class="spinner-border text-primary" role="status">
        <span class="visually-hidden">{{ $t('common.loading') }}</span>
      </div>
    </div>

    <!-- Contact Details -->
    <div v-else-if="currentContact">
      <!-- Header -->
      <div class="d-flex justify-content-between align-items-start mb-4">
        <div>
          <h4 class="mb-1">
            {{ currentContact.first_name }} {{ currentContact.last_name }}
            <span v-if="currentContact.is_primary" class="badge bg-success ms-2">
              <i class="ri-star-fill"></i>
              {{ $t('contact.fields.primary') }}
            </span>
          </h4>
          <div class="d-flex gap-2 align-items-center">
            <ContactRoleBadge :role="currentContact.role" />
            <span v-if="currentContact.title" class="text-muted">{{ currentContact.title }}</span>
          </div>
        </div>
        <div class="d-flex gap-2">
          <router-link :to="`/admin/contacts/${currentContact.id}/edit`" class="btn btn-primary">
            <i class="ri-edit-line me-1"></i>
            {{ $t('common.edit') }}
          </router-link>
          <router-link to="/admin/contacts" class="btn btn-outline-secondary">
            <i class="ri-arrow-left-line me-1"></i>
            {{ $t('common.back') }}
          </router-link>
        </div>
      </div>

      <div class="row">
        <div class="col-md-8">
          <!-- Contact Information -->
          <div class="card mb-3">
            <div class="card-header">
              <h6 class="mb-0">{{ $t('contact.contact_info') }}</h6>
            </div>
            <div class="card-body">
              <div class="row g-3">
                <div class="col-md-6">
                  <label class="text-muted small">{{ $t('contact.fields.email') }}</label>
                  <p class="mb-0">
                    <a v-if="currentContact.email" :href="`mailto:${currentContact.email}`">
                      {{ currentContact.email }}
                    </a>
                    <span v-else>-</span>
                  </p>
                </div>
                <div class="col-md-6">
                  <label class="text-muted small">{{ $t('contact.fields.phone') }}</label>
                  <p class="mb-0">
                    <a v-if="currentContact.phone" :href="`tel:${currentContact.phone}`">
                      {{ currentContact.phone }}
                    </a>
                    <span v-else>-</span>
                  </p>
                </div>
                <div class="col-md-6">
                  <label class="text-muted small">{{ $t('contact.fields.mobile') }}</label>
                  <p class="mb-0">
                    <a v-if="currentContact.mobile" :href="`tel:${currentContact.mobile}`">
                      {{ currentContact.mobile }}
                    </a>
                    <span v-else>-</span>
                  </p>
                </div>
                <div class="col-md-6">
                  <label class="text-muted small">{{ $t('contact.fields.linkedin') }}</label>
                  <p class="mb-0">
                    <a v-if="currentContact.linkedin_url" :href="currentContact.linkedin_url" target="_blank">
                      LinkedIn Profile
                    </a>
                    <span v-else>-</span>
                  </p>
                </div>
                <div class="col-md-6">
                  <label class="text-muted small">{{ $t('contact.fields.department') }}</label>
                  <p class="mb-0">{{ currentContact.department || '-' }}</p>
                </div>
                <div class="col-md-6">
                  <label class="text-muted small">{{ $t('contact.fields.account') }}</label>
                  <p class="mb-0">
                    <router-link v-if="currentContact.account" :to="`/admin/accounts/${currentContact.account_id}`">
                      {{ currentContact.account.name }}
                    </router-link>
                    <span v-else>-</span>
                  </p>
                </div>
              </div>
            </div>
          </div>

          <!-- Communication Preferences -->
          <div class="card mb-3">
            <div class="card-header">
              <h6 class="mb-0">{{ $t('contact.fields.communication_preferences') }}</h6>
            </div>
            <div class="card-body">
              <div class="d-flex gap-3">
                <div v-if="currentContact.communication_preferences?.email" class="badge bg-primary">
                  <i class="ri-mail-line me-1"></i>
                  {{ $t('contact.comm.email') }}
                </div>
                <div v-if="currentContact.communication_preferences?.phone" class="badge bg-success">
                  <i class="ri-phone-line me-1"></i>
                  {{ $t('contact.comm.phone') }}
                </div>
                <div v-if="currentContact.communication_preferences?.sms" class="badge bg-info">
                  <i class="ri-message-line me-1"></i>
                  {{ $t('contact.comm.sms') }}
                </div>
              </div>
              <div v-if="currentContact.communication_preferences?.preferred_time" class="mt-3">
                <label class="text-muted small">{{ $t('contact.preferred_time') }}</label>
                <p class="mb-0">{{ currentContact.communication_preferences.preferred_time }}</p>
              </div>
            </div>
          </div>

          <!-- Activity Timeline -->
          <ActivityTimeline :activities="[]" :loading="false" />
        </div>

        <div class="col-md-4">
          <!-- Quick Stats -->
          <div class="card">
            <div class="card-header">
              <h6 class="mb-0">{{ $t('common.quick_stats') }}</h6>
            </div>
            <div class="card-body">
              <div class="small">
                <div class="d-flex justify-content-between mb-2">
                  <span>{{ $t('common.created') }}</span>
                  <strong>{{ formatDate(currentContact.created_at) }}</strong>
                </div>
                <div class="d-flex justify-content-between mb-2">
                  <span>{{ $t('common.last_updated') }}</span>
                  <strong>{{ formatDate(currentContact.updated_at) }}</strong>
                </div>
                <div v-if="currentContact.last_contacted_at" class="d-flex justify-content-between">
                  <span>{{ $t('contact.last_contacted') }}</span>
                  <strong>{{ formatDate(currentContact.last_contacted_at) }}</strong>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { useContacts } from '../composables/useContacts'
import ContactRoleBadge from '../components/ContactRoleBadge.vue'
import ActivityTimeline from '../../leads/components/ActivityTimeline.vue'

const route = useRoute()
const { currentContact, loading, fetchContactById } = useContacts()

const formatDate = (date?: string): string => {
  if (!date) return '-'
  return new Date(date).toLocaleDateString()
}

onMounted(() => {
  fetchContactById(Number(route.params.id))
})
</script>
