<template>
    <b-row class="g-3 mb-4">
        <!-- 1. Top Selling Product -->
        <b-col lg="4">
            <b-card no-body class="border-0 shadow-sm h-100 p-0 overflow-hidden">
                <b-card-header class="bg-transparent border-bottom-dashed py-3">
                    <h6 class="fw-bold mb-0 text-dark">{{ $t('dashboard.top_selling_product') }}</h6>
                </b-card-header>
                <DTable 
                    :columns="productColumns" 
                    :data="props.topProducts"
                    hoverable
                    class="border-0"
                >
                    <template #cell-product="{ item }">
                        <div class="d-flex align-items-center">
                            <div class="me-3 rounded border border-light p-1 d-flex align-items-center justify-content-center" 
                                 style="width: 40px; height: 40px; background-color: #f8f9fa;">
                                <img :src="item.image" class="img-fluid rounded" style="max-height: 32px;" />
                            </div>
                            <div class="overflow-hidden">
                                <h6 class="fw-bold text-dark mb-0 text-truncate fs-13">{{ item.name }}</h6>
                                <p class="text-muted small mb-0">{{ props.formatNumber(item.total_qty) }} {{ $t('dashboard.sales_label') }}</p>
                            </div>
                        </div>
                    </template>
                    <template #cell-status="{ item }">
                        <div class="text-end">
                            <p class="text-success small fw-bold mb-0">
                                <span class="fs-10 me-1">●</span> {{ $t('dashboard.available_status') }}
                            </p>
                            <p class="text-muted small mb-0">{{ item.stocks }} {{ $t('dashboard.stocks_label') }}</p>
                        </div>
                    </template>
                </DTable>
            </b-card>
        </b-col>

        <!-- 2. Traffic Analytic -->
        <b-col lg="4">
            <b-card no-body class="border-0 shadow-sm h-100 p-0 overflow-hidden">
                <b-card-header class="bg-transparent border-bottom-dashed py-3 d-flex justify-content-between align-items-center">
                    <h6 class="fw-bold mb-0 text-dark">{{ $t('dashboard.traffic_analytic') }}</h6>
                    <b-button size="sm" variant="light" class="text-primary bg-primary-subtle border-0 py-1">
                        {{ $t('dashboard.viewAll') }} <i class="ri-arrow-down-s-line"></i>
                    </b-button>
                </b-card-header>
                <b-card-body class="pb-0">
                    <div class="d-flex align-items-center mb-1">
                        <h2 class="fw-bold mb-0 me-2 text-dark">298,475</h2>
                        <span class="badge bg-success-subtle text-success border-0 px-2 py-1 fs-12 fw-medium">
                            <i class="ri-arrow-up-line align-middle"></i> 17%
                        </span>
                    </div>
                    <p class="text-muted small mb-3">{{ $t('dashboard.total_views_platform', { count: 4 }) }}</p>
                </b-card-body>
                <DTable 
                    :columns="trafficColumns" 
                    :data="props.trafficStats"
                    class="border-0"
                >
                    <template #cell-platform="{ item }">
                        <div class="flex-grow-1 position-relative" style="height: 50px;">
                            <div class="position-absolute start-0 top-0 bottom-0 rounded-start" 
                                 :style="{ width: item.percent + '%', backgroundColor: '#e9edfb' }">
                            </div>
                            <div class="position-absolute start-0 top-0 bottom-0 d-flex align-items-center px-2" style="z-index: 1;">
                                <div class="me-2 d-flex align-items-center justify-content-center bg-white rounded-circle shadow-sm" style="width: 24px; height: 24px;">
                                    <i :class="getPlatformIcon(item.platformKey).iconClass" 
                                       :style="{ color: getPlatformIcon(item.platformKey).color }" 
                                       class="fs-16"></i>
                                </div>
                                <span class="fw-bold text-dark fs-13">{{ $t(`dashboard.platform_${item.platformKey}`) }}</span>
                            </div>
                        </div>
                    </template>
                    <template #cell-users="{ value }">
                        <span class="text-muted small fw-bold">{{ (value / 1000).toFixed(0) }}K</span>
                    </template>
                </DTable>
            </b-card>
        </b-col>

        <!-- 3. Revenue Statistics -->
        <b-col lg="4">
            <b-card no-body class="border-0 shadow-sm h-100 p-0 overflow-hidden">
                <b-card-header class="bg-transparent border-bottom-dashed py-3 d-flex justify-content-between align-items-center">
                    <h6 class="fw-bold mb-0 text-dark">{{ $t('dashboard.revenue_statistics') }}</h6>
                    <b-button size="sm" variant="light" class="text-primary bg-primary-subtle border-0 py-1">
                        {{ $t('dashboard.viewAll') }} <i class="ri-arrow-down-s-line"></i>
                    </b-button>
                </b-card-header>
                <b-card-body>
                    <apexchart type="bar" height="280" :options="props.revenueStatsChart.options" :series="props.revenueStatsChart.series"></apexchart>

                    <div class="bg-transparent border border-dashed rounded p-0 d-flex justify-content-between overflow-hidden">
                        <div class="text-center w-50 py-3 border-end border-dashed">
                            <h5 class="fw-bold mb-1 text-dark">$12,4658</h5>
                            <div class="text-muted small">{{ $t('dashboard.total_revenue_label') }} <span class="text-success"><i class="ri-arrow-up-line ms-1"></i></span></div>
                        </div>
                         <div class="text-center w-50 py-3">
                            <h5 class="fw-bold mb-1 text-dark">$8,4658</h5>
                            <div class="text-muted small">{{ $t('dashboard.total_profit_label') }} <span class="text-danger"><i class="ri-arrow-down-line ms-1"></i></span></div>
                        </div>
                    </div>
                </b-card-body>
            </b-card>
        </b-col>
    </b-row>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import { useI18n } from 'vue-i18n'
import type { ApexOptions } from 'apexcharts'
import type { TopProduct } from '../../../../plugins/api/services/ReportService'

defineOptions({
    name: 'ProductTrafficStats'
})

const { t } = useI18n()

const props = defineProps<{
    topProducts: TopProduct[],
    trafficStats: any[],
    revenueStatsChart: { options: ApexOptions, series: any[] },
    formatNumber: (n: number) => string
}>()

const productColumns = computed(() => [
    { key: 'product', label: t('dashboard.product_label') },
    { key: 'status', label: t('dashboard.stocks_label'), align: 'right' as const }
])

const trafficColumns = computed(() => [
    { key: 'platformKey', label: t('dashboard.platform_label') },
    { key: 'users', label: t('dashboard.views_label'), align: 'right' as const }
])

/**
 * Get icon and color for traffic platforms
 */
const getPlatformIcon = (platformKey: string) => {
    const platforms: Record<string, { iconClass: string, color: string }> = {
        'website': { iconClass: 'ri-google-fill', color: 'var(--bs-primary)' },
        'instagram': { iconClass: 'ri-instagram-line', color: 'var(--bs-danger)' },
        'meta': { iconClass: 'ri-facebook-fill', color: 'var(--bs-primary)' },
        'linkedin': { iconClass: 'ri-linkedin-fill', color: 'var(--bs-info)' }
    }
    return platforms[platformKey] || { iconClass: 'ri-share-line', color: 'var(--bs-secondary)' }
}
</script>

