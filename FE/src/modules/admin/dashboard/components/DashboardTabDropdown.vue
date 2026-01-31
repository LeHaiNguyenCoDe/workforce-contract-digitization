<template>
    <div class="dashboard-tab-dropdown shadow-sm rounded-3 border bg-white py-2" v-if="isOpen">
        <div class="max-h-300 overflow-y-auto custom-scrollbar">
            <div 
                v-for="tab in tabs" 
                :key="tab.value"
                class="dropdown-item px-3 py-2 d-flex align-items-center justify-content-between cursor-pointer"
                :class="{ 'active': modelValue === tab.value }"
                @click="selectTab(tab.value)"
            >
                <div class="d-flex align-items-center gap-2">
                    <span class="fs-sm fw-medium">{{ tab.label }}</span>
                    <span class="text-muted fs-xs" v-if="tab.count !== undefined">({{ tab.count }})</span>
                </div>
                <div v-if="modelValue === tab.value" class="text-primary">
                    <DIcon name="check" size="16" />
                </div>
            </div>
        </div>
        
        <div class="border-top mt-2 pt-2 px-3">
            <button 
                class="btn btn-link text-decoration-none p-0 d-flex align-items-center gap-2 text-secondary w-100"
                @click="$emit('customize')"
            >
                <DIcon name="edit" size="16" />
                <span class="fs-sm">Customize</span>
            </button>
        </div>
    </div>
</template>

<script setup lang="ts">
import { toRefs } from 'vue'
import type { DashboardTab, TabConfig } from '../types'
import DIcon from '@/components/common/DIcon.vue'

const props = defineProps<{
    isOpen: boolean
    modelValue: DashboardTab | string
    tabs: TabConfig[]
}>()

const emit = defineEmits<{
    (e: 'select', value: DashboardTab | string): void
    (e: 'customize'): void
}>()

const { isOpen, modelValue, tabs } = toRefs(props)

const selectTab = (value: DashboardTab | string) => {
    emit('select', value)
}
</script>

<style scoped>
.dashboard-tab-dropdown {
    position: absolute;
    top: 100%;
    left: 0;
    width: 280px;
    z-index: 1050;
    margin-top: 0.5rem;
    animation: fadeIn 0.2s ease;
}

.dropdown-item {
    transition: background-color 0.2s;
    cursor: pointer;
}

.dropdown-item:hover {
    background-color: #f8f9fa;
}

.dropdown-item.active {
    background-color: #fff7ed; /* Light orange bg */
    color: #f97316;
}

.max-h-300 {
    max-height: 300px;
}

.fs-sm {
    font-size: 0.875rem;
}

.fs-xs {
    font-size: 0.75rem;
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(-10px); }
    to { opacity: 1; transform: translateY(0); }
}

/* Custom Scrollbar */
.custom-scrollbar::-webkit-scrollbar {
    width: 4px;
}
.custom-scrollbar::-webkit-scrollbar-track {
    background: #f1f1f1;
}
.custom-scrollbar::-webkit-scrollbar-thumb {
    background: #ccc;
    border-radius: 4px;
}
.custom-scrollbar::-webkit-scrollbar-thumb:hover {
    background: #999;
}
</style>
