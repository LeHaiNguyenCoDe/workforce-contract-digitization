<template>
  <GenericListView 
    :title="$t('menu.admin.sales.orders')" 
    :category="'crm'"
    :stats="orderStats"
    :columns="orderColumns"
    :data="orderData"
  />
</template>

<script setup lang="ts">
import GenericListView from '../../../components/GenericListView.vue'
import { ref } from 'vue'

const orderStats = ref([
  { label: 'Total Orders', value: '150', trend: 15 },
  { label: 'Revenue', value: '$45,200', trend: 8 },
  { label: 'Pending Ship', value: '12', trend: -2 },
  { label: 'Returns', value: '5', trend: 1 }
])

const orderColumns = ref([
  { key: 'id', label: 'Order #' },
  { key: 'customer', label: 'Customer', type: 'user' },
  { key: 'amount', label: 'Total', type: 'currency' },
  { key: 'payment', label: 'Payment' },
  { key: 'status', label: 'Status', type: 'status' },
  { key: 'date', label: 'Order Date' }
])

const orderData = ref([
  { id: '#ORD-001', customer: 'Acme Corp', amount: '$5,000', payment: 'Paid', status: 'Completed', date: '2023-10-01' },
  { id: '#ORD-002', customer: 'Global Tech', amount: '$12,500', payment: 'Pending', status: 'Processing', date: '2023-10-05' },
  { id: '#ORD-003', customer: 'Local Biz', amount: '$850', payment: 'Unpaid', status: 'Pending', date: '2023-10-06' },
  { id: '#ORD-004', customer: 'John Doe', amount: '$120', payment: 'Paid', status: 'Completed', date: '2023-10-08' },
  { id: '#ORD-005', customer: 'Starlight Inc', amount: '$3,400', payment: 'Paid', status: 'Shipped', date: '2023-10-09' },
])
</script>
