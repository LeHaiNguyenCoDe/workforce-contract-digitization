<template>
  <div class="activity-timeline">
    <div class="card">
      <div class="card-header d-flex justify-content-between align-items-center">
        <h6 class="mb-0">
          <i class="ri-time-line me-2"></i>
          {{ $t('common.activity_timeline') }}
        </h6>
        <button @click="showAddActivity = true" class="btn btn-sm btn-primary">
          <i class="ri-add-line me-1"></i>
          {{ $t('common.add_activity') }}
        </button>
      </div>
      <div class="card-body">
        <!-- Filter Tabs -->
        <ul class="nav nav-pills mb-3">
          <li class="nav-item">
            <a
              class="nav-link"
              :class="{ active: activeFilter === 'all' }"
              href="#"
              @click.prevent="activeFilter = 'all'"
            >
              {{ $t('common.all') }}
            </a>
          </li>
          <li class="nav-item">
            <a
              class="nav-link"
              :class="{ active: activeFilter === 'email' }"
              href="#"
              @click.prevent="activeFilter = 'email'"
            >
              <i class="ri-mail-line me-1"></i>
              {{ $t('activity.email') }}
            </a>
          </li>
          <li class="nav-item">
            <a
              class="nav-link"
              :class="{ active: activeFilter === 'call' }"
              href="#"
              @click.prevent="activeFilter = 'call'"
            >
              <i class="ri-phone-line me-1"></i>
              {{ $t('activity.call') }}
            </a>
          </li>
          <li class="nav-item">
            <a
              class="nav-link"
              :class="{ active: activeFilter === 'meeting' }"
              href="#"
              @click.prevent="activeFilter = 'meeting'"
            >
              <i class="ri-calendar-line me-1"></i>
              {{ $t('activity.meeting') }}
            </a>
          </li>
          <li class="nav-item">
            <a
              class="nav-link"
              :class="{ active: activeFilter === 'note' }"
              href="#"
              @click.prevent="activeFilter = 'note'"
            >
              <i class="ri-file-text-line me-1"></i>
              {{ $t('activity.note') }}
            </a>
          </li>
        </ul>

        <!-- Loading State -->
        <div v-if="loading" class="text-center py-4">
          <div class="spinner-border text-primary" role="status">
            <span class="visually-hidden">{{ $t('common.loading') }}</span>
          </div>
        </div>

        <!-- Empty State -->
        <div v-else-if="filteredActivities.length === 0" class="text-center py-4">
          <i class="ri-history-line" style="font-size: 48px; color: #ccc;"></i>
          <p class="text-muted mt-3">{{ $t('activity.no_activities') }}</p>
        </div>

        <!-- Timeline -->
        <div v-else class="timeline">
          <div
            v-for="activity in filteredActivities"
            :key="activity.id"
            class="timeline-item"
          >
            <div class="timeline-marker" :class="`bg-${getActivityColor(activity.type)}`">
              <i :class="getActivityIcon(activity.type)"></i>
            </div>
            <div class="timeline-content">
              <div class="d-flex justify-content-between align-items-start mb-2">
                <div>
                  <h6 class="mb-1">{{ activity.title }}</h6>
                  <small class="text-muted">
                    <i class="ri-user-line me-1"></i>
                    {{ activity.created_by?.name || 'System' }}
                    <span class="mx-2">•</span>
                    <i class="ri-time-line me-1"></i>
                    {{ formatDate(activity.created_at) }}
                  </small>
                </div>
                <span :class="`badge bg-${getActivityColor(activity.type)}`">
                  {{ $t(`activity.${activity.type}`) }}
                </span>
              </div>
              <p v-if="activity.description" class="mb-2">{{ activity.description }}</p>
              
              <!-- Email Details -->
              <div v-if="activity.type === 'email' && activity.metadata" class="activity-details">
                <div class="small text-muted">
                  <div v-if="activity.metadata.to">
                    <strong>{{ $t('activity.to') }}:</strong> {{ activity.metadata.to }}
                  </div>
                  <div v-if="activity.metadata.subject">
                    <strong>{{ $t('activity.subject') }}:</strong> {{ activity.metadata.subject }}
                  </div>
                </div>
              </div>

              <!-- Call Details -->
              <div v-if="activity.type === 'call' && activity.metadata" class="activity-details">
                <div class="small text-muted">
                  <div v-if="activity.metadata.duration">
                    <strong>{{ $t('activity.duration') }}:</strong> {{ activity.metadata.duration }} {{ $t('common.minutes') }}
                  </div>
                  <div v-if="activity.metadata.outcome">
                    <strong>{{ $t('activity.outcome') }}:</strong> {{ activity.metadata.outcome }}
                  </div>
                </div>
              </div>

              <!-- Meeting Details -->
              <div v-if="activity.type === 'meeting' && activity.metadata" class="activity-details">
                <div class="small text-muted">
                  <div v-if="activity.metadata.start_time">
                    <strong>{{ $t('activity.scheduled') }}:</strong> {{ formatDate(activity.metadata.start_time) }}
                  </div>
                  <div v-if="activity.metadata.attendees">
                    <strong>{{ $t('activity.attendees') }}:</strong> {{ activity.metadata.attendees.join(', ') }}
                  </div>
                </div>
              </div>

              <!-- Attachments -->
              <div v-if="activity.attachments && activity.attachments.length > 0" class="mt-2">
                <div class="d-flex gap-2 flex-wrap">
                  <a
                    v-for="file in activity.attachments"
                    :key="file.id"
                    :href="file.url"
                    target="_blank"
                    class="btn btn-sm btn-outline-secondary"
                  >
                    <i class="ri-attachment-2 me-1"></i>
                    {{ file.name }}
                  </a>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Load More -->
        <div v-if="hasMore" class="text-center mt-3">
          <button @click="loadMore" class="btn btn-outline-primary btn-sm">
            <i class="ri-arrow-down-line me-1"></i>
            {{ $t('common.load_more') }}
          </button>
        </div>
      </div>
    </div>

    <!-- Add Activity Modal (placeholder) -->
    <div v-if="showAddActivity" class="modal fade show d-block" tabindex="-1">
      <div class="modal-dialog">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title">{{ $t('common.add_activity') }}</h5>
            <button @click="showAddActivity = false" type="button" class="btn-close"></button>
          </div>
          <div class="modal-body">
            <p class="text-muted">{{ $t('common.coming_soon') }}</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue'
