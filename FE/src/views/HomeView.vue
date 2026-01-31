<script setup lang="ts">
import { useRouter } from 'vue-router'
import { useAuthStore } from '@/stores'

const router = useRouter()
const authStore = useAuthStore()

const handleGetStarted = () => {
    if (authStore.isAuthenticated) {
        router.push('/admin')
    } else {
        router.push('/admin/auth/login')
    }
}
</script>

<template>
  <div class="min-h-screen bg-[#0a0a0a] text-white flex flex-col justify-center items-center p-6 selection:bg-primary selection:text-white">
    <!-- Gradient background effect -->
    <div class="fixed inset-0 overflow-hidden pointer-events-none">
      <div class="absolute -top-[10%] -left-[10%] w-[40%] h-[40%] bg-primary/10 rounded-full blur-[120px]"></div>
      <div class="absolute bottom-[10%] right-[10%] w-[30%] h-[30%] bg-blue-500/5 rounded-full blur-[100px]"></div>
    </div>

    <div class="relative z-10 max-w-4xl w-full text-center space-y-12 animate-in fade-in slide-in-from-bottom-8 duration-1000">
      <!-- Logo/Brand -->
      <div class="flex flex-col items-center gap-4">
        <div class="w-16 h-16 bg-gradient-to-br from-primary to-primary-dark rounded-2xl flex items-center justify-center shadow-2xl shadow-primary/20 hover:scale-110 transition-transform duration-500">
          <img src="@/assets/theme/images/logo-sm.png" alt="Logo" class="w-10 h-10 object-contain brightness-0 invert" />
        </div>
        <h1 class="text-3xl font-bold tracking-tighter">
          WORKFORCE <span class="text-primary">DIGITIZATION</span>
        </h1>
      </div>

      <!-- Hero Text -->
      <div class="space-y-6">
        <h2 class="text-5xl md:text-7xl font-extrabold tracking-tight leading-tight">
          Admin Control <br />
          <span class="bg-gradient-to-r from-primary via-white to-blue-400 bg-clip-text text-transparent">Centralized. Seamless.</span>
        </h2>
        <p class="text-slate-400 text-lg md:text-xl max-w-2xl mx-auto leading-relaxed">
          The ultimate platform for contract management and workforce digitization. 
          Experience a premium administrative interface designed for efficiency.
        </p>
      </div>

      <!-- Call to Action -->
      <div class="flex flex-col sm:flex-row items-center justify-center gap-4 mt-8">
        <button 
          @click="handleGetStarted"
          class="group relative px-8 py-4 bg-white text-black font-bold rounded-xl overflow-hidden hover:scale-105 active:scale-95 transition-all duration-300 shadow-xl shadow-white/5"
        >
          <div class="absolute inset-0 bg-primary translate-y-full group-hover:translate-y-0 transition-transform duration-300"></div>
          <span class="relative z-10 group-hover:text-white flex items-center gap-2">
            Proceed to Login
            <DIcon name="chevron-right" :size="20" />
          </span>
        </button>
        
        <router-link 
          to="/admin/auth/login"
          class="px-8 py-4 bg-white/5 border border-white/10 font-bold rounded-xl hover:bg-white/10 hover:border-white/20 transition-all duration-300"
        >
          Request Access
        </router-link>
      </div>

      <!-- Footer Info -->
      <div class="pt-24 grid grid-cols-1 md:grid-cols-3 gap-8 text-left border-t border-white/5 mt-20">
        <div class="space-y-4">
            <div class="w-10 h-10 rounded-lg bg-primary/10 flex items-center justify-center text-primary">
                <DIcon name="products" :size="20" />
            </div>
            <h3 class="font-bold text-lg">Smart Automation</h3>
            <p class="text-slate-500 text-sm leading-relaxed">Automated contract generation and workforce tracking powered by advanced workflows.</p>
        </div>
        <div class="space-y-4">
            <div class="w-10 h-10 rounded-lg bg-blue-500/10 flex items-center justify-center text-blue-400">
                <DIcon name="users" :size="20" />
            </div>
            <h3 class="font-bold text-lg">Role-based Access</h3>
            <p class="text-slate-500 text-sm leading-relaxed">Secure and granular permission system to manage global teams with confidence.</p>
        </div>
        <div class="space-y-4">
            <div class="w-10 h-10 rounded-lg bg-success/10 flex items-center justify-center text-success">
                <DIcon name="revenue" :size="20" />
            </div>
            <h3 class="font-bold text-lg">Real-time Analytics</h3>
            <p class="text-slate-500 text-sm leading-relaxed">Deep insights into your workforce data with optimized reporting and export tools.</p>
        </div>
      </div>
    </div>
    
    <!-- Bottom Footer -->
    <footer class="mt-20 py-8 border-t border-white/5 w-full text-center text-slate-600 text-sm">
      <p>&copy; 2026 Admin Panel. Built for Enterprise Digitization.</p>
    </footer>
  </div>
</template>

<style scoped>
.animate-in {
  animation: animate-in 0.8s ease-out forwards;
}

@keyframes animate-in {
  from {
    opacity: 0;
    transform: translateY(2rem);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}
</style>
