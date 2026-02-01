<template>
  <div v-if="show" class="modal fade show d-block" tabindex="-1">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title">
            <i class="ri-file-text-line me-2"></i>
            {{ $t('activity.create_note') }}
          </h5>
          <button @click="close" type="button" class="btn-close"></button>
        </div>
        <div class="modal-body">
          <form @submit.prevent="handleSubmit">
            <div class="mb-3">
              <label class="form-label">{{ $t('activity.note_title') }} *</label>
              <input v-model="formData.title" type="text" class="form-control" required />
            </div>

            <div class="mb-3">
              <label class="form-label">{{ $t('activity.note_content') }} *</label>
              <textarea v-model="formData.content" class="form-control" rows="8" required></textarea>
            </div>

            <div class="mb-3">
              <label class="form-label">{{ $t('activity.tags') }}</label>
              <input v-model="tagsInput" type="text" class="form-control" placeholder="tag1, tag2, tag3" />
              <small class="text-muted">{{ $t('activity.tags_hint') }}</small>
            </div>
          </form>
        </div>
        <div class="modal-footer">
          <button @click="close" type="button" class="btn btn-secondary">
            {{ $t('common.cancel') }}
          </button>
          <button @click="handleSubmit" type="button" class="btn btn-primary">
            <i class="ri-save-line me-1"></i>
            {{ $t('common.save') }}
          </button>
        </div>
      </div>
    </div>
  </div>
  <div v-if="show" class="modal-backdrop fade show"></div>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue'

const props = defineProps<{
  show: boolean
  relatedToType: string
  relatedToId: number
}>()

const emit = defineEmits<{
  'close': []
  'save': [data: any]
}>()

const formData = ref({
  title: '',
  content: ''
})

const tagsInput = ref('')

const tags = computed(() => {
  return tagsInput.value
    .split(',')
    .map(tag => tag.trim())
    .filter(tag => tag.length > 0)
})

const close = () => {
  emit('close')
}

const handleSubmit = () => {
  emit('save', {
    type: 'note',
    title: formData.value.title,
    description: formData.value.content,
    related_to_type: props.relatedToType,
    related_to_id: props.relatedToId,
    metadata: {
      tags: tags.value
    }
  })
}
</script>

<style scoped>
.modal.show {
  background: rgba(0, 0, 0, 0.5);
}
</style>
