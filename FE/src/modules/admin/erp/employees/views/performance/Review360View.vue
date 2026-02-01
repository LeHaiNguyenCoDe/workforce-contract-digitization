<template>
  <GenericListView 
    :title="$t('menu.admin.employees.performance.review_360')" 
    :category="'hrm'"
    :stats="stats"
    :columns="columns"
    :data="data"
  />
</template>

<script setup lang="ts">
import GenericListView from '../../../../components/GenericListView.vue'
import { ref } from 'vue'

const stats = ref([
  { label: 'Reviews Due', value: '15', trend: 5 },
  { label: 'Completed', value: '85%', trend: 10 },
  { label: 'Avg Rating', value: '4.2/5', trend: 0.1 },
  { label: 'Pending Feedback', value: '45', trend: -2 }
])

const columns = ref([
  { key: 'cycle', label: 'Review Cycle' },
  { key: 'employee', label: 'Employee', type: 'user' },
  { key: 'reviewer', label: 'Reviewer', type: 'user' },
  { key: 'progress', label: 'Progress' },
  { key: 'status', label: 'Status', type: 'status' },
  { key: 'due_date', label: 'Due Date', type: 'date' }
])

const data = ref([
  { id: 1, cycle: 'Q3 2023', employee: 'John Doe', reviewer: 'Mike Ross', progress: '100%', status: 'Completed', due_date: '2023-10-01' },
  { id: 2, cycle: 'Q3 2023', employee: 'Jane Smith', reviewer: 'Sarah Connor', progress: '60%', status: 'In Progress', due_date: '2023-10-15' },
  { id: 3, cycle: 'Annual 2023', employee: 'Alice Brown', reviewer: 'John Doe', progress: '0%', status: 'Not Started', due_date: '2023-11-01' },
  { id: 4, cycle: 'Probation', employee: 'New Hire', reviewer: 'Jane Smith', progress: '30%', status: 'In Progress', due_date: '2023-10-20' },
])
</script>
