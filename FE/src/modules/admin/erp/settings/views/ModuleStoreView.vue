<script setup lang="ts">
import { ref, computed } from 'vue'
import type { ModuleManifest } from '@/types/module'

// Import manifests manually for now (In real app, auto-discovery or API needed)
// This is a simulation since we can't easily dynamic import all manifest.ts files in client-side without Vite glob
import catalogManifest from '../../categories/manifest'
import attributesManifest from '../../attributes/manifest'
import salesManifest from '../../sales/manifest'
import stocktakesManifest from '../../stocktakes/manifest'
import employeesManifest from '../../employees/manifest'

const modules = ref<ModuleManifest[]>([
    catalogManifest,
    attributesManifest,
    salesManifest,
    stocktakesManifest,
    employeesManifest
])

const searchQuery = ref('')
const categoryFilter = ref('all')

const categories = [
    { id: 'all', label: 'Tất cả' },
    { id: 'erp', label: 'ERP & Bán hàng' },
    { id: 'hrm', label: 'Nhân sự' },
    { id: 'system', label: 'Hệ thống' }
]

const filteredModules = computed(() => {
    return modules.value.filter(m => {
        const matchSearch = m.name.toLowerCase().includes(searchQuery.value.toLowerCase()) || 
                            m.description.toLowerCase().includes(searchQuery.value.toLowerCase())
        const matchCat = categoryFilter.value === 'all' || m.category === categoryFilter.value
        return matchSearch && matchCat
    })
})
</script>

<template>
  <div class="h-full flex flex-col p-6">
    <AdminPageHeader 
        title="Kho Ứng dụng & Mô-đun" 
        description="Quản lý, kích hoạt và cập nhật các phân hệ trong hệ thống"
    >
        <template #actions>
            <DButton variant="secondary">
                <i class="ri-refresh-line mr-2"></i> Kiểm tra cập nhật
            </DButton>
        </template>
    </AdminPageHeader>

    <!-- Filter Bar -->
    <div class="mt-6 flex gap-4 items-center bg-dark-800 p-4 rounded-xl border border-white/10">
        <div class="relative flex-1 max-w-md">
            <i class="ri-search-line absolute left-3 top-1/2 -translate-y-1/2 text-slate-500"></i>
            <input 
                v-model="searchQuery" 
                type="text" 
                placeholder="Tìm kiếm mô-đun..." 
                class="form-input pl-10 w-full"
            />
        </div>
        <div class="flex gap-2">
            <button 
                v-for="cat in categories" 
                :key="cat.id"
                @click="categoryFilter = cat.id"
                class="px-4 py-2 rounded-lg text-sm font-medium transition-colors"
                :class="categoryFilter === cat.id ? 'bg-primary text-white' : 'bg-dark-900 text-slate-400 hover:text-white'"
            >
                {{ cat.label }}
            </button>
        </div>
    </div>

    <!-- Grid -->
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6 mt-6 pb-6 overflow-y-auto custom-scrollbar">
        <div 
            v-for="mod in filteredModules" 
            :key="mod.id" 
            class="bg-dark-800 rounded-xl border border-white/10 p-5 flex flex-col group hover:border-primary/50 transition-colors"
        >
            <div class="flex items-start justify-between mb-4">
                <div class="w-12 h-12 rounded-lg bg-dark-900 flex items-center justify-center text-2xl text-primary border border-white/5">
                    <i :class="mod.icon || 'ri-box-3-line'"></i>
                </div>
                <div class="flex items-center gap-2">
                    <span v-if="mod.active" class="px-2 py-0.5 rounded text-[10px] font-bold bg-success/10 text-success uppercase">Installed</span>
                    <span v-else class="px-2 py-0.5 rounded text-[10px] font-bold bg-slate-700 text-slate-400 uppercase">Disabled</span>
                </div>
            </div>

            <h3 class="text-lg font-bold text-white mb-1">{{ mod.name }}</h3>
            <p class="text-sm text-slate-400 flex-1 mb-4 line-clamp-2">{{ mod.description }}</p>

            <div class="flex items-center justify-between pt-4 border-t border-white/5">
                 <div class="text-xs text-slate-500">v{{ mod.version }} by {{ mod.author?.name }}</div>
                 <div class="flex gap-2">
                     <button v-if="mod.configurable" class="w-8 h-8 rounded bg-dark-700 hover:bg-dark-600 text-slate-300 flex items-center justify-center" title="Settings">
                         <i class="ri-settings-4-line"></i>
                     </button>
                     <label class="relative inline-flex items-center cursor-pointer">
                        <input type="checkbox" v-model="mod.active" class="sr-only peer">
                        <div class="w-9 h-5 bg-dark-600 peer-focus:outline-none rounded-full peer peer-checked:after:translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-[2px] after:left-[2px] after:bg-white after:border-gray-300 after:border after:rounded-full after:h-4 after:w-4 after:transition-all peer-checked:bg-primary"></div>
                     </label>
                 </div>
            </div>
            
            <!-- Dependency Warning -->
            <div v-if="mod.dependencies?.length" class="mt-3 pt-3 border-t border-white/5 text-xs text-warning">
                Requires: {{ mod.dependencies.join(', ') }}
            </div>
        </div>
        
        <!-- Add New Placeholder -->
        <div class="border-2 border-dashed border-white/10 rounded-xl p-5 flex flex-col items-center justify-center text-slate-500 hover:border-white/20 hover:text-slate-300 cursor-pointer transition-colors min-h-[200px]">
            <i class="ri-add-circle-line text-4xl mb-2"></i>
            <span class="font-medium">Cài đặt Module mới</span>
            <span class="text-xs mt-1">Upload .zip or git URL</span>
        </div>
    </div>
  </div>
</template>
