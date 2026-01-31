<template>
    <Teleport to="body">
        <div v-if="visible" class="modal-backdrop fade show"></div>
        <div v-if="visible" class="modal fade show d-block" tabindex="-1">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content border-0 shadow-lg">
                    <div class="modal-header border-bottom">
                        <h5 class="modal-title fs-6 fw-bold">Customize tabs Task</h5>
                        <button type="button" class="btn-close" @click="close"></button>
                    </div>
                    
                    <div class="modal-body p-0 max-h-400 overflow-y-auto custom-scrollbar">
                        <div 
                            v-for="tab in localTabs" 
                            :key="tab.value"
                            class="d-flex align-items-center justify-content-between px-3 py-3 border-bottom"
                        >
                            <div class="d-flex align-items-center gap-2">
                                <span class="text-secondary cursor-move">
                                    <DIcon name="grip-vertical" size="16" />
                                </span>
                                <span class="fs-sm">{{ tab.label }}</span>
                            </div>
                            
                            <div class="form-check form-switch">
                                <input 
                                    class="form-check-input" 
                                    type="checkbox" 
                                    :checked="tab.visible"
                                    @change="toggleTab(tab.value)"
                                    :disabled="tab.locked"
                                    style="cursor: pointer;"
                                >
                            </div>
                        </div>
                    </div>

                    <div class="modal-footer justify-content-between bg-light">
                        <button type="button" class="btn btn-link text-warning text-decoration-none fw-bold fs-sm p-0">
                            DEFAULT
                        </button>
                        <div class="d-flex gap-2">
                            <button type="button" class="btn btn-outline-secondary fs-sm" @click="$emit('new-tab')">NEW TAB</button>
                            <button type="button" class="btn btn-warning text-white fs-sm px-4" @click="save">SUBMIT</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </Teleport>
</template>

<script setup lang="ts">
import { ref, watch, toRefs } from 'vue'
import type { TabConfig } from '../types'

const props = defineProps<{
    visible: boolean
    tabs: TabConfig[]
}>()

const emit = defineEmits<{
    (e: 'update:visible', value: boolean): void
    (e: 'save', tabs: TabConfig[]): void
    (e: 'new-tab'): void
}>()

const { visible, tabs: propTabs } = toRefs(props)
const localTabs = ref<TabConfig[]>([])

// Initialize local state
watch(propTabs, (newTabs) => {
    localTabs.value = JSON.parse(JSON.stringify(newTabs))
}, { immediate: true, deep: true })

const close = () => {
    emit('update:visible', false)
}

const toggleTab = (value: string) => {
    const tab = localTabs.value.find(t => t.value === value)
    if (tab && !tab.locked) {
        tab.visible = !tab.visible
    }
}

const save = () => {
    emit('save', localTabs.value)
}
</script>

<style scoped>
.modal-backdrop {
    background-color: rgba(0, 0, 0, 0.5);
    z-index: 1040;
}
.modal {
    z-index: 1050;
}

.fs-sm {
    font-size: 0.875rem;
}

.cursor-move {
    cursor: grab;
    color: #cbd5e1;
}

.cursor-move:hover {
    color: #94a3b8;
}

.max-h-400 {
    max-height: 400px;
}

.form-check-input:checked {
    background-color: #f97316;
    border-color: #f97316;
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
</style>
