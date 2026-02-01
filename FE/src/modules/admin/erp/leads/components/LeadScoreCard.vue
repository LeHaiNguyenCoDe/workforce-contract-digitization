<template>
  <div class="card">
    <div class="card-body">
      <div class="d-flex align-items-center justify-content-between">
        <div>
          <h6 class="text-muted mb-1">{{ $t('lead.score') }}</h6>
          <h3 class="mb-0">{{ score }}/100</h3>
        </div>
        <div>
          <span :class="`badge bg-${gradeColor} fs-4`">{{ grade }}</span>
        </div>
      </div>
      
      <div v-if="breakdown" class="mt-3">
        <div class="mb-2">
          <div class="d-flex justify-content-between mb-1">
            <small class="text-muted">{{ $t('lead.score_demographic') }}</small>
            <small class="fw-semibold">{{ breakdown.demographic }}/40</small>
          </div>
          <div class="progress" style="height: 6px;">
            <div 
              class="progress-bar bg-info" 
              :style="{ width: `${(breakdown.demographic / 40) * 100}%` }"
            ></div>
          </div>
        </div>
        
        <div class="mb-2">
          <div class="d-flex justify-content-between mb-1">
            <small class="text-muted">{{ $t('lead.score_behavioral') }}</small>
            <small class="fw-semibold">{{ breakdown.behavioral }}/30</small>
          </div>
          <div class="progress" style="height: 6px;">
            <div 
              class="progress-bar bg-primary" 
              :style="{ width: `${(breakdown.behavioral / 30) * 100}%` }"
            ></div>
          </div>
        </div>
        
        <div>
          <div class="d-flex justify-content-between mb-1">
            <small class="text-muted">{{ $t('lead.score_engagement') }}</small>
            <small class="fw-semibold">{{ breakdown.engagement }}/30</small>
          </div>
          <div class="progress" style="height: 6px;">
            <div 
              class="progress-bar bg-success" 
              :style="{ width: `${(breakdown.engagement / 30) * 100}%` }"
            ></div>
          </div>
        </div>
      </div>
      
      <div class="mt-3">
        <small class="text-muted">{{ $t(gradeLabel) }}</small>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import type { LeadGrade, LeadScoreBreakdown } from '../types/lead'
import { LEAD_GRADES } from '../configs/leadStatuses'

const props = defineProps<{
  score: number
  grade: LeadGrade
  breakdown?: LeadScoreBreakdown
}>()

const gradeColor = computed(() => LEAD_GRADES[props.grade].color)
const gradeLabel = computed(() => LEAD_GRADES[props.grade].label)
</script>
