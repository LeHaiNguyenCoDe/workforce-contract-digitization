<template>
  <GenericListView 
    :title="$t('menu.admin.crm.customer_management.support')" 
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
  { label: 'Open Tickets', value: '24', trend: 5 },
  { label: 'Resolved Today', value: '18', trend: 10 },
  { label: 'Avg Response Time', value: '2h 15m', trend: -15 },
  { label: 'Customer Satisfaction', value: '4.8/5', trend: 1 }
])

const columns = ref([
  { key: 'ticket_id', label: 'Ticket #' },
  { key: 'customer', label: 'Customer', type: 'user' },
  { key: 'subject', label: 'Subject' },
  { key: 'priority', label: 'Priority' },
  { key: 'status', label: 'Status', type: 'status' },
  { key: 'updated_at', label: 'Last Updated', type: 'date' }
])

const data = ref([
  { id: 1, ticket_id: '#TCK-9921', customer: 'John Doe', subject: 'Login Issue', priority: 'High', status: 'Open', updated_at: '10 mins ago' },
  { id: 2, ticket_id: '#TCK-9920', customer: 'Alice Smith', subject: 'Billing Inquiry', priority: 'Medium', status: 'In Progress', updated_at: '2 hours ago' },
  { id: 3, ticket_id: '#TCK-9919', customer: 'Bob Jones', subject: 'Feature Request', priority: 'Low', status: 'Closed', updated_at: '1 day ago' },
  { id: 4, ticket_id: '#TCK-9918', customer: 'Sarah Connor', subject: 'Bug Report', priority: 'High', status: 'Resolved', updated_at: '1 day ago' },
])
</script>
