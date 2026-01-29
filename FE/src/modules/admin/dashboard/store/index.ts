
import { defineStore } from 'pinia'
import { ref, computed } from 'vue'
import { reportService } from '@/plugins/api'
import type { DashboardAnalytics, RevenueChartData } from '@/plugins/api'
import { type DateRange, DATE_RANGES, CHART_PERIODS } from '../types'

export const useDashboardStore = defineStore('admin-dashboard', () => {
    // State
    const analytics = ref<DashboardAnalytics | null>(null)
    const isLoading = ref(true)
    const dateRange = ref<DateRange>('30d')
    const currentTime = ref(new Date())

    // Update time every minute
    // We can start this when store is initialized, but be careful about server usage if SSR (not case here likely)
    // Better to have an init action or just simpler: let's keep the interval logic here for global consistency
    let timer: number | null = null
    if (typeof window !== 'undefined') {
       timer = window.setInterval(() => currentTime.value = new Date(), 60000)
    }

    // Actions
    function setDateRange(range: string) {
        dateRange.value = range as DateRange
        fetchAnalytics()
    }

    async function fetchAnalytics() {
        isLoading.value = true
        try {
            const days = dateRange.value === '7d' ? 7 : dateRange.value === '30d' ? 30 : 90
            const fromDate = new Date()
            fromDate.setDate(fromDate.getDate() - days)
            analytics.value = await reportService.getDashboardAnalytics({
                from_date: fromDate.toISOString().split('T')[0],
                to_date: new Date().toISOString().split('T')[0]
            })
        } catch (error) {
            console.error('Failed to fetch analytics:', error)
        } finally {
            isLoading.value = false
        }
    }

    // Getters
    const kpis = computed(() => analytics.value?.kpis || {
        revenue: 0, gross_profit: 0, gross_margin: 0, order_count: 0,
        avg_order_value: 0, customer_count: 0, new_customers: 0
    })
    
    const alerts = computed(() => analytics.value?.alerts || {
        low_stock: 0, pending_orders: 0, pending_returns: 0, pending_purchase_requests: 0
    })
    
    const revenueChart = computed(() => analytics.value?.revenue_chart || [])
    const recentOrders = computed(() => analytics.value?.recent_orders || [])
    const topProducts = computed(() => analytics.value?.top_products || [])

    // Sample data logic
    const sampleChartData = computed(() => {
        if (revenueChart.value.length > 0) return revenueChart.value
        // Generate last 14 days sample
        const data: RevenueChartData[] = []
        for (let i = 13; i >= 0; i--) {
            const date = new Date()
            date.setDate(date.getDate() - i)
            data.push({
                date: date.toISOString().split('T')[0],
                total: Math.floor(Math.random() * 5000000) + 500000,
                count: Math.floor(Math.random() * 10) + 1
            })
        }
        return data
    })

    const chartMaxValue = computed(() => {
        const data = sampleChartData.value
        if (!data.length) return 100
        return Math.max(...data.map(d => parseFloat(String(d.total)) || 0)) * 1.1 || 100
    })

    return {
        // State
        analytics,
        isLoading,
        dateRange,
        currentTime,
        
        // Actions
        setDateRange,
        fetchAnalytics,
        
        // Getters
        kpis,
        alerts,
        revenueChart,
        recentOrders,
        topProducts,
        sampleChartData,
        chartMaxValue
    }
})
