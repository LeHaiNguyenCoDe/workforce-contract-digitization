<template>
  <div class="account-detail-view">
    <!-- Loading State -->
    <div v-if="loading" class="text-center py-5">
      <div class="spinner-border text-primary" role="status">
        <span class="visually-hidden">{{ $t('common.loading') }}</span>
      </div>
    </div>

    <!-- Account Details -->
    <div v-else-if="currentAccount">
      <!-- Header -->
      <div class="d-flex justify-content-between align-items-start mb-4">
        <div>
          <h4 class="mb-1">{{ currentAccount.name }}</h4>
          <div class="d-flex gap-2 align-items-center">
            <span :class="`badge bg-${ACCOUNT_TYPES[currentAccount.type].color}`">
              <i :class="ACCOUNT_TYPES[currentAccount.type].icon" class="me-1"></i>
              {{ $t(ACCOUNT_TYPES[currentAccount.type].label) }}
            </span>
            <span :class="`badge bg-${LIFECYCLE_STAGES[currentAccount.lifecycle_stage].color}`">
              {{ $t(LIFECYCLE_STAGES[currentAccount.lifecycle_stage].label) }}
            </span>
            <AccountHealthBadge
              :score="currentAccount.health_score"
              :status="currentAccount.health_status"
            />
          </div>
        </div>
        <div class="d-flex gap-2">
          <router-link :to="`/admin/accounts/${currentAccount.id}/edit`" class="btn btn-primary">
            <i class="ri-edit-line me-1"></i>
            {{ $t('common.edit') }}
          </router-link>
          <router-link to="/admin/accounts" class="btn btn-outline-secondary">
            <i class="ri-arrow-left-line me-1"></i>
            {{ $t('common.back') }}
          </router-link>
        </div>
      </div>

      <!-- Tabs -->
      <ul class="nav nav-tabs mb-3">
        <li class="nav-item">
          <a class="nav-link" :class="{ active: activeTab === 'overview' }" href="#" @click.prevent="activeTab = 'overview'">
            <i class="ri-information-line me-1"></i>
            {{ $t('common.overview') }}
          </a>
        </li>
        <li class="nav-item">
          <a class="nav-link" :class="{ active: activeTab === 'contacts' }" href="#" @click.prevent="activeTab = 'contacts'">
            <i class="ri-contacts-line me-1"></i>
            {{ $t('contact.title') }}
          </a>
        </li>
        <li class="nav-item">
          <a class="nav-link" :class="{ active: activeTab === 'activities' }" href="#" @click.prevent="activeTab = 'activities'">
            <i class="ri-time-line me-1"></i>
            {{ $t('common.activities') }}
          </a>
        </li>
      </ul>

      <!-- Tab Content -->
      <div class="tab-content">
        <!-- Overview Tab -->
        <div v-if="activeTab === 'overview'">
          <div class="row">
            <div class="col-md-8">
              <div class="card mb-3">
                <div class="card-header">
                  <h6 class="mb-0">{{ $t('account.basic_info') }}</h6>
                </div>
                <div class="card-body">
                  <div class="row g-3">
                    <div class="col-md-6">
                      <label class="text-muted small">{{ $t('account.fields.industry') }}</label>
                      <p class="mb-0">{{ currentAccount.industry || '-' }}</p>
                    </div>
                    <div class="col-md-6">
                      <label class="text-muted small">{{ $t('account.fields.website') }}</label>
                      <p class="mb-0">
                        <a v-if="currentAccount.website" :href="currentAccount.website" target="_blank">
                          {{ currentAccount.website }}
                        </a>
                        <span v-else>-</span>
                      </p>
                    </div>
                    <div class="col-md-6">
                      <label class="text-muted small">{{ $t('account.fields.annual_revenue') }}</label>
                      <p class="mb-0">{{ formatCurrency(currentAccount.annual_revenue || 0) }}</p>
                    </div>
                    <div class="col-md-6">
                      <label class="text-muted small">{{ $t('account.fields.employee_count') }}</label>
                      <p class="mb-0">{{ currentAccount.employee_count || '-' }}</p>
                    </div>
                    <div class="col-12">
                      <label class="text-muted small">{{ $t('account.fields.description') }}</label>
                      <p class="mb-0">{{ currentAccount.description || '-' }}</p>
                    </div>
                  </div>
                </div>
              </div>

              <div class="card">
                <div class="card-header">
                  <h6 class="mb-0">{{ $t('account.address_info') }}</h6>
                </div>
                <div class="card-body">
                  <div class="row">
                    <div class="col-md-6">
                      <label class="text-muted small">{{ $t('account.fields.billing_address') }}</label>
                      <p class="mb-0">{{ formatAddress(currentAccount.billing_address) }}</p>
                    </div>
                    <div class="col-md-6">
                      <label class="text-muted small">{{ $t('account.fields.shipping_address') }}</label>
                      <p class="mb-0">{{ formatAddress(currentAccount.shipping_address) }}</p>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <div class="col-md-4">
              <div class="card mb-3">
                <div class="card-header">
                  <h6 class="mb-0">{{ $t('account.health_details') }}</h6>
                </div>
                <div class="card-body">
                  <div class="text-center mb-3">
                    <h2 class="mb-0">{{ currentAccount.health_score }}</h2>
                    <small class="text-muted">{{ $t('account.fields.health_score') }}</small>
                  </div>
                  <div class="small">
                    <div class="d-flex justify-content-between mb-2">
                      <span>{{ $t('account.total_revenue') }}</span>
                      <strong>{{ formatCurrency(currentAccount.total_revenue || 0) }}</strong>
                    </div>
                    <div class="d-flex justify-content-between mb-2">
                      <span>{{ $t('account.total_opportunities') }}</span>
                      <strong>{{ currentAccount.total_opportunities || 0 }}</strong>
                    </div>
                    <div class="d-flex justify-content-between mb-2">
                      <span>{{ $t('account.total_contracts') }}</span>
                      <strong>{{ currentAccount.total_contracts || 0 }}</strong>
                    </div>
                    <div class="d-flex justify-content-between">
                      <span>{{ $t('account.total_tickets') }}</span>
                      <strong>{{ currentAccount.total_tickets || 0 }}</strong>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Contacts Tab -->
        <div v-if="activeTab === 'contacts'">
          <div class="card">
            <div class="card-body">
              <p class="text-muted">{{ $t('common.coming_soon') }}</p>
            </div>
          </div>
        </div>

        <!-- Activities Tab -->
        <div v-if="activeTab === 'activities'">
          <ActivityTimeline :activities="[]" :loading="false" />
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { useAccounts } from '../composables/useAccounts'
import { ACCOUNT_TYPES, LIFECYCLE_STAGES } from '../configs/accountConfig'
import AccountHealthBadge from '../components/AccountHealthBadge.vue'
import ActivityTimeline from '../../leads/components/ActivityTimeline.vue'
import type { Address } from '../types/account'

const route = useRoute()
const { currentAccount, loading, fetchAccountById } = useAccounts()

const activeTab = ref('overview')

const formatCurrency = (amount: number): string => {
  return new Intl.NumberFormat('en-US', {
    style: 'currency',
    currency: 'USD',
    minimumFractionDigits: 0
  }).format(amount)
}

const formatAddress = (address?: Address): string => {
  if (!address) return '-'
  const parts = [
    address.street,
    address.city,
    address.state,
    address.postal_code,
    address.country
  ].filter(Boolean)
  return parts.length > 0 ? parts.join(', ') : '-'
}

onMounted(() => {
  fetchAccountById(Number(route.params.id))
})
</script>
