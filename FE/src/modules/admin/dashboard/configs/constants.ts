import type { DateRange, DashboardTab } from '../types'

export const DATE_RANGES: DateRange[] = ['7d', '30d', '90d']
export const CHART_PERIODS = ['All', '1M', '6M', '1Y'] as const
export const DASHBOARD_TABS: { label: string; value: string; count?: number; locked?: boolean }[] = [
    { label: 'Sales', value: 'sales', count: 12, locked: true },
    { label: 'Analytics', value: 'analytics' }
]

export const PRIORITY_OPTIONS = ['High', 'Medium', 'Low']
export const TASK_GROUP_OPTIONS = ['Group A', 'Group B', 'Group C']
export const ASSIGNEE_OPTIONS = ['User 1', 'User 2', 'User 3']
export const DEPARTMENT_OPTIONS = ['Dept A', 'Dept B', 'Dept C']
export const MENU_OPTIONS = [
    { value: 'menu1', label: 'Menu 1' },
    { value: 'menu2', label: 'Menu 2' }
]

