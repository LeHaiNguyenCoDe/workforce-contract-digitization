import { DASHBOARD_TABS } from '../configs/constants'
import type { TabConfig } from '../types'

export const getInitialTabs = (): TabConfig[] => {
    // In a real app, we would merge with saved preferences from localStorage or API
    return DASHBOARD_TABS.map(tab => ({
        label: tab.label,
        value: tab.value,
        visible: true,
        locked: !!tab.locked,
        count: tab.count
    }))
}

export const mergeTabConfigs = (currentTabs: TabConfig[], newConfig: TabConfig[]): TabConfig[] => {
    // Logic to update visibility/order based on newConfig
    return newConfig.map(c => {
        const existing = currentTabs.find(t => t.value === c.value)
        return {
            ...existing, // Preserve count or other runtime props
            ...c,        // Apply new order/visibility
            // Ensure locked tabs stay visible? 
            // The modal usually prevents hiding locked tabs, 
            // but we can enforce strict safety here if needed.
        } as TabConfig
    })
}
