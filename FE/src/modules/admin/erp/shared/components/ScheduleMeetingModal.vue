<template>
  <div v-if="show" class="modal fade show d-block" tabindex="-1">
    <div class="modal-dialog modal-lg">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title">
            <i class="ri-calendar-line me-2"></i>
            {{ $t('activity.schedule_meeting') }}
          </h5>
          <button @click="close" type="button" class="btn-close"></button>
        </div>
        <div class="modal-body">
          <form @submit.prevent="handleSubmit">
            <div class="row g-3">
              <div class="col-md-12">
                <label class="form-label">{{ $t('activity.meeting_title') }} *</label>
                <input v-model="formData.title" type="text" class="form-control" required />
              </div>

              <div class="col-md-6">
                <label class="form-label">{{ $t('activity.start_time') }} *</label>
                <input v-model="formData.start_time" type="datetime-local" class="form-control" required />
              </div>

              <div class="col-md-6">
                <label class="form-label">{{ $t('activity.end_time') }} *</label>
                <input v-model="formData.end_time" type="datetime-local" class="form-control" required />
              </div>

              <div class="col-md-6">
                <label class="form-label">{{ $t('activity.location') }}</label>
                <input v-model="formData.location" type="text" class="form-control" />
              </div>

              <div class="col-md-6">
                <label class="form-label">{{ $t('activity.meeting_url') }}</label>
                <input v-model="formData.meeting_url" type="url" class="form-control" placeholder="https://zoom.us/..." />
              </div>

              <div class="col-md-12">
                <label class="form-label">{{ $t('activity.attendees') }}</label>
                <input v-model="attendeesInput" type="text" class="form-control" placeholder="email1@example.com, email2@example.com" />
                <small class="text-muted">{{ $t('activity.attendees_hint') }}</small>
              </div>

              <div class="col-md-12">
                <label class="form-label">{{ $t('activity.description') }}</label>
                <textarea v-model="formData.description" class="form-control" rows="4"></textarea>
              </div>
            </div>
          </form>
        </div>
        <div class="modal-footer">
          <button @click="close" type="button" class="btn btn-secondary">
            {{ $t('common.cancel') }}
          </button>
          <button @click="handleSubmit" type="button" class="btn btn-primary">
            <i class="ri-calendar-check-line me-1"></i>
            {{ $t('activity.schedule') }}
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
  start_time: '',
  end_time: '',
  location: '',
  meeting_url: '',
  description: '',
  status: 'scheduled'
})

const attendeesInput = ref('')

const attendees = computed(() => {
  return attendeesInput.value
    .split(',')
    .map(email => email.trim())
    .filter(email => email.length > 0)
})

const close = () => {
  emit('close')
}

const handleSubmit = () => {
  emit('save', {
    type: 'meeting',
    title: formData.value.title,
    description: formData.value.description,
    related_to_type: props.relatedToType,
    related_to_id: props.relatedToId,
    metadata: {
      ...formData.value,
      attendees: attendees.value
    }
  })
}
</script>

<style scoped>
.modal.show {
  background: rgba(0, 0, 0, 0.5);
}
</style>
