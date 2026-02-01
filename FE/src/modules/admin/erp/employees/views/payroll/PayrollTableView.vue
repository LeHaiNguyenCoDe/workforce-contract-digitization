<template>
  <GenericListView 
    :title="$t('menu.admin.employees.payroll.table')" 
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
  { label: 'Total Payroll', value: '$2.5M', trend: 1.5 },
  { label: 'Employees Paid', value: '1,245', trend: 0.5 },
  { label: 'Pending Processing', value: '5', trend: -10 },
  { label: 'Avg Net Salary', value: '$2,800', trend: 2 }
])

const columns = ref([
  { key: 'employee', label: 'Employee', type: 'user' },
  { key: 'basic_salary', label: 'Basic Salary', type: 'currency' },
  { key: 'allowances', label: 'Allowances', type: 'currency' },
  { key: 'deductions', label: 'Deductions', type: 'currency' },
  { key: 'net_pay', label: 'Net Pay', type: 'currency' },
  { key: 'status', label: 'Status', type: 'status' }
])

const data = ref([
  { id: 1, employee: 'John Doe', basic_salary: '$3,000', allowances: '$500', deductions: '$300', net_pay: '$3,200', status: 'Processed' },
  { id: 2, employee: 'Jane Smith', basic_salary: '$4,500', allowances: '$800', deductions: '$600', net_pay: '$4,700', status: 'Processed' },
  { id: 3, employee: 'Mike Ross', basic_salary: '$2,500', allowances: '$200', deductions: '$150', net_pay: '$2,550', status: 'Pending' },
  { id: 4, employee: 'Sarah Connor', basic_salary: '$5,000', allowances: '$1,000', deductions: '$800', net_pay: '$5,200', status: 'Processed' },
])
</script>
