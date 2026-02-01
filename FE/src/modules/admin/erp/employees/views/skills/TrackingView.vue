<template>
  <GenericListView 
    :title="$t('menu.admin.employees.skills.tracking')" 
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
  { label: 'Tracked Skills', value: '120', trend: 5 },
  { label: 'Skill Gaps', value: '15', trend: -2 },
  { label: 'Certified Emps', value: '250', trend: 10 },
  { label: 'Trainings Active', value: '8', trend: 1 }
])

const columns = ref([
  { key: 'employee', label: 'Employee', type: 'user' },
  { key: 'skill_name', label: 'Skill Name' },
  { key: 'proficiency', label: 'Proficiency' },
  { key: 'target', label: 'Target Level' },
  { key: 'last_assessed', label: 'Last Assessed', type: 'date' },
  { key: 'status', label: 'Status', type: 'status' }
])

const data = ref([
  { id: 1, employee: 'John Doe', skill_name: 'Vue.js', proficiency: 'Expert', target: 'Expert', last_assessed: '2023-08-15', status: 'Met' },
  { id: 2, employee: 'Jane Smith', skill_name: 'Project Management', proficiency: 'Intermediate', target: 'Advanced', last_assessed: '2023-09-01', status: 'Gap' },
  { id: 3, employee: 'Mike Ross', skill_name: 'Legal Compliance', proficiency: 'Advanced', target: 'Advanced', last_assessed: '2023-07-20', status: 'Met' },
  { id: 4, employee: 'Sarah Connor', skill_name: 'Cybersecurity', proficiency: 'Beginner', target: 'Intermediate', last_assessed: '2023-10-01', status: 'Training' },
])
</script>
