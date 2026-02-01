<template>
  <span :class="`badge bg-${healthConfig.color}`">
    <i :class="healthConfig.icon" class="me-1"></i>
    {{ score }}
    <span class="ms-1">{{ $t(healthConfig.label) }}</span>
  </span>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import type { AccountHealthStatus } from '../types/account'
import { HEALTH_STATUSES } from '../configs/accountConfig'

const props = defineProps<{
  score: number
  status?: AccountHealthStatus
}>()

const healthStatus = computed((): AccountHealthStatus => {
  if (props.status) return props.status
  
  // Auto-determine status from score
  if (props.score >= 70) return 'healthy'
  if (props.score >= 40) return 'at_risk'
  return 'critical'
})

const healthConfig = computed(() => HEALTH_STATUSES[healthStatus.value])
</script>
