<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { attributeSetService } from '../services/attributeSetService'
import { attributeService } from '../../attributes/services/attributeService'
import SetBuilder from '../components/SetBuilder.vue'
import type { AttributeSet } from '../types'
import type { Attribute } from '../../attributes/types'

const route = useRoute()
const router = useRouter()

const isLoading = ref(true)
const initialSet = ref<AttributeSet | undefined>(undefined)
const allAttributes = ref<Attribute[]>([])

const isEdit = route.params.id !== undefined

const fetchData = async () => {
  isLoading.value = true
  
  // Parallel fetch
  const promises: Promise<any>[] = [attributeService.getAll()]
  if (isEdit) {
      promises.push(attributeSetService.getById(Number(route.params.id)))
  }
  
  const [attrs, set] = await Promise.all(promises)
  
  allAttributes.value = attrs
  if (set) initialSet.value = set
  
  isLoading.value = false
}

const handleSave = async (set: AttributeSet) => {
    try {
        if (isEdit) {
            await attributeSetService.save(set)
        } else {
            await attributeSetService.create(set)
        }
        // Show notification (mock)
        alert('Lưu thành công!')
        router.push({ name: 'admin-catalog-attribute-sets' })
    } catch (e) {
        console.error(e)
        alert('Có lỗi xảy ra')
    }
}

const handleCancel = () => {
    router.push({ name: 'admin-catalog-attribute-sets' })
}

onMounted(() => {
  fetchData()
})
</script>

<template>
  <div class="h-full flex flex-col p-6">
    <AdminPageHeader 
        :title="isEdit ? 'Chỉnh sửa Bộ thuộc tính' : 'Tạo Bộ thuộc tính mới'" 
        description="Kéo thả các thuộc tính vào nhóm tương ứng"
    >
    </AdminPageHeader>

    <div class="flex-1 min-h-0 mt-6">
        <div v-if="isLoading" class="flex justify-center items-center h-full">
            <div class="animate-spin w-8 h-8 border-4 border-primary border-t-transparent rounded-full"></div>
        </div>
        
        <SetBuilder 
            v-else
            :initialSet="initialSet"
            :allAttributes="allAttributes"
            @save="handleSave"
            @cancel="handleCancel"
        />
    </div>
  </div>
</template>
