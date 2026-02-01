<template>
  <GenericListView 
    :title="$t('menu.admin.marketing.automations')" 
    :category="'crm'"
    :stats="automationStats"
    :columns="automationColumns"
    :data="automationData"
  />
</template>

<script setup lang="ts">
import GenericListView from '../../../components/GenericListView.vue'
import { ref } from 'vue'

const automationStats = ref([
  { label: 'Active Workflows', value: '8', trend: 1 },
  { label: 'Emails Sent', value: '12,500', trend: 25 },
  { label: 'Click Rate', value: '4.5%', trend: 0.2 },
  { label: 'Conversions', value: '150', trend: 5 }
])

const automationColumns = ref([
  { key: 'name', label: 'Workflow Name' },
  { key: 'trigger', label: 'Trigger Event' },
  { key: 'enrolled', label: 'Enrolled' },
  { key: 'status', label: 'Status', type: 'status' },
  { key: 'last_run', label: 'Last Run' }
])

const automationData = ref([
  { id: '1', name: 'Welcome Series', trigger: 'New Signup', enrolled: '1,200', status: 'Active', last_run: '10 mins ago' },
  { id: '2', name: 'Abandoned Cart', trigger: 'Cart Abandoned', enrolled: '450', status: 'Active', last_run: '1 hour ago' },
  { id: '3', name: 'Re-engagement', trigger: 'Inactive 30 days', enrolled: '2,500', status: 'Paused', last_run: '2 days ago' },
  { id: '4', name: 'Post-Purchase', trigger: 'Order Completed', enrolled: '800', status: 'Active', last_run: '5 mins ago' },
  { id: '5', name: 'Birthday Promo', trigger: 'Birthday', enrolled: '50', status: 'Active', last_run: '1 day ago' },
])
</script>
