<template>
  <span :class="`badge bg-${statusConfig.color}`">
    <i :class="statusConfig.icon" class="me-1"></i>
    {{ $t(statusConfig.label) }}
  </span>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import type { LeadStatus } from '../types/lead'
import { LEAD_STATUSES } from '../configs/leadStatuses'

const props = defineProps<{
  status: LeadStatus
}>()

const statusConfig = computed(() => LEAD_STATUSES[props.status] || {
  value: props.status,
  label: 'lead.status.unknown',
  color: 'secondary',
  icon: 'ri-question-line',
  nextStatuses: []
})
</script>

<style scoped>
.badge {
  font-size: 0.875rem;
  padding: 0.35rem 0.65rem;
  font-weight: 500;
}
</style>
