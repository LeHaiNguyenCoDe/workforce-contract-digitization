<template>
    <b-row class="g-3 mb-4">
        <!-- Top Selling Categories -->
        <b-col cols="12" md="12" lg="4">
            <b-card no-body class="border-0 shadow-sm p-0 h-100">
                <div class="card-header align-items-center d-flex border-bottom-dashed bg-transparent">
                        <h6 class="fw-bold mb-0 text-dark">{{ $t('dashboard.top_selling_categories') }}</h6>
                </div>
                <b-card-body class="p-4">
                    <div class="d-flex justify-content-center position-relative donut-container">
                        <apexchart type="donut" height="350" class="p-0" :options="props.categoryChart.options" :series="props.categoryChart.series"></apexchart>
                        <div class="position-absolute text-center donut-center-text">
                            <p class="text-muted mb-0 small fw-semibold text-uppercase">{{ $t('dashboard.total_sales_label') }}</p>
                            <h3 class="fw-bold text-dark mb-0">15,685</h3>
                        </div>
                    </div>
                    
                    <!-- Custom Legend Grid -->
                    <b-row class="g-3 mt-n5">
                        <b-col cols="6" v-for="(item, index) in legendItems" :key="index">
                            <div class="d-flex justify-content-between align-items-center">
                                <div class="d-flex align-items-center">
                                    <div class="flex-shrink-0 me-2">
                                        <div :style="{ width: '10px', height: '10px', backgroundColor: item.color }" class="rounded-circle"></div>
                                    </div>
                                    <p class="mb-0 text-dark fw-medium small">{{ item.label }}</p>
                                </div>
                                <div class="text-success small fw-bold"><i class="ri-arrow-up-line"></i> {{ item.value }}%</div>
                            </div>
                        </b-col>
                    </b-row>
                </b-card-body>
            </b-card>
        </b-col>

        <!-- Sales Overtime -->
        <b-col cols="12" md="12" lg="8">
            <b-card no-body class="border-0 shadow-sm p-0 h-100">
                <div class="card-header align-items-center d-flex justify-content-between border-bottom-dashed p-3 bg-transparent">
                    <h6 class="fw-bold mb-0 text-dark">{{ $t('dashboard.sales_overtime') }}</h6>
                </div>
                <b-card-body class="p-0">
                    <apexchart type="area" width="100%" height="280" :options="props.salesOvertimeChart.options" :series="props.salesOvertimeChart.series"></apexchart>
                </b-card-body>
            </b-card>
        </b-col>
    </b-row>
</template>

<style scoped>
.donut-container {
    margin-bottom: -130px;
}
.donut-center-text {
    top: 40%; 
    left: 50%; 
    transform: translate(-50%, -50%); 
    pointer-events: none;
}

@media (max-width: 991px) {
    .donut-container {
        margin-bottom: -110px;
    }
}
</style>

<script setup lang="ts">
import { computed } from 'vue'
import { useI18n } from 'vue-i18n'
import type { ApexOptions } from 'apexcharts'

defineOptions({
    name: 'SalesAnalytics'
})

const { t } = useI18n()

const props = defineProps<{
    categoryChart: { options: ApexOptions, series: number[] },
    salesOvertimeChart: { options: ApexOptions, series: any[] }
}>()

const legendItems = computed(() => [
    { label: t('dashboard.fashion'), value: 12.48, color: 'var(--bs-primary)' },
    { label: t('dashboard.electronics'), value: 5.23, color: 'var(--bs-success)' },
    { label: t('dashboard.automobiles'), value: 15.58, color: '#9f1239' },
    { label: t('dashboard.property'), value: 14.15, color: 'var(--bs-info)' }
])
</script>

