
import type { RouteRecordRaw } from 'vue-router'

export const routes: RouteRecordRaw[] = [
    {
        path: '',
        name: 'admin-dashboard',
        component: () => import('../views/DashboardView.vue'),
        meta: { 
            title: 'Dashboard',
            requiresAuth: true
        }
    }
]

export default routes
