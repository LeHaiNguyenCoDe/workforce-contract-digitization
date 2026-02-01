<template>
  <GenericListView 
    :title="$t('menu.admin.employees.timekeeping.benefits')" 
    :category="'hrm'"
    :stats="stats"
    :columns="columns"
    :data="data"
  />
</template>

<script setup lang="ts">
import GenericListView from '../../../components/GenericListView.vue'
import { ref } from 'vue'

const stats = ref([
  { label: 'Enrolled Employees', value: '1,150', trend: 5 },
  { label: 'Total Cost', value: '$45,000', trend: 2 },
  { label: 'New Enrollments', value: '45', trend: 12 },
  { label: 'Pending Approval', value: '8', trend: 0 }
])

const columns = ref([
  { key: 'benefit_name', label: 'Benefit Name' },
  { key: 'provider', label: 'Provider' },
  { key: 'type', label: 'Type' },
  { key: 'cost_per_employee', label: 'Cost/Emp', type: 'currency' },
  { key: 'status', label: 'Status', type: 'status' }
])

const data = ref([
  { id: 1, benefit_name: 'Health Insurance Premium', provider: 'BlueCross', type: 'Health', cost_per_employee: '$450', status: 'Active' },
  { id: 2, benefit_name: 'Gym Membership', provider: 'Gold\'s Gym', type: 'Wellness', cost_per_employee: '$50', status: 'Active' },
  { id: 3, benefit_name: 'Commuter Card', provider: 'City Transit', type: 'Transport', cost_per_employee: '$120', status: 'Active' },
  { id: 4, benefit_name: 'Life Insurance', provider: 'MetLife', type: 'Insurance', cost_per_employee: '$25', status: 'Pending' },
])
</script>
