<template>
  <span :class="`badge bg-${roleConfig.color}`" :title="$t(roleConfig.description)">
    <i :class="roleConfig.icon" class="me-1"></i>
    {{ $t(roleConfig.label) }}
  </span>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import type { ContactRole } from '../types/contact'
import { CONTACT_ROLES } from '../configs/contactConfig'

const props = defineProps<{
  role: ContactRole
}>()

const roleConfig = computed(() => CONTACT_ROLES[props.role])
</script>
