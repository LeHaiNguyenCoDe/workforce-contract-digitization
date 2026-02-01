<template>
  <div v-if="show" class="modal fade show d-block" tabindex="-1">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title">
            <i class="ri-phone-line me-2"></i>
            {{ $t('activity.log_call') }}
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
                <label class="form-label">{{ $t('activity.phone_number') }} *</label>
                <input v-model="formData.phone_number" type="tel" class="form-control" required />
              </div>

              <div class="col-md-6">
                <label class="form-label">{{ $t('activity.duration') }} ({{ $t('common.minutes') }})</label>
                <input v-model.number="formData.duration" type="number" class="form-control" min="0" />
              </div>

              <div class="col-md-6">
                <label class="form-label">{{ $t('activity.outcome') }} *</label>
                <select v-model="formData.outcome" class="form-select" required>
                  <option value="connected">{{ $t('activity.outcome_connected') }}</option>
                  <option value="voicemail">{{ $t('activity.outcome_voicemail') }}</option>
                  <option value="no_answer">{{ $t('activity.outcome_no_answer') }}</option>
                  <option value="busy">{{ $t('activity.outcome_busy') }}</option>
                  <option value="failed">{{ $t('activity.outcome_failed') }}</option>
                </select>
              </div>

              <div class="col-md-12">
                <label class="form-label">{{ $t('activity.notes') }}</label>
                <textarea v-model="formData.notes" class="form-control" rows="4"></textarea>
              </div>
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

const formData = ref({
  direction: 'outbound',
  phone_number: '',
  duration: 0,
  outcome: 'connected',
  notes: ''
})

const close = () => {
  emit('close')
}

const handleSubmit = () => {
  emit('save', {
    type: 'call',
    title: `Call to ${formData.value.phone_number}`,
    description: formData.value.notes,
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
