<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { categoryService } from '../services/categoryService'
import type { Category } from '../types'
import CategoryTree from '../components/CategoryTree.vue'

const isLoading = ref(true)
const categories = ref<Category[]>([])
const selectedCategory = ref<Category | null>(null)

// Actions
const fetchCategories = async () => {
  isLoading.value = true
  categories.value = await categoryService.getTree()
  isLoading.value = false
}

const handleSelect = (category: Category) => {
  selectedCategory.value = category
}

const handleCreate = () => {
    selectedCategory.value = {
        id: 0,
        parent_id: null,
        name: { en: '', vi: '' },
        slug: '',
        level: 1,
        position: 0,
        is_active: true,
        is_visible_on_menu: true
    }
}

onMounted(() => {
  fetchCategories()
})
</script>

<template>
  <div class="h-full flex flex-col p-6">
    <AdminPageHeader 
        title="Quản lý Danh mục" 
        description="Quản lý cây danh mục sản phẩm, thuộc tính và hiển thị đa kênh"
    >
        <template #actions>
            <DButton @click="handleCreate">
                <i class="ri-add-line mr-2"></i> Tạo Danh mục gốc
            </DButton>
        </template>
    </AdminPageHeader>

    <div class="flex-1 min-h-0 flex gap-6 mt-6">
        <!-- Left: Tree -->
        <div class="w-1/3 min-w-[300px] bg-dark-800 rounded-xl border border-white/10 flex flex-col">
            <div class="p-4 border-b border-white/5 flex items-center justify-between">
                <h3 class="font-bold text-white">Cây danh mục</h3>
                <button class="text-xs text-primary hover:underline">Mở rộng tất cả</button>
            </div>
            <div class="flex-1 overflow-y-auto p-4 custom-scrollbar">
                <CategoryTree 
                    v-if="!isLoading" 
                    :categories="categories" 
                    :activeId="selectedCategory?.id"
                    @select="handleSelect" 
                />
                <div v-else class="flex justify-center p-4">
                    <div class="animate-spin w-6 h-6 border-2 border-primary border-t-transparent rounded-full"></div>
                </div>
            </div>
        </div>

        <!-- Right: Detail Form -->
        <div class="flex-1 bg-dark-800 rounded-xl border border-white/10 flex flex-col">
             <div v-if="selectedCategory" class="p-6 h-full overflow-y-auto custom-scrollbar">
                <div class="flex items-center justify-between mb-6">
                    <h2 class="text-xl font-bold text-white">
                        <span v-if="selectedCategory.id">Chỉnh sửa: {{ selectedCategory.name.vi }}</span>
                        <span v-else>Tạo Danh mục mới</span>
                    </h2>
                    <div class="flex gap-2">
                        <DButton variant="secondary" size="sm" v-if="selectedCategory.id">Xem trên Web</DButton>
                        <DButton variant="primary" size="sm">Lưu thay đổi</DButton>
                    </div>
                </div>

                <!-- Tabs Placeholder -->
                <div class="border-b border-white/10 mb-6">
                    <div class="flex gap-6">
                        <button class="pb-3 border-b-2 border-primary text-primary font-medium text-sm">Thông tin chung</button>
                        <button class="pb-3 border-b-2 border-transparent text-slate-400 hover:text-white font-medium text-sm">Thuộc tính (Attributes)</button>
                        <button class="pb-3 border-b-2 border-transparent text-slate-400 hover:text-white font-medium text-sm">SEO & Metadata</button>
                        <button class="pb-3 border-b-2 border-transparent text-slate-400 hover:text-white font-medium text-sm">Hiển thị (Display)</button>
                    </div>
                </div>

                <!-- Form Content (General) -->
                <div class="space-y-6 max-w-3xl">
                    <div class="grid grid-cols-2 gap-4">
                        <div class="space-y-1">
                            <label class="text-sm font-medium text-slate-300">Tên Tiếng Việt <span class="text-error">*</span></label>
                            <input v-model="selectedCategory.name.vi" type="text" class="form-input w-full" />
                        </div>
                         <div class="space-y-1">
                            <label class="text-sm font-medium text-slate-300">Tên Tiếng Anh</label>
                            <input v-model="selectedCategory.name.en" type="text" class="form-input w-full" />
                        </div>
                    </div>

                    <div class="space-y-1">
                        <label class="text-sm font-medium text-slate-300">Đường dẫn (Slug)</label>
                        <div class="flex">
                            <span class="inline-flex items-center px-3 rounded-l-lg border border-r-0 border-white/10 bg-dark-900 text-slate-500 text-sm">.../danh-muc/</span>
                            <input v-model="selectedCategory.slug" type="text" class="form-input w-full rounded-l-none" />
                        </div>
                    </div>
                    
                    <div class="grid grid-cols-2 gap-4">
                        <div class="flex items-center justify-between p-4 rounded-lg bg-dark-900 border border-white/5">
                            <div>
                                <h4 class="text-sm font-medium text-white">Hoạt động</h4>
                                <p class="text-xs text-slate-500">Hiển thị trên hệ thống</p>
                            </div>
                            <input type="checkbox" v-model="selectedCategory.is_active" class="toggle toggle-primary" />
                        </div>
                         <div class="flex items-center justify-between p-4 rounded-lg bg-dark-900 border border-white/5">
                            <div>
                                <h4 class="text-sm font-medium text-white">Hiển thị Menu</h4>
                                <p class="text-xs text-slate-500">Xuất hiện trên Mega Menu</p>
                            </div>
                            <input type="checkbox" v-model="selectedCategory.is_visible_on_menu" class="toggle toggle-primary" />
                        </div>
                    </div>
                </div>

             </div>
             
             <!-- Empty State -->
             <div v-else class="flex-1 flex flex-col items-center justify-center text-slate-500">
                <i class="ri-node-tree text-6xl mb-4 opacity-20"></i>
                <p>Chọn một danh mục để chỉnh sửa hoặc tạo mới</p>
             </div>
        </div>
    </div>
  </div>
</template>
