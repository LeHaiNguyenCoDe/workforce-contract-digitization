<template>
  <div v-if="show" class="modal fade show d-block" tabindex="-1">
    <div class="modal-dialog modal-lg">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title">
            <i class="ri-mail-line me-2"></i>
            {{ $t('activity.log_email') }}
          </h5>
          <button @click="close" type="button" class="btn-close"></button>
        </div>
        <div class="modal-body">
          <form @submit.prevent="handleSubmit">
            <div class="row g-3">
              <div class="col-md-6">
                <label class="form-label">{{ $t('activity.direction') }} *</label>
                <select v-model="formData.direction" class="form-select" required>
                  <option value="inbound">{{ $t('activity.inbound') }}</option>
                  <option value="outbound">{{ $t('activity.outbound') }}</option>
                </select>
              </div>

              <div class="col-md-6">
                <label class="form-label">{{ $t('activity.from') }} *</label>
                <input v-model="formData.from" type="email" class="form-control" required />
              </div>

              <div class="col-md-12">
                <label class="form-label">{{ $t('activity.to') }} *</label>
                <input v-model="formData.to" type="email" class="form-control" required />
              </div>

              <div class="col-md-6">
                <label class="form-label">{{ $t('activity.cc') }}</label>
                <input v-model="formData.cc" type="text" class="form-control" />
              </div>

              <div class="col-md-6">
                <label class="form-label">{{ $t('activity.bcc') }}</label>
                <input v-model="formData.bcc" type="text" class="form-control" />
              </div>

              <div class="col-md-12">
                <label class="form-label">{{ $t('activity.subject') }} *</label>
                <input v-model="formData.subject" type="text" class="form-control" required />
              </div>

              <div class="col-md-12">
                <label class="form-label">{{ $t('activity.body') }}</label>
                <textarea v-model="formData.body" class="form-control" rows="6"></textarea>
              </div>
            </div>
          </form>
        </div>
        <div class="modal-footer">
          <button @click="close" type="button" class="btn btn-secondary">
            {{ $t('common.cancel') }}
          </button>
          <button @click="handleSubmit" type="button" class="btn btn-primary" :disabled="loading">
            <span v-if="loading" class="spinner-border spinner-border-sm me-2"></span>
            <i v-else class="ri-save-line me-1"></i>
            {{ $t('common.save') }}
          </button>
        </div>
      </div>
    </div>
  </div>
  <div v-if="show" class="modal-backdrop fade show"></div>
</template>

<script setup lang="ts">
import { ref } from 'vue'

const props = defineProps<{
  show: boolean
  relatedToType: string
  relatedToId: number
}>()

const emit = defineEmits<{
  'close': []
  'save': [data: any]
}>()

const loading = ref(false)

const formData = ref({
  direction: 'outbound',
  from: '',
  to: '',
  cc: '',
  bcc: '',
  subject: '',
  body: ''
})

const close = () => {
  emit('close')
}

const handleSubmit = () => {
  emit('save', {
    type: 'email',
    title: formData.value.subject,
    related_to_type: props.relatedToType,
    related_to_id: props.relatedToId,
    metadata: formData.value
  })
}
</script>

<style scoped>
.modal.show {
  background: rgba(0, 0, 0, 0.5);
}
</style>
