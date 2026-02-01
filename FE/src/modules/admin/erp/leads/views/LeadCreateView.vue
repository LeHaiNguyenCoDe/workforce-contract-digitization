<template>
  <div class="page-content">
    <div class="container-fluid">
      <!-- Page Header -->
      <div class="row">
        <div class="col-12">
          <div class="page-title-box d-sm-flex align-items-center justify-content-between">
            <h4 class="mb-sm-0">{{ $t('lead.create') }}</h4>
            <div class="page-title-right">
              <ol class="breadcrumb m-0">
                <li class="breadcrumb-item"><router-link to="/admin">{{ $t('menu.admin.dashboard') }}</router-link></li>
                <li class="breadcrumb-item"><router-link to="/admin/leads">{{ $t('lead.title') }}</router-link></li>
                <li class="breadcrumb-item active">{{ $t('lead.create') }}</li>
              </ol>
            </div>
          </div>
        </div>
      </div>

      <!-- Form Card -->
      <div class="row">
        <div class="col-lg-12">
          <div class="card">
            <div class="card-body">
              <LeadForm
                :loading="loading"
                :submit-label="$t('lead.create')"
                @submit="handleCreate"
                @cancel="handleCancel"
              />
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { useLeads } from '../composables/useLeads'
import LeadForm from '../components/LeadForm.vue'
import type { Lead } from '../types/lead'

defineOptions({
  name: 'LeadCreateView'
})

const router = useRouter()
const { createLead, loading } = useLeads()

const handleCreate = async (data: Lead) => {
  const newLead = await createLead(data)
  if (newLead) {
    router.push(`/admin/leads/${newLead.id}`)
  }
}

const handleCancel = () => {
  router.push('/admin/leads')
}
</script>
