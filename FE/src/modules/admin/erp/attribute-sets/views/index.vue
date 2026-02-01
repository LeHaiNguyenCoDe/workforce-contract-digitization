<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { attributeSetService } from '../services/attributeSetService'
import type { AttributeSet } from '../types'
import { useRouter } from 'vue-router'

const router = useRouter()
const sets = ref<AttributeSet[]>([])
const isLoading = ref(true)

const fetchSets = async () => {
  isLoading.value = true
  sets.value = await attributeSetService.getAll()
  isLoading.value = false
}

const handleCreate = () => {
    router.push({ name: 'admin-catalog-attribute-sets-create' })
}

const handleEdit = (id: number) => {
    router.push({ name: 'admin-catalog-attribute-sets-edit', params: { id } })
}

onMounted(() => {
  fetchSets()
})
</script>

<template>
  <div class="h-full flex flex-col p-6">
    <AdminPageHeader 
        title="Bộ Thuộc tính (Attribute Sets)" 
        description="Định nghĩa các template thuộc tính cho từng dòng sản phẩm"
    >
        <template #actions>
            <DButton @click="handleCreate">
                <i class="ri-add-line mr-2"></i> Tạo Bộ thuộc tính
            </DButton>
        </template>
    </AdminPageHeader>

    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6 mt-6 pb-6 overflow-y-auto custom-scrollbar">
        <!-- New Set Card -->
        <div 
            @click="handleCreate"
            class="min-h-[160px] border-2 border-dashed border-white/10 rounded-xl flex flex-col items-center justify-center text-slate-500 hover:border-white/20 hover:text-slate-300 cursor-pointer transition-colors"
        >
            <i class="ri-add-circle-line text-4xl mb-2"></i>
            <span class="font-medium">Tạo mới</span>
        </div>

        <!-- Set Cards -->
        <div 
            v-for="set in sets" 
            :key="set.id" 
            class="bg-dark-800 rounded-xl border border-white/10 p-5 flex flex-col group hover:border-primary/50 transition-colors"
        >
            <div class="flex items-center justify-between mb-3">
                <i class="ri-file-list-3-fill text-2xl text-primary/80"></i>
                 <div class="flex gap-1" @click.stop>
                     <button @click="handleEdit(set.id)" class="w-7 h-7 rounded hover:bg-white/10 text-slate-400 hover:text-white flex items-center justify-center">
                         <i class="ri-pencil-line"></i>
                     </button>
                     <button class="w-7 h-7 rounded hover:bg-error/10 text-slate-400 hover:text-error flex items-center justify-center">
                         <i class="ri-delete-bin-line"></i>
                     </button>
                 </div>
            </div>

            <h3 class="text-lg font-bold text-white mb-1">{{ set.name }}</h3>
            <p class="text-sm text-slate-400 mb-4">{{ set.groups.length }} nhóm thuộc tính</p>
            
            <div class="mt-auto pt-3 border-t border-white/5 flex flex-wrap gap-2">
                <span v-for="g in set.groups.slice(0, 3)" :key="g.id" class="px-2 py-1 rounded bg-dark-900 border border-white/5 text-[10px] text-slate-400">
                    {{ g.name }} ({{ g.attribute_ids.length }})
                </span>
                <span v-if="set.groups.length > 3" class="px-2 py-1 rounded bg-dark-900 border border-white/5 text-[10px] text-slate-500">
                    +{{ set.groups.length - 3 }}
                </span>
            </div>
        </div>
    </div>
  </div>
</template>
