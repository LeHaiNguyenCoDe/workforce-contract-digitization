<template>
    <Teleport to="body">
        <div v-if="visible" class="modal-backdrop fade show"></div>
        <div v-if="visible" class="modal fade show d-block" tabindex="-1">
            <div class="modal-dialog modal-lg modal-dialog-centered">
                <div class="modal-content border-0 shadow-lg">
                    <!-- Header -->
                    <div class="modal-header border-bottom">
                        <h5 class="modal-title fs-6 fw-bold">Add new tab Task</h5>
                        <button type="button" class="btn-close" @click="close"></button>
                    </div>
                    
                    <!-- Body -->
                    <div class="modal-body p-4 max-h-600 overflow-y-auto custom-scrollbar">
                        <!-- Tab Name -->
                        <div class="mb-4">
                            <label class="form-label fs-sm fw-medium">Tab name<span class="text-danger">*</span></label>
                            <input type="text" class="form-control" v-model="form.name" placeholder="Tab name">
                        </div>

                        <!-- Filters Section -->
                        <div class="mb-3">
                            <div 
                                class="d-flex align-items-center gap-2 text-warning cursor-pointer user-select-none"
                                @click="isFiltersOpen = !isFiltersOpen"
                            >
                                <DIcon 
                                    name="chevron-down" 
                                    size="16" 
                                    class="transition-transform"
                                    :class="{ 'rotate-180': isFiltersOpen }"
                                />
                                <span class="fw-bold fs-sm">Bộ lọc</span>
                            </div>
                        </div>

                        <div v-show="isFiltersOpen" class="filter-section">
                            <div class="row g-3 mb-3">
                                <div class="col-md-6">
                                    <label class="form-label fs-xs text-muted">Default menu</label>
                                    <select class="form-select fs-sm" v-model="form.defaultMenu">
                                        <option value="">Choose menu</option>
                                        <option v-for="opt in MENU_OPTIONS" :key="opt.value" :value="opt.value">{{ opt.label }}</option>
                                    </select>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fs-xs text-muted">Default tab</label>
                                    <select class="form-select fs-sm" v-model="form.defaultTab">
                                        <option value="">Choose tab</option>
                                        <option v-for="tab in DASHBOARD_TABS" :key="tab.value" :value="tab.value">{{ tab.label }}</option>
                                    </select>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fs-sm">Date created <span class="text-muted fw-normal">equals</span></label>
                                <flat-pickr v-model="form.dateCreated" :config="dateConfig" class="form-control" placeholder="dd/mm/yyyy" />
                            </div>

                            <div class="mb-3">
                                <label class="form-label fs-sm">Priority <span class="text-muted fw-normal">in</span></label>
                                <Multiselect
                                    v-model="form.priority"
                                    :options="PRIORITY_OPTIONS"
                                    mode="multiple"
                                    placeholder="Choose many"
                                    class="custom-multiselect"
                                />
                            </div>

                             <div class="mb-3">
                                <label class="form-label fs-sm">Task group <span class="text-muted fw-normal">in</span></label>
                                <Multiselect
                                    v-model="form.taskGroup"
                                    :options="TASK_GROUP_OPTIONS"
                                    mode="multiple"
                                    placeholder="Choose many"
                                    class="custom-multiselect"
                                />
                            </div>

                            <div class="mb-3">
                                <label class="form-label fs-sm">Assignee <span class="text-muted fw-normal">in</span></label>
                                <Multiselect
                                    v-model="form.assignee"
                                    :options="ASSIGNEE_OPTIONS"
                                    mode="multiple"
                                    :searchable="true"
                                    placeholder="Search"
                                    class="custom-multiselect"
                                />
                            </div>

                            <div class="mb-3">
                                <label class="form-label fs-sm">Department <span class="text-muted fw-normal">in</span></label>
                                <Multiselect
                                    v-model="form.department"
                                    :options="DEPARTMENT_OPTIONS"
                                    mode="multiple"
                                    placeholder="Choose many"
                                    class="custom-multiselect"
                                />
                            </div>

                            <div class="mb-3">
                                <label class="form-label fs-sm">Estimated start date <span class="text-muted fw-normal">equals</span></label>
                                <flat-pickr v-model="form.startDate" :config="dateConfig" class="form-control" placeholder="dd/mm/yyyy" />
                            </div>

                             <div class="mb-3">
                                <label class="form-label fs-sm">Estimated end date <span class="text-muted fw-normal">equals</span></label>
                                <flat-pickr v-model="form.endDate" :config="dateConfig" class="form-control" placeholder="dd/mm/yyyy" />
                            </div>
                        </div>
                    </div>

                    <!-- Footer -->
                    <div class="modal-footer bg-light border-top">
                        <button type="button" class="btn btn-outline-secondary fs-sm px-4" @click="close">CANCEL</button>
                        <button type="button" class="btn btn-warning text-white fs-sm px-4 fw-medium" @click="save">SAVE</button>
                    </div>
                </div>
            </div>
        </div>
    </Teleport>
</template>

<script setup lang="ts">
import { ref, reactive } from 'vue'
import FlatPickr from 'vue-flatpickr-component'
import Multiselect from '@vueform/multiselect'
import { DASHBOARD_TABS, PRIORITY_OPTIONS, TASK_GROUP_OPTIONS, ASSIGNEE_OPTIONS, DEPARTMENT_OPTIONS, MENU_OPTIONS } from '../configs/constants'
import DIcon from '../../../../components/common/DIcon.vue'
import 'flatpickr/dist/flatpickr.css'
import '@vueform/multiselect/themes/default.css'

defineProps<{
    visible: boolean
}>()

const emit = defineEmits<{
    (e: 'update:visible', value: boolean): void
    (e: 'save', data: any): void
}>()

const isFiltersOpen = ref(true)

const form = reactive({
    name: '',
    defaultMenu: '',
    defaultTab: '',
    dateCreated: null,
    priority: [],
    taskGroup: [],
    assignee: [],
    department: [],
    startDate: null,
    endDate: null
})

const dateConfig = {
    dateFormat: 'd/m/Y',
    allowInput: true
}

const close = () => {
    emit('update:visible', false)
}

const save = () => {
    // Basic validation
    if (!form.name) return
    emit('save', { ...form })
    close()
}
</script>

<style scoped>
.modal-backdrop {
    background-color: rgba(0, 0, 0, 0.5);
    z-index: 1060;
}
.modal {
    z-index: 1070;
}

.max-h-600 {
    max-height: 600px;
}

.fs-sm {
    font-size: 0.875rem;
}

.fs-xs {
    font-size: 0.75rem;
}

.rotate-180 {
    transform: rotate(180deg);
}

.custom-multiselect {
    --ms-tag-bg: #f97316;
    --ms-tag-color: #fff;
    --ms-ring-color: #f9731630;
    font-size: 0.875rem;
}

/* Custom Scrollbar */
.custom-scrollbar::-webkit-scrollbar {
    width: 6px;
}
.custom-scrollbar::-webkit-scrollbar-track {
    background: #f1f1f1;
}
.custom-scrollbar::-webkit-scrollbar-thumb {
    background: #ccc;
    border-radius: 4px;
}
</style>
