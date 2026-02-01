<template>
  <GenericListView 
    :title="$t('menu.admin.finance.payables')" 
    :category="'finance'"
    :stats="stats"
    :columns="columns"
    :data="data"
  />
</template>

<script setup lang="ts">
import GenericListView from '../../../components/GenericListView.vue'
import { ref } from 'vue'

const stats = ref([
  { label: 'Total Payables', value: '$45,000', trend: 12 },
  { label: 'Overdue', value: '$2,400', trend: -5 },
  { label: 'Due This Week', value: '$15,500', trend: 8 },
  { label: 'Cash on Hand', value: '$85,000', trend: 2 }
])

const columns = ref([
  { key: 'bill_number', label: 'Bill #' },
  { key: 'vendor', label: 'Vendor' },
  { key: 'amount', label: 'Amount', type: 'currency' },
  { key: 'due_date', label: 'Due Date', type: 'date' },
  { key: 'status', label: 'Status', type: 'status' }
])

const data = ref([
  { id: 1, bill_number: 'BILL-9988', vendor: 'AWS Services', amount: '$1,200', due_date: '2023-10-10', status: 'Pending' },
  { id: 2, bill_number: 'BILL-7766', vendor: 'Office Supplies Co', amount: '$450', due_date: '2023-10-05', status: 'Paid' },
  { id: 3, bill_number: 'BILL-5544', vendor: 'Marketing Agency', amount: '$5,000', due_date: '2023-11-01', status: 'Approved' },
  { id: 4, bill_number: 'BILL-3322', vendor: 'Cleaning Services', amount: '$300', due_date: '2023-09-25', status: 'Overdue' },
])
</script>
