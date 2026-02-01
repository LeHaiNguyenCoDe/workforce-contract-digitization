<template>
  <div class="p-4">
    <div class="flex justify-between items-center mb-6">
      <h1 class="text-2xl font-bold text-gray-800">{{ title }}</h1>
      <div class="space-x-2">
        <button class="px-4 py-2 bg-blue-600 text-white rounded hover:bg-blue-700 transition">
          <i class="ri-add-line mr-2"></i> {{ t('common.create') || 'Create New' }}
        </button>
        <button class="px-4 py-2 bg-gray-100 text-gray-700 rounded hover:bg-gray-200 transition">
          <i class="ri-filter-3-line mr-2"></i> Filter
        </button>
      </div>
    </div>

    <!-- Generic Fake Stats -->
    <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
      <div v-for="(stat, index) in displayStats" :key="index" class="bg-white p-4 rounded-lg shadow-sm border border-gray-100">
        <div class="text-gray-500 text-sm mb-1">{{ stat.label }}</div>
        <div class="text-2xl font-bold text-gray-800">{{ stat.value }}</div>
        <div class="text-xs mt-2" :class="stat.trend > 0 ? 'text-green-500' : 'text-red-500'">
          <i :class="stat.trend > 0 ? 'ri-arrow-up-line' : 'ri-arrow-down-line'"></i>
          {{ Math.abs(stat.trend) }}% vs last month
        </div>
      </div>
    </div>

    <!-- Generic Fake Table -->
    <div class="bg-white rounded-lg shadow-sm border border-gray-100 overflow-hidden">
      <div class="p-4 border-b border-gray-100 flex items-center justify-between">
        <h2 class="font-semibold text-gray-700">List Data</h2>
        <div class="w-64">
            <input type="text" placeholder="Search..." class="w-full px-3 py-2 border rounded text-sm focus:outline-none focus:border-blue-500" />
        </div>
      </div>
      <div class="overflow-x-auto">
        <table class="w-full text-left border-collapse">
          <thead class="bg-gray-50/50 text-gray-500 text-xs uppercase font-semibold">
            <tr>
              <th v-for="col in displayColumns" :key="col.key" class="p-4 border-b border-gray-100">
                {{ col.label }}
              </th>
              <th class="p-4 border-b border-gray-100 text-right">Actions</th>
            </tr>
          </thead>
          <tbody class="divide-y divide-gray-50">
            <tr v-for="row in displayData" :key="row.id" class="hover:bg-gray-50 transition">
              <td v-for="col in displayColumns" :key="col.key" class="p-4">
                <span v-if="col.type === 'status'" 
                      class="px-2 py-1 rounded-full text-xs font-medium"
                      :class="getStatusClass(row[col.key])">
                  {{ row[col.key] }}
                </span>
                <div v-else-if="col.type === 'user'" class="flex items-center gap-3">
                    <div class="w-8 h-8 rounded-full bg-gray-200 flex items-center justify-center text-xs font-bold text-gray-500">
                        {{ getInitials(row[col.key]) }}
                    </div>
                    <span>{{ row[col.key] }}</span>
                </div>
                <span v-else>{{ row[col.key] }}</span>
              </td>
              <td class="p-4 text-right space-x-2">
                <button class="text-gray-400 hover:text-blue-600"><i class="ri-edit-line"></i></button>
                <button class="text-gray-400 hover:text-red-600"><i class="ri-delete-bin-line"></i></button>
              </td>
            </tr>
          </tbody>
        </table>
      </div>
      <div class="p-4 border-t border-gray-100 flex justify-between items-center text-sm text-gray-500">
        <span>Showing 1 to 10 of 50 entries</span>
        <div class="space-x-1">
          <button class="px-3 py-1 border rounded hover:bg-gray-50">Prev</button>
          <button class="px-3 py-1 border rounded bg-blue-600 text-white">1</button>
          <button class="px-3 py-1 border rounded hover:bg-gray-50">2</button>
          <button class="px-3 py-1 border rounded hover:bg-gray-50">3</button>
          <button class="px-3 py-1 border rounded hover:bg-gray-50">Next</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import { useI18n } from 'vue-i18n'

interface Column {
  key: string
  label: string
  type?: 'text' | 'user' | 'status' | 'date' | 'currency'
}

interface Stat {
  label: string
  value: string | number
  trend: number
}

const props = withDefaults(defineProps<{
  title: string
  columns?: Column[]
  data?: any[]
  stats?: Stat[]
}>(), {
  columns: () => [
    { key: 'id', label: 'ID' },
    { key: 'name', label: 'Name', type: 'user' },
    { key: 'role', label: 'Role' },
    { key: 'department', label: 'Department' },
    { key: 'status', label: 'Status', type: 'status' },
    { key: 'date', label: 'Date' }
  ],
  data: () => [
    { id: '#1001', name: 'Nguyen Van A', role: 'Manager', department: 'Sales', status: 'Active', date: '2023-10-01' },
    { id: '#1002', name: 'Tran Thi B', role: 'Staff', department: 'Marketing', status: 'Active', date: '2023-10-02' },
    { id: '#1003', name: 'Le Van C', role: 'Developer', department: 'IT', status: 'Pending', date: '2023-10-03' },
    { id: '#1004', name: 'Pham Thi D', role: 'Accountant', department: 'Finance', status: 'Completed', date: '2023-10-04' },
    { id: '#1005', name: 'Hoang Van E', role: 'Staff', department: 'HR', status: 'Inactive', date: '2023-10-05' },
  ],
  stats: () => [
    { label: 'Total Records', value: '1,234', trend: 12 },
    { label: 'Active', value: '890', trend: 5 },
    { label: 'Pending', value: '120', trend: -2 },
    { label: 'New This Month', value: '45', trend: 8 }
  ]
})

const { t } = useI18n()

// Generic helpers
const getInitials = (name: string) => name ? name.substring(0, 2).toUpperCase() : '??'

const getStatusClass = (status: string) => {
  const s = status?.toString().toLowerCase() || ''
  if (['active', 'approved', 'paid', 'completed', 'sent'].includes(s)) return 'bg-green-100 text-green-700'
  if (['pending', 'processing', 'draft', 'submitted'].includes(s)) return 'bg-yellow-100 text-yellow-700'
  if (['inactive', 'cancelled', 'rejected', 'bounced'].includes(s)) return 'bg-red-100 text-red-700'
  return 'bg-gray-100 text-gray-600'
}

// Stats and Table data are now derived freely from props
const displayStats = computed(() => props.stats)
const displayColumns = computed(() => props.columns)
const displayData = computed(() => props.data)
</script>
