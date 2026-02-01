<template>
  <GenericListView 
    :title="$t('menu.admin.crm.customer_management.segmentation')" 
    :category="'crm'"
    :stats="stats"
    :columns="columns"
    :data="data"
  />
</template>

<script setup lang="ts">
import GenericListView from '../../../components/GenericListView.vue'
import { ref } from 'vue'

const stats = ref([
  { label: 'Total Segments', value: '15', trend: 2 },
  { label: 'Active Customers', value: '1,250', trend: 5 },
  { label: 'Avg Segment Size', value: '85', trend: 0 },
  { label: 'New Segments', value: '3', trend: 1 }
])

const columns = ref([
  { key: 'name', label: 'Segment Name' },
  { key: 'criteria', label: 'Criteria' },
  { key: 'count', label: 'Customers' },
  { key: 'created_at', label: 'Created At', type: 'date' },
  { key: 'status', label: 'Status', type: 'status' }
])

const data = ref([
  { id: 1, name: 'VIP Customers', criteria: 'Spent > $10,000', count: '120', created_at: '2023-01-15', status: 'Active' },
  { id: 2, name: 'New Signups', criteria: 'Joined < 30 days', count: '450', created_at: '2023-09-01', status: 'Active' },
  { id: 3, name: 'At Risk', criteria: 'No login > 90 days', count: '85', created_at: '2023-06-20', status: 'Active' },
  { id: 4, name: 'High Value Leads', criteria: 'Lead Score > 80', count: '60', created_at: '2023-10-01', status: 'Draft' },
])
</script>
