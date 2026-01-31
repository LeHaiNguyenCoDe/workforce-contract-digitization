<template>
    <div class="dashboard-header bg-white border-bottom mb-4">
        <div class="px-4 h-100">
            <div class="d-flex align-items-center h-100">
                <!-- Left: Hamburger Menu -->
                <div class="position-relative" ref="dropdownTarget">
                    <button 
                        class="btn btn-link text-secondary p-0 me-4 d-flex align-items-center" 
                        type="button"
                        @click="toggleDropdown"
                    >
                        <DIcon name="menu" size="20" stroke-width="2" />
                    </button>
                    
                    <!-- Dropdown Component -->
                    <DashboardTabDropdown
                        :is-open="isDropdownOpen"
                        :model-value="modelValue"
                        :tabs="tabs"
                        @select="handleTabSelect"
                        @customize="openCustomizeModal"
                    />
                </div>

                <!-- Middle: Scrollable Tabs -->
                <div class="flex-grow-1 overflow-hidden">
                    <div class="d-flex align-items-center gap-4 overflow-x-auto no-scrollbar h-100">
                        <div 
                            v-for="tab in visibleTabs" 
                            :key="tab.value"
                            class="dashboard-tab-item position-relative py-3 d-flex align-items-center"
                            :class="{ 'active': modelValue === tab.value }"
                            @click="$emit('update:modelValue', tab.value)"
                        >
                            <span class="tab-text fw-medium text-nowrap">
                                {{ tab.label }}
                                <span v-if="tab.count !== undefined" class="ms-1">({{ tab.count }})</span>
                            </span>
                            
                            <!-- Active Line -->
                            <div class="active-line" v-if="modelValue === tab.value"></div>
                        </div>
                    </div>
                </div>

                <!-- Right: List View Toggle -->
                <div class="ms-4 ps-3 border-start">
                    <button class="btn btn-link text-secondary p-0 d-flex align-items-center gap-2 text-decoration-none" type="button">
                        <DIcon name="list" size="18" stroke-width="2" />
                        <span class="small fw-medium">List</span>
                        <DIcon name="chevron-down" size="14" stroke-width="2" />
                    </button>
                </div>
            </div>
        </div>

        <!-- Customize Modal -->
        <DashboardCustomizeModal
            v-model:visible="isCustomizeModalOpen"
            :tabs="allTabsConfig"
            @save="handleSaveCustomization"
            @new-tab="openAddTabModal"
        />

        <!-- Add Tab Modal -->
        <DashboardAddTabModal
            v-model:visible="isAddTabModalOpen"
            @save="handleSaveTab"
        />
    </div>
</template>

<script setup lang="ts">
import { ref, toRefs, computed, onMounted, onUnmounted, reactive } from 'vue'
import type { DashboardTab, TabConfig } from '../types'
import { useDashboard } from '../composables/useDashboard'
import DashboardTabDropdown from './DashboardTabDropdown.vue'
import DashboardCustomizeModal from './DashboardCustomizeModal.vue'
import DashboardAddTabModal from './DashboardAddTabModal.vue'
import DIcon from '@/components/common/DIcon.vue'

const props = defineProps<{
    modelValue: DashboardTab | string
    tabs: TabConfig[]
}>()

const emit = defineEmits<{
    (e: 'update:modelValue', value: DashboardTab | string): void
}>()

const { modelValue, tabs } = toRefs(props)

// Access store actions for saving configs/tabs
const dashboard = reactive(useDashboard())

// Dropdown State
const isDropdownOpen = ref(false)
const dropdownTarget = ref<HTMLElement | null>(null)

const toggleDropdown = () => {
    isDropdownOpen.value = !isDropdownOpen.value
}

const handleTabSelect = (value: DashboardTab | string) => {
    emit('update:modelValue', value)
    isDropdownOpen.value = false
}

// Click Outside Logic
const handleClickOutside = (event: MouseEvent) => {
    if (dropdownTarget.value && !dropdownTarget.value.contains(event.target as Node)) {
        isDropdownOpen.value = false
    }
}

onMounted(() => {
    document.addEventListener('click', handleClickOutside)
})

onUnmounted(() => {
    document.removeEventListener('click', handleClickOutside)
})

// Customize Modal Logic
const isCustomizeModalOpen = ref(false)

// Use direct tabs from props, which comes from store
const allTabsConfig = computed(() => tabs.value)

// Filter only visible tabs for main display
const visibleTabs = computed(() => tabs.value.filter(t => t.visible))

const openCustomizeModal = () => {
    isDropdownOpen.value = false
    isCustomizeModalOpen.value = true
}

const handleSaveCustomization = (newConfig: TabConfig[]) => {
    dashboard.updateTabConfig(newConfig)
    isCustomizeModalOpen.value = false
}

// Add Tab Modal Logic
const isAddTabModalOpen = ref(false)

const openAddTabModal = () => {
    isCustomizeModalOpen.value = false
    isAddTabModalOpen.value = true
}

const handleSaveTab = (data: any) => {
    // Construct new TabConfig from modal data
    const newTab: TabConfig = {
        label: data.name,
        value: 'custom-' + Date.now(), // Generate ID
        visible: true,
        locked: false,
        count: 0
    }
    dashboard.addTab(newTab)
    isAddTabModalOpen.value = false
}
</script>

<style scoped>
.dashboard-header {
    height: 56px; /* Fixed height for consistency */
}

.dashboard-tab-item {
    cursor: pointer;
    color: #64748b; /* Slate-500 equivalent */
    transition: color 0.2s ease;
    user-select: none;
    font-size: 0.9rem;
}

.dashboard-tab-item:hover {
    color: #f97316; /* Orange-500 hover */
}

.dashboard-tab-item.active {
    color: #f97316; /* Orange-500 primary */
}

.active-line {
    position: absolute;
    bottom: -1px;
    left: 0;
    width: 100%;
    height: 2px;
    background-color: #f97316; /* Orange-500 */
}

/* Hide Scrollbar */
.no-scrollbar::-webkit-scrollbar {
    display: none;
}
.no-scrollbar {
    -ms-overflow-style: none;
    scrollbar-width: none;
}
</style>
