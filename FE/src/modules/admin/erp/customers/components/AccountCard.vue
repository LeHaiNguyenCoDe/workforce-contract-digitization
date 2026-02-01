<template>
  <div class="card account-card h-100">
    <div class="card-body">
      <div class="d-flex justify-content-between align-items-start mb-3">
        <div class="flex-grow-1">
          <h5 class="card-title mb-1">
            <router-link :to="`/admin/accounts/${account.id}`" class="text-decoration-none">
              {{ account.name }}
            </router-link>
          </h5>
          <div class="text-muted small">
            <span class="badge bg-{{ typeConfig.color }} me-2">
              <i :class="typeConfig.icon" class="me-1"></i>
              {{ $t(typeConfig.label) }}
            </span>
            <span v-if="account.industry" class="me-2">
              <i class="ri-building-line me-1"></i>{{ account.industry }}
            </span>
          </div>
        </div>
        <AccountHealthBadge 
          :score="account.health_score" 
          :status="account.health_status"
        />
      </div>

      <div class="account-details">
        <!-- Lifecycle Stage -->
        <div class="mb-2">
          <span class="badge bg-{{ stageConfig.color }}">
            <i :class="stageConfig.icon" class="me-1"></i>
            {{ $t(stageConfig.label) }}
          </span>
        </div>

        <!-- Primary Contact -->
        <div v-if="primaryContact" class="mb-2 text-muted small">
          <i class="ri-user-line me-1"></i>
          <strong>{{ $t('account.primary_contact') }}:</strong>
          {{ primaryContact }}
        </div>

        <!-- Revenue -->
        <div v-if="account.total_revenue" class="mb-2 text-muted small">
          <i class="ri-money-dollar-circle-line me-1"></i>
          <strong>{{ $t('account.revenue') }}:</strong>
          {{ formatCurrency(account.total_revenue) }}
        </div>

        <!-- Account Manager -->
        <div v-if="account.account_manager" class="mb-2 text-muted small">
          <i class="ri-user-star-line me-1"></i>
          <strong>{{ $t('account.manager') }}:</strong>
          {{ account.account_manager.name || 'N/A' }}
        </div>
      </div>

      <!-- Actions -->
      <div class="mt-3 d-flex gap-2">
        <router-link 
          :to="`/admin/accounts/${account.id}`" 
          class="btn btn-sm btn-outline-primary flex-grow-1"
        >
          <i class="ri-eye-line me-1"></i>
          {{ $t('common.view') }}
        </router-link>
        <router-link 
          :to="`/admin/accounts/${account.id}/edit`" 
          class="btn btn-sm btn-outline-secondary"
        >
          <i class="ri-edit-line"></i>
        </router-link>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import type { Account } from '../types/account'
import { ACCOUNT_TYPES, LIFECYCLE_STAGES } from '../configs/accountConfig'
import AccountHealthBadge from './AccountHealthBadge.vue'

const props = defineProps<{
  account: Account
}>()

const typeConfig = computed(() => ACCOUNT_TYPES[props.account.type])
const stageConfig = computed(() => LIFECYCLE_STAGES[props.account.lifecycle_stage])

const primaryContact = computed(() => {
  // This would come from the account's contacts array
  // For now, just return a placeholder
  return props.account.custom_fields?.primary_contact_name || null
})

const formatCurrency = (amount: number): string => {
  return new Intl.NumberFormat('en-US', {
    style: 'currency',
    currency: 'USD'
  }).format(amount)
}
</script>

<style scoped>
.account-card {
  transition: all 0.3s ease;
  border: 1px solid #e0e0e0;
}

.account-card:hover {
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
  transform: translateY(-2px);
}

.card-title a {
  color: inherit;
  font-weight: 600;
}

.card-title a:hover {
  color: var(--bs-primary);
}
</style>
