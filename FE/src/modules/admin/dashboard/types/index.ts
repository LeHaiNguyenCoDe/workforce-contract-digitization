
import type { DashboardAnalytics, RevenueChartData } from '@/plugins/api'

export type { DashboardAnalytics, RevenueChartData }

export type DateRange = '7d' | '30d' | '90d'
export type DashboardTab = 'sales' | 'analytics'



export interface DashboardState {
    analytics: DashboardAnalytics | null
    isLoading: boolean
    dateRange: DateRange
    currentTime: Date
}

export interface StatCard {
    title: string;
    value: string | number;
    trend: string;
    isUp: boolean;
    color: string;
    chartData: number[];
    getOptionsFunc: (color: string) => ApexCharts.ApexOptions
}

export interface TabConfig {
    label: string
    value: string
    visible: boolean
    locked?: boolean
    count?: number
}
