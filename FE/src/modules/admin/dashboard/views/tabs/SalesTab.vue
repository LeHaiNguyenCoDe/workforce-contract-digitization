<template>
    <div>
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
            :top-products="dashboard.topProducts"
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
import { useDashboard } from '../../composables/useDashboard'
import StatCard from '../../components/StatCardComponent.vue'
import SalesAnalytics from '../../components/salesAnalytics.vue'
import ProductTrafficStats from '../../components/ProductTrafficStats.vue'
import LatestOrders from '../../components/LatestOrders.vue'

defineOptions({
    name: 'SalesTab'
})

const dashboard = reactive(useDashboard())
</script>
