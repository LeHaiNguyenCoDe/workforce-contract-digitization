<template>
  <GenericListView :title="t('menu.admin.employees.payroll.tax_insurance')" />
</template>

<script setup lang="ts">
import GenericListView from '../../../../components/GenericListView.vue'
import { useI18n } from 'vue-i18n'

const { t } = useI18n()
</script>
