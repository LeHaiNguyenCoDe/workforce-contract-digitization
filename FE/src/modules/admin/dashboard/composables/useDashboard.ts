import { storeToRefs } from 'pinia'
import { computed } from 'vue'
import { useDashboardStore } from '../store'
import { DATE_RANGES, CHART_PERIODS } from '../types'
import { useDashboardFormatters } from './useDashboardFormatters'
import { useDashboardCharts } from './useDashboardCharts'
import { useDashboardMockData } from './useDashboardMockData'

export function useDashboard() {
  const store = useDashboardStore()
  const {
    analytics,
    isLoading,
    dateRange,
    currentTime,
    kpis,
    alerts,
    recentOrders,
    topProducts,
    sampleChartData,
    chartMaxValue,
    revenueChart
  } = storeToRefs(store)

  const { fetchAnalytics, setDateRange } = store

  const handleRangeChange = (range: string) => {
    setDateRange(range)
  }

  // Use Composable Modules
  const {
    formatNumber,
    formatCurrency,
    formatCompact,
    formatTime,
    formatDate,
    getStatusColor,
    getStatusLabel
  } = useDashboardFormatters()

  const {
    getSparklineOptions,
    chartOptions,
    chartSeries,
    categoryChart,
    salesOvertimeChart,
    revenueStatsChart
  } = useDashboardCharts(sampleChartData, formatCurrency, formatDate)

  const {
    sparklineData,
    useDashboardStats,
    trafficStats,
    latestOrdersMock,
    topProductsMock
  } = useDashboardMockData()

  return {
    // State
    analytics,
    isLoading,
    dateRange,
    currentTime,
    DATE_RANGES,
    CHART_PERIODS,

    // Computed
    kpis,
    alerts,
    revenueChart,
    recentOrders,
    topProducts: computed(() => topProducts.value.length ? topProducts.value : topProductsMock.value),
    sampleChartData,
    chartMaxValue,
    chartOptions,
    chartSeries,

    // New Mock Data
    sparklineData,
    categoryChart,
    salesOvertimeChart,
    trafficStats,
    revenueStatsChart,
    getSparklineOptions,
    latestOrdersMock,

    // Actions
    handleRangeChange,
    fetchAnalytics,

    // Formatters
    formatNumber,
    formatCurrency,
    formatCompact,
    formatTime,
    formatDate,
    getStatusColor,
    getStatusLabel,

    useDashboardStats
  }
}
