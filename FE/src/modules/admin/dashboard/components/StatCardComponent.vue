<template>
  <b-col cols="12" md="6" xl>
    <b-card no-body class="border-0 shadow-sm">
      <b-card-body class="p-0">
        <div>
          <p class="fw-medium text-dark mb-0 text-truncate">{{ title }}</p>
          
          <div class="d-flex align-items-end justify-content-between my-3">
            <h3 class="ff-secondary fw-bold mb-0 text-dark">{{ value }}</h3>
            
            <div style="width: 100px; height: 50px;" class="flex-shrink-0">
              <apexchart 
                type="area" 
                height="50" 
                width="100" 
                :options="chartOptions" 
                :series="[{ data: chartData }]"
              ></apexchart>
            </div>
          </div>

          <p class="mb-0 text-muted fs-11 text-nowrap">
            <span :class="[isUp ? 'text-success' : 'text-danger', 'fw-bold mb-0']">
              <i :class="[isUp ? 'ri-arrow-up-line' : 'ri-arrow-down-line', 'align-middle']"></i> 
              {{ trend }}
            </span> 
            {{ $t('admin.since_last_month') }}
          </p>
        </div>
      </b-card-body>
    </b-card>
  </b-col>
</template>

<script lang="ts">
export default {
  name: 'StatCardComponent'
}
</script>

<script setup lang="ts">
import { computed } from 'vue';
import type { StatCard } from '../types';

const props = defineProps<StatCard>();

const chartOptions = computed(() => {
  return props.getOptionsFunc(props.color);
});
</script>
