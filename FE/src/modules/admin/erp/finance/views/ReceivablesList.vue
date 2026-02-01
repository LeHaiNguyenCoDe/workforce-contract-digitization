<template>
  <GenericListView 
    :title="$t('menu.admin.finance.receivables')" 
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
  { label: 'Total Receivables', value: '$125,000', trend: 5 },
  { label: 'Overdue', value: '$12,400', trend: -2 },
  { label: 'Due This Week', value: '$8,500', trend: 10 },
  { label: 'Average DSO', value: '45 Days', trend: 0 }
])

const columns = ref([
  { key: 'invoice_number', label: 'Invoice #' },
  { key: 'customer', label: 'Customer', type: 'user' },
  { key: 'amount', label: 'Amount', type: 'currency' },
  { key: 'due_date', label: 'Due Date', type: 'date' },
  { key: 'status', label: 'Status', type: 'status' }
])

const data = ref([
  { id: 1, invoice_number: 'INV-2023-001', customer: 'Acme Corp', amount: '$5,000', due_date: '2023-10-15', status: 'Peeding' },
  { id: 2, invoice_number: 'INV-2023-002', customer: 'Global Tech', amount: '$12,500', due_date: '2023-11-01', status: 'Sent' },
  { id: 3, invoice_number: 'INV-2023-003', customer: 'Local Biz', amount: '$850', due_date: '2023-09-30', status: 'Overdue' },
  { id: 4, invoice_number: 'INV-2023-004', customer: 'Starlight Inc', amount: '$3,400', due_date: '2023-10-20', status: 'Paid' },
])
</script>
