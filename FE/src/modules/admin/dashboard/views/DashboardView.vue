<template>
    <div class="bg-light min-h-screen">
        <!-- Header -->
        <div class="d-flex justify-content-between align-items-center mb-4 px-4 pt-4">
            <h4 class="mb-0 fw-bold text-dark">{{ $t('dashboard.dashboard_title') }}</h4>
            <div class="text-muted small">
                <span class="text-primary">{{ $t('dashboard.dusty') }}</span> / {{ $t('dashboard.apps') }} / {{ $t('dashboard.dashboard_title') }}
            </div>
        </div>

        <!-- Tab Header -->
        <DashboardHeader 
            v-model="dashboard.activeTab" 
            :tabs="dashboard.tabs" 
            @update:model-value="dashboard.setActiveTab"
        />

        <div class="px-4">
            <!-- Sales Tab Content -->
            <SalesTab v-if="dashboard.activeTab === 'sales'" />

            <!-- Analytics Tab Content -->
            <AnalyticsTab v-else-if="dashboard.activeTab === 'analytics'" />
            
            <!-- Dynamic Custom Tabs -->
            <div v-else class="text-center py-5">
                <div class="text-muted mb-3">Custom Tab Content: {{ dashboard.activeTab }}</div>
                <!-- In future, render a generic FilteredTableView component here passed with tab config -->
            </div>
        </div>
    </div>
</template>

<script setup lang="ts">
import { reactive } from 'vue'
import { useDashboard } from '../composables/useDashboard'
import DashboardHeader from '../components/DashboardHeader.vue'
import SalesTab from './tabs/SalesTab.vue'
import AnalyticsTab from './tabs/AnalyticsTab.vue'

defineOptions({
    name: 'DashboardView'
})

const dashboard = reactive(useDashboard())
</script>

<style scoped>

</style>
