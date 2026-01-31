import { storeToRefs } from 'pinia'
import { computed } from 'vue'
import { useI18n } from 'vue-i18n'
import { useDashboardStore } from '../store'
import { DATE_RANGES, CHART_PERIODS, DASHBOARD_TABS } from '../configs/constants'
import * as formatters from '../helpers/formatters'
import * as mockData from '../helpers/mockData'
import { useDashboardCharts } from './useDashboardCharts'

export function useDashboard() {
  const store = useDashboardStore()
  const { t } = useI18n()
  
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
    revenueChart,
    activeTab,
    tabs
  } = storeToRefs(store)

  const { fetchAnalytics, setDateRange, setActiveTab, updateTabConfig, addTab } = store

  const handleRangeChange = (range: string) => {
    setDateRange(range)
  }

  // Charts
  const {
    getSparklineOptions,
    chartOptions,
    chartSeries,
    categoryChart,
    salesOvertimeChart,
    revenueStatsChart
  } = useDashboardCharts(sampleChartData, formatters.formatCurrency, formatters.formatDate)

  // Mock Data
  const sparklineData = computed(() => mockData.getSparklineData())
  const useDashboardStats = mockData.getDashboardStats(t, sparklineData.value)
  const trafficStats = computed(() => mockData.getTrafficStats())
  const latestOrdersMock = computed(() => mockData.getLatestOrders())
  const topProductsMock = mockData.getTopProducts(t)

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
    ...formatters,
    getStatusColor: formatters.getStatusColor,
    getStatusLabel: formatters.getStatusLabel,
    
    useDashboardStats,
    
    // Tabs
    DASHBOARD_TABS, // Keep generic constant for dropdowns reference if needed, or rely on store tabs
    activeTab,
    tabs,
    setActiveTab,
    updateTabConfig,
    addTab
  }
}
