<template>
  <div class="bg-light min-vh-100 d-flex align-items-center justify-content-center px-3">
    <div class="text-center">
      <div class="mb-5">
        <div class="display-1 text-primary opacity-25">
          <i class="ri-rocket-2-line"></i>
        </div>
      </div>
      <h1 class="fw-bold text-dark mb-3">{{ $t('dashboard.under_development_title') }}</h1>
      <p class="text-muted fs-18 mb-5">
        {{ $t('dashboard.under_development_desc') }}
      </p>
      <router-link to="/admin" class="btn btn-primary shadow-sm px-4 py-2">
        <i class="ri-arrow-left-line me-1"></i> {{ $t('dashboard.back_to_dashboard') }}
      </router-link>
    </div>
  </div>
</template>

<script setup lang="ts">
defineOptions({
  name: 'UnderDevelopmentView'
})
</script>

<style scoped>
.fs-18 {
  font-size: 1.125rem;
}
.display-1 {
  font-size: 6rem;
}
</style>
