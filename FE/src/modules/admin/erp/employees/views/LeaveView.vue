<template>
  <GenericListView 
    :title="$t('menu.admin.employees.timekeeping.leave')" 
    :category="'hrm'"
    :stats="leaveStats"
    :columns="leaveColumns"
    :data="leaveData"
  />
</template>

<script setup lang="ts">
import GenericListView from '../../../components/GenericListView.vue'
import { ref } from 'vue'

const leaveStats = ref([
  { label: 'Pending Requests', value: '12', trend: 2 },
  { label: 'Approved Today', value: '5', trend: 0 },
  { label: 'On Leave Today', value: '8', trend: 1 },
  { label: 'Annual Leave Bal', value: '45%', trend: -5 }
])

const leaveColumns = ref([
  { key: 'id', label: 'ID' },
  { key: 'employee', label: 'Employee', type: 'user' },
  { key: 'type', label: 'Leave Type' },
  { key: 'dates', label: 'Dates' },
  { key: 'duration', label: 'Duration' },
  { key: 'status', label: 'Status', type: 'status' }
])

const leaveData = ref([
  { id: '#L001', employee: 'John Doe', type: 'Sick Leave', dates: 'Oct 10 - Oct 12', duration: '3 Days', status: 'Pending' },
  { id: '#L002', employee: 'Jane Smith', type: 'Annual Leave', dates: 'Nov 01 - Nov 05', duration: '5 Days', status: 'Approved' },
  { id: '#L003', employee: 'Mike Ross', type: 'Personal', dates: 'Oct 15', duration: '1 Day', status: 'Rejected' },
  { id: '#L004', employee: 'Sarah Connor', type: 'Maternity', dates: 'Dec 01 - Mar 01', duration: '90 Days', status: 'Approved' },
])
</script>