import { useI18n } from 'vue-i18n'

interface Activity {
  id: number
  type: 'email' | 'call' | 'meeting' | 'note' | 'task' | 'system'
  title: string
  description?: string
  created_at: string
  created_by?: { id: number; name: string }
  metadata?: Record<string, any>
  attachments?: Array<{ id: number; name: string; url: string }>
}

const props = defineProps<{
  activities: Activity[]
  loading?: boolean
}>()

const emit = defineEmits<{
  'load-more': []
}>()

const { t } = useI18n()

const activeFilter = ref<string>('all')
const showAddActivity = ref(false)
const hasMore = ref(false)

const filteredActivities = computed(() => {
  if (activeFilter.value === 'all') {
    return props.activities
  }
  return props.activities.filter(a => a.type === activeFilter.value)
})

const getActivityIcon = (type: string): string => {
  const icons: Record<string, string> = {
    email: 'ri-mail-line',
    call: 'ri-phone-line',
    meeting: 'ri-calendar-line',
    note: 'ri-file-text-line',
    task: 'ri-task-line',
    system: 'ri-settings-3-line'
  }
  return icons[type] || 'ri-record-circle-line'
}

const getActivityColor = (type: string): string => {
  const colors: Record<string, string> = {
    email: 'primary',
    call: 'success',
    meeting: 'warning',
    note: 'info',
    task: 'secondary',
    system: 'dark'
  }
  return colors[type] || 'secondary'
}

const formatDate = (date: string): string => {
  return new Date(date).toLocaleString()
}

const loadMore = () => {
  emit('load-more')
}
</script>

<style scoped>
.timeline {
  position: relative;
  padding-left: 30px;
}

.timeline::before {
  content: '';
  position: absolute;
  left: 15px;
  top: 0;
  bottom: 0;
  width: 2px;
  background: #e0e0e0;
}

.timeline-item {
  position: relative;
  margin-bottom: 30px;
}

.timeline-marker {
  position: absolute;
  left: -22px;
  width: 32px;
  height: 32px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-size: 14px;
  border: 3px solid white;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.timeline-content {
  background: #f8f9fa;
  border-radius: 8px;
  padding: 15px;
  margin-left: 20px;
}

.activity-details {
  background: white;
  border-radius: 4px;
  padding: 10px;
  margin-top: 10px;
}

.nav-pills .nav-link {
  color: #6c757d;
  font-size: 14px;
}

.nav-pills .nav-link.active {
  background-color: var(--bs-primary);
}

.modal.show {
  background: rgba(0, 0, 0, 0.5);
}
</style>
