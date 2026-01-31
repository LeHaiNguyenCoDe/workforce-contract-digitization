<script setup lang="ts">
import { ref } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { useAuthStore } from '@/stores'

const router = useRouter()
const route = useRoute()
const authStore = useAuthStore()

const email = ref('')
const password = ref('')
const remember = ref(false)
const error = ref('')
const isPasswordVisible = ref(false)

const handleLogin = async () => {
    error.value = ''
    if (!email.value || !password.value) {
        error.value = 'Vui lòng nhập đầy đủ email và mật khẩu'
        return
    }

    const success = await authStore.login(email.value, password.value, remember.value)
    if (success) {
        const redirectPath = (route.query.redirect as string) || '/admin'
        router.push(redirectPath)
    } else {
        error.value = 'Email hoặc mật khẩu không chính xác'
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

    <div class="relative z-10 max-w-md w-full animate-in fade-in slide-in-from-bottom-8 duration-700">
      <!-- Logo/Brand -->
      <div class="text-center mb-10">
        <router-link to="/" class="inline-flex flex-col items-center gap-4 group">
          <div class="w-12 h-12 bg-gradient-to-br from-primary to-primary-dark rounded-xl flex items-center justify-center shadow-lg shadow-primary/20 group-hover:scale-110 transition-transform duration-500">
            <img src="@/assets/theme/images/logo-sm.png" alt="Logo" class="w-8 h-8 object-contain brightness-0 invert" />
          </div>
          <h1 class="text-xl font-bold tracking-tighter">
            WORKFORCE <span class="text-primary">DIGITIZATION</span>
          </h1>
        </router-link>
      </div>

      <!-- Login Card -->
      <div class="bg-white/5 border border-white/10 rounded-2xl p-8 backdrop-blur-xl shadow-2xl">
        <div class="mb-8">
          <h2 class="text-2xl font-bold mb-2">Đăng nhập Admin</h2>
          <p class="text-slate-400 text-sm">Vui lòng nhập thông tin để truy cập hệ thống quản trị.</p>
        </div>

        <form @submit.prevent="handleLogin" class="space-y-6">
          <!-- Error Message -->
          <div v-if="error" class="p-3 rounded-lg bg-danger/10 border border-danger/20 text-danger text-sm flex items-center gap-2 animate-shake">
            <DIcon name="error" :size="16" />
            {{ error }}
          </div>

          <!-- Email -->
          <div class="space-y-2">
            <label class="text-sm font-medium text-slate-300 ml-1">Email</label>
            <div class="relative group">
              <input 
                v-model="email"
                type="email" 
                required
                placeholder="name@company.com"
                class="w-full bg-black/40 border border-white/10 rounded-xl px-4 py-3 outline-none focus:border-primary focus:ring-1 focus:ring-primary transition-all placeholder:text-slate-600"
              />
            </div>
          </div>

          <!-- Password -->
          <div class="space-y-2">
            <div class="flex items-center justify-between px-1">
              <label class="text-sm font-medium text-slate-300">Mật khẩu</label>
              <button type="button" class="text-xs text-primary hover:underline transition-all">Quên mật khẩu?</button>
            </div>
            <div class="relative group">
              <input 
                v-model="password"
                :type="isPasswordVisible ? 'text' : 'password'" 
                required
                placeholder="••••••••"
                class="w-full bg-black/40 border border-white/10 rounded-xl px-4 py-3 outline-none focus:border-primary focus:ring-1 focus:ring-primary transition-all placeholder:text-slate-600"
              />
              <button 
                @click="isPasswordVisible = !isPasswordVisible"
                type="button" 
                class="absolute right-3 top-1/2 -translate-y-1/2 p-1.5 text-slate-500 hover:text-white transition-colors"
                title="Hiện mật khẩu"
              >
                <DIcon :name="isPasswordVisible ? 'eye-off' : 'eye'" :size="18" />
              </button>
            </div>
          </div>

          <!-- Options -->
          <div class="flex items-center justify-between px-1">
            <label class="flex items-center gap-2 cursor-pointer group">
              <div class="relative flex items-center">
                <input v-model="remember" type="checkbox" class="sr-only peer" />
                <div class="w-5 h-5 bg-black/40 border border-white/10 rounded peer-checked:bg-primary peer-checked:border-primary transition-all"></div>
                <DIcon name="check" :size="12" class="absolute left-1/2 top-1/2 -translate-x-1/2 -translate-y-1/2 text-white opacity-0 peer-checked:opacity-100 transition-opacity" />
              </div>
              <span class="text-sm text-slate-400 group-hover:text-slate-200 transition-colors">Ghi nhớ đăng nhập</span>
            </label>
          </div>

          <!-- Submit -->
          <button 
            type="submit"
            :disabled="authStore.isLoading"
            class="w-full bg-primary hover:bg-primary-dark text-white font-bold py-3.5 rounded-xl shadow-lg shadow-primary/20 hover:shadow-primary/30 active:scale-[0.98] transition-all disabled:opacity-50 disabled:cursor-not-allowed flex items-center justify-center gap-2"
          >
            <span v-if="authStore.isLoading" class="w-5 h-5 border-2 border-white/30 border-t-white rounded-full animate-spin"></span>
            {{ authStore.isLoading ? 'Đang xác thực...' : 'Đăng nhập' }}
          </button>
        </form>

        <div class="mt-8 pt-6 border-t border-white/5 text-center">
          <p class="text-sm text-slate-500">
            Dành cho khách hàng? 
            <router-link to="/" class="text-primary hover:underline font-medium">Quay lại Trang chủ</router-link>
          </p>
        </div>
      </div>
    </div>

    <!-- Bottom Footer -->
    <footer class="mt-auto py-8 text-slate-600 text-sm">
      <p>&copy; 2026 Admin Panel. Secure Access Only.</p>
    </footer>
  </div>
</template>

<style scoped>
.animate-in {
  animation: animate-in 0.6s ease-out forwards;
}

@keyframes animate-in {
  from {
    opacity: 0;
    transform: translateY(1.5rem);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.animate-shake {
  animation: shake 0.5s cubic-bezier(.36,.07,.19,.97) both;
}

@keyframes shake {
  10%, 90% { transform: translate3d(-1px, 0, 0); }
  20%, 80% { transform: translate3d(2px, 0, 0); }
  30%, 50%, 70% { transform: translate3d(-4px, 0, 0); }
  40%, 60% { transform: translate3d(4px, 0, 0); }
}
</style>
