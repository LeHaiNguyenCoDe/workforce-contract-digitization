<template>
    <div class="bg-light min-h-screen">
        <!-- Header -->
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h4 class="mb-0 fw-bold text-dark">{{ $t('admin.dashboard_title') }}</h4>
            <div class="text-muted small">
                <span class="text-primary">{{ $t('admin.dusty') }}</span> / {{ $t('admin.apps') }} / {{ $t('admin.dashboard_title') }}
            </div>
        </div>

        <!-- Top Stat Cards -->
        <b-row class="g-3 mb-4">
            <StatCard 
                v-for="(item, index) in dashboard.useDashboardStats" 
                :key="index"
                v-bind="item"
                :get-options-func="dashboard.getSparklineOptions"   
            />
        </b-row>

        <!-- Second Row: Categories & Sales Overtime -->
        <SalesAnalytics 
            :category-chart="dashboard.categoryChart" 
            :sales-overtime-chart="dashboard.salesOvertimeChart" 
        />

        <!-- Third Row: Products, Traffic, Stats -->
        <ProductTrafficStats 
            :top-products="dashboard.topProducts.slice(0, 5)"
            :traffic-stats="dashboard.trafficStats"
            :revenue-stats-chart="dashboard.revenueStatsChart"
            :format-number="dashboard.formatNumber"
        />

        <!-- Fourth Row: Latest Order -->
        <LatestOrders :orders="dashboard.latestOrdersMock" />
    </div>
</template>

<script setup lang="ts">
import { reactive } from 'vue'
import { useDashboard } from '../composables/useDashboard'
import StatCard from '../components/StatCardComponent.vue'
import SalesAnalytics from '../components/salesAnalytics.vue'
import ProductTrafficStats from '../components/ProductTrafficStats.vue'
import LatestOrders from '../components/LatestOrders.vue'

const dashboard = reactive(useDashboard())
</script>

<style scoped>

</style>