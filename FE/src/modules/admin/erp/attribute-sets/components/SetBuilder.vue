<script setup lang="ts">
import { ref, computed } from 'vue'
import type { AttributeSet, AttributeGroup } from '../types'
import type { Attribute } from '../../attributes/types'

const props = defineProps<{
  initialSet?: AttributeSet
  allAttributes: Attribute[]
}>()

const emit = defineEmits<{
  (e: 'save', set: AttributeSet): void
  (e: 'cancel'): void
}>()

// State
const setName = ref(props.initialSet?.name || '')
const groups = ref<AttributeGroup[]>(
    props.initialSet?.groups ? JSON.parse(JSON.stringify(props.initialSet.groups)) : []
)

// Helper methods 
// Since we don't have hydration in mock service, we need to map IDs to Attributes
// In real app, the backend would return hydrated or we hydrate in store.
const getAttributeById = (id: number) => props.allAttributes.find(a => a.id === id)

// Computed: Unassigned Attributes
const unassignedAttributes = computed(() => {
    const assignedIds = new Set<number>()
    groups.value.forEach(g => g.attribute_ids.forEach(id => assignedIds.add(id)))
    return props.allAttributes.filter(a => !assignedIds.has(a.id))
})

// Actions: Groups
const addGroup = () => {
    const newId = Date.now() // Temp ID
    groups.value.push({
        id: newId,
        name: `Nhóm mới ${groups.value.length + 1}`,
        position: groups.value.length,
        attribute_ids: []
    })
}

const removeGroup = (index: number) => {
    // Return attributes to unassigned before deleting? No need, computed handles it.
    groups.value.splice(index, 1)
}

// Actions: Attributes
// Simple click-to-move for now instead of complex HTML5 DnD code bloat
const assignAttribute = (attrId: number, groupIndex: number) => {
    groups.value[groupIndex].attribute_ids.push(attrId)
}

const unassignAttribute = (attrId: number, groupIndex: number) => {
     const g = groups.value[groupIndex]
     const idx = g.attribute_ids.indexOf(attrId)
     if (idx > -1) g.attribute_ids.splice(idx, 1)
}

const handleSave = () => {
    if (!setName.value.trim()) return alert('Vui lòng nhập tên Bộ thuộc tính')
    if (groups.value.length === 0) return alert('Vui lòng tạo ít nhất 1 nhóm')

    const set: AttributeSet = {
        id: props.initialSet?.id || 0,
        name: setName.value,
        groups: groups.value
    }
    emit('save', set)
}
</script>

<template>
    <div class="h-full flex flex-col">
        <!-- Toolbar -->
        <div class="flex items-center justify-between mb-6 p-4 bg-dark-800 rounded-xl border border-white/10">
            <div class="flex-1 mr-4">
                <label class="text-xs font-bold text-slate-500 uppercase block mb-1">Tên Bộ thuộc tính</label>
                <input v-model="setName" type="text" class="form-input w-full text-lg font-bold" placeholder="VD: Điện thoại, Laptop..." />
            </div>
            <div class="flex gap-2">
                <DButton variant="secondary" @click="emit('cancel')">Hủy bỏ</DButton>
                <DButton @click="handleSave">Lưu cấu hình</DButton>
            </div>
        </div>

        <div class="flex-1 min-h-0 flex gap-6">
            <!-- Left: Groups -->
            <div class="flex-1 bg-dark-800 rounded-xl border border-white/10 flex flex-col">
                <div class="p-4 border-b border-white/10 flex items-center justify-between bg-dark-900 rounded-t-xl">
                    <h3 class="font-bold text-white">Cấu trúc Nhóm (Groups)</h3>
                    <button @click="addGroup" class="text-primary hover:text-primary-light text-sm font-bold flex items-center">
                        <i class="ri-add-circle-line mr-1"></i> Thêm nhóm
                    </button>
                </div>
                
                <div class="flex-1 overflow-y-auto p-4 space-y-4 custom-scrollbar">
                    <div v-for="(group, gIndex) in groups" :key="group.id" class="bg-dark-900 border border-white/5 rounded-lg p-3">
                         <div class="flex items-center justify-between mb-3">
                             <input v-model="group.name" class="bg-transparent border-b border-white/10 focus:border-primary px-1 py-0.5 text-sm font-bold text-white w-full mr-2" />
                             <button @click="removeGroup(gIndex)" class="text-slate-500 hover:text-error">
                                 <i class="ri-close-circle-line"></i>
                             </button>
                         </div>
                         
                         <!-- Assigned List -->
                         <div class="space-y-2 min-h-[40px] bg-dark-800/50 rounded p-2">
                             <div 
                                v-for="attrId in group.attribute_ids" 
                                :key="attrId"
                                class="flex items-center justify-between bg-dark-800 border border-white/10 rounded px-3 py-2 text-sm text-slate-300"
                            >
                                <span class="flex items-center">
                                    <i class="ri-drag-move-2-line mr-2 text-slate-600 cursor-move"></i>
                                    {{ getAttributeById(attrId)?.label.vi || 'Unknown' }}
                                    <span class="text-xs text-slate-500 ml-2 font-mono">{{ getAttributeById(attrId)?.code }}</span>
                                </span>
                                <button @click="unassignAttribute(attrId, gIndex)" class="text-slate-500 hover:text-error">
                                    <i class="ri-close-line"></i>
                                </button>
                             </div>
                             
                             <div v-if="group.attribute_ids.length === 0" class="text-center text-xs text-slate-600 py-2">
                                 Kéo thuộc tính vào đây hoặc chọn từ danh sách bên phải
                             </div>
                         </div>
                    </div>
                </div>
            </div>

            <!-- Right: Unassigned -->
            <div class="w-1/3 min-w-[300px] bg-dark-800 rounded-xl border border-white/10 flex flex-col">
                 <div class="p-4 border-b border-white/10 bg-dark-900 rounded-t-xl">
                    <h3 class="font-bold text-white">Thuộc tính chưa gán</h3>
                    <p class="text-xs text-slate-500 mt-1">Chọn để thêm vào nhóm cuối cùng</p>
                </div>
                 <div class="flex-1 overflow-y-auto p-4 custom-scrollbar">
                     <div class="space-y-2">
                         <div 
                            v-for="attr in unassignedAttributes" 
                            :key="attr.id"
                            class="flex items-center justify-between bg-dark-900 border border-white/5 hover:border-primary/50 rounded px-3 py-3 cursor-pointer group transition-colors"
                            @click="groups.length > 0 && assignAttribute(attr.id, groups.length - 1)"
                         >
                             <div>
                                 <div class="text-sm font-medium text-white">{{ attr.label.vi }}</div>
                                 <div class="text-xs text-slate-500 font-mono">{{ attr.code }}</div>
                             </div>
                             <i class="ri-add-line text-slate-500 group-hover:text-primary"></i>
                         </div>
                         
                         <div v-if="unassignedAttributes.length === 0" class="text-center py-8 text-slate-500">
                             <i class="ri-check-double-line text-3xl mb-2"></i>
                             <p>Tất cả thuộc tính đã được gán</p>
                         </div>
                     </div>
                 </div>
            </div>
        </div>
    </div>
</template>
