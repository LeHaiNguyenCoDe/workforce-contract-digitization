<template>
  <div class="page-content">
    <div class="container-fluid">
      <!-- Page Header -->
      <div class="row">
        <div class="col-12">
          <div class="page-title-box d-sm-flex align-items-center justify-content-between">
            <h4 class="mb-sm-0">{{ $t('lead.edit') }}</h4>
            <div class="page-title-right">
              <ol class="breadcrumb m-0">
                <li class="breadcrumb-item"><router-link to="/admin">{{ $t('menu.admin.dashboard') }}</router-link></li>
                <li class="breadcrumb-item"><router-link to="/admin/leads">{{ $t('lead.title') }}</router-link></li>
                <li class="breadcrumb-item active">{{ $t('lead.edit') }}</li>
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

      <!-- Form Card -->
      <div v-else-if="currentLead" class="row">
        <div class="col-lg-12">
          <div class="card">
            <div class="card-body">
              <LeadForm
                :model-value="currentLead"
                :loading="loading"
                :submit-label="$t('common.update')"
                @submit="handleUpdate"
                @cancel="handleCancel"
              />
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
import LeadForm from '../components/LeadForm.vue'
import type { Lead } from '../types/lead'

defineOptions({
  name: 'LeadEditView'
})

const route = useRoute()
const router = useRouter()
const { currentLead, loading, fetchLead, updateLead } = useLeads()

const leadId = Number(route.params.id)

const handleUpdate = async (data: Lead) => {
  const updated = await updateLead(leadId, data)
  if (updated) {
    router.push(`/admin/leads/${leadId}`)
  }
}

const handleCancel = () => {
  router.push(`/admin/leads/${leadId}`)
}

onMounted(async () => {
  await fetchLead(leadId)
})
</script>
