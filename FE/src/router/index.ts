import { createRouter, createWebHistory, type RouteRecordRaw } from 'vue-router'
import { getAdminRoutes } from './autoRoutes'
import { useAuthStore } from '@/stores'

// Define routes using auto-loading
const routes: RouteRecordRaw[] = [
  
  // Home page for login portal
  {
    path: '/',
    name: 'home',
    component: () => import('@/views/HomeView.vue'),
    meta: { guest: false }
  },

  // Login page
  {
    path: '/admin/auth/login',
    name: 'login',
    component: () => import('@/views/LoginView.vue'),
    meta: { guest: true, title: 'Đăng nhập' }
  },

  // Admin routes
  {
    path: '/admin',
    component: () => import('@/layouts/AdminLayout.vue'),
    meta: { requiresAuth: true, requiresAdmin: true },
    children: [
      ...getAdminRoutes(),
      // 404 for admin - redirect to Under Development page
      {
        path: ':pathMatch(.*)*',
        redirect: '/admin/under-development'
      }
    ]
  }
]

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes,
  scrollBehavior(_to, _from, savedPosition) {
    if (savedPosition) return savedPosition
    return { top: 0 }
  }
})

// Navigation guards
router.beforeEach(async (to, _from, next) => {
  const authStore = useAuthStore()
  
  // Ensure auth is initialized before any routing decisions
  await authStore.fetchUser()

  // Check auth requirements
  if (to.meta.requiresAuth && !authStore.isAuthenticated) {
    return next({ name: 'login', query: { redirect: to.fullPath } })
  }

  // Check admin requirements
  if (to.meta.requiresAdmin && !authStore.isAdmin) {
    return next({ name: 'home' })
  }

  // Redirect authenticated users from guest pages
  if (to.meta.guest && authStore.isAuthenticated) {
    return next({ path: '/admin' })
  }

  next()
})

export default router
