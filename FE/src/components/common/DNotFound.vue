<script setup lang="ts">
import { RouterLink } from 'vue-router'
import { useI18n } from 'vue-i18n'
import DIcon from './DIcon.vue'

const { t } = useI18n()
</script>

<template>
  <div class="min-h-[60vh] flex items-center justify-center py-12">
    <div class="text-center">
      <!-- 404 Illustration -->
      <div class="relative mb-8">
        <span class="text-[150px] md:text-[200px] font-bold gradient-text opacity-20">404</span>
        <div class="absolute inset-0 flex items-center justify-center">
          <DIcon name="face-sad" size="96" stroke-width="1.5" class="text-primary" />
        </div>
      </div>

      <h1 class="text-3xl md:text-4xl font-bold text-white mb-4">{{ t('common.pageNotFound') }}</h1>
      <p class="text-slate-400 mb-8 max-w-md mx-auto">
        Trang bạn đang tìm kiếm không tồn tại hoặc đã bị di chuyển.
      </p>

      <div class="flex flex-col sm:flex-row gap-4 justify-center">
        <RouterLink to="/" class="btn btn-primary">
          <DIcon name="home" size="20" />
          {{ t('nav.home') }}
        </RouterLink>
        <button @click="$router.back()" class="btn btn-secondary">
          <DIcon name="arrow-left" size="20" />
          Quay lại
        </button>
      </div>
    </div>
  </div>
</template>
