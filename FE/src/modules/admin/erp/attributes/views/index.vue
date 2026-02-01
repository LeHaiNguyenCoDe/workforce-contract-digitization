<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { attributeService } from '../services/attributeService'
import type { Attribute } from '../types'

const attributes = ref<Attribute[]>([])
const isLoading = ref(true)

const fetchAttributes = async () => {
  isLoading.value = true
  attributes.value = await attributeService.getAll()
  isLoading.value = false
}

const typeLabels: Record<string, string> = {
    text: 'Văn bản (Text box)',
    textarea: 'Vùng văn bản (Text area)',
    editor: 'Soạn thảo (Rich text)',
    select: 'Menu thả xuống (Select)',
    multiselect: 'Chọn nhiều (Multi-select)',
    date: 'Ngày tháng',
    boolean: 'Có/Không (Yes/No)',
    image: 'Hình ảnh',
    media_gallery: 'Thư viện ảnh'
}

onMounted(() => {
  fetchAttributes()
})
</script>

<template>
  <div class="h-full flex flex-col p-6">
    <AdminPageHeader 
        title="Quản lý Thuộc tính Sản phẩm" 
        description="Định nghĩa các trường dữ liệu động cho sản phẩm (Màu sắc, Kích thước, Cấu hình...)"
    >
        <template #actions>
            <DButton>
                <i class="ri-add-line mr-2"></i> Tạo Thuộc tính mới
            </DButton>
        </template>
    </AdminPageHeader>

    <div class="flex-1 min-h-0 bg-dark-800 rounded-xl border border-white/10 mt-6 flex flex-col">
       <div class="overflow-x-auto custom-scrollbar">
           <table class="w-full">
                <thead class="bg-dark-900 border-b border-white/10 text-left text-xs font-semibold text-slate-400 uppercase tracking-wider">
                    <tr>
                        <th class="px-6 py-4">Mã (Code)</th>
                        <th class="px-6 py-4">Tên hiển thị</th>
                        <th class="px-6 py-4">Loại dữ liệu</th>
                        <th class="px-6 py-4 text-center">Bắt buộc</th>
                        <th class="px-6 py-4 text-center">Bộ lọc (Filter)</th>
                        <th class="px-6 py-4 text-center">Tìm kiếm</th>
                        <th class="px-6 py-4 text-right">Thao tác</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-white/5">
                    <tr v-for="attr in attributes" :key="attr.id" class="hover:bg-white/5 transition-colors">
                        <td class="px-6 py-4 text-sm font-mono text-primary">{{ attr.code }}</td>
                        <td class="px-6 py-4 text-sm text-white font-medium">
                            {{ attr.label.vi }}
                            <div class="text-xs text-slate-500">{{ attr.label.en }}</div>
                        </td>
                         <td class="px-6 py-4 text-sm text-slate-300">
                             {{ typeLabels[attr.type] || attr.type }}
                        </td>
                        <td class="px-6 py-4 text-center">
                            <i v-if="attr.is_required" class="ri-check-line text-success text-lg"></i>
                            <span v-else class="text-slate-600">-</span>
                        </td>
                        <td class="px-6 py-4 text-center">
                            <i v-if="attr.is_filterable" class="ri-filter-3-line text-info text-lg"></i>
                            <span v-else class="text-slate-600">-</span>
                        </td>
                         <td class="px-6 py-4 text-center">
                            <i v-if="attr.is_searchable" class="ri-search-line text-warning text-lg"></i>
                            <span v-else class="text-slate-600">-</span>
                        </td>
                        <td class="px-6 py-4 text-right">
                            <button class="text-slate-400 hover:text-white mr-3">
                                <i class="ri-pencil-line text-lg"></i>
                            </button>
                            <button class="text-slate-400 hover:text-error">
                                <i class="ri-delete-bin-line text-lg"></i>
                            </button>
                        </td>
                    </tr>
                </tbody>
           </table>
           
           <div v-if="!isLoading && attributes.length === 0" class="p-12 text-center text-slate-500">
               <i class="ri-list-settings-line text-4xl mb-3 block opacity-30"></i>
               Chưa có thuộc tính nào được tạo
           </div>
       </div>
    </div>
  </div>
</template>
