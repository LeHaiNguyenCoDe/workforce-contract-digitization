
import type { RouteRecordRaw } from 'vue-router'

// Default route for /admin
export const routes: RouteRecordRaw[] = [
    {
        path: '',
        name: 'admin-dashboard',
        component: () => import('../views/DashboardView.vue'),
        meta: { 
            title: 'Dashboard',
            requiresAuth: true
        }
    },
    {
        path: 'apps',
        name: 'admin-apps',
        component: () => import('../views/AppLauncherView.vue'),
        meta: {
            title: 'Apps',
            requiresAuth: true
        }
    },
    {
        path: 'under-development',
        name: 'admin-under-development',
        component: () => import('../views/UnderDevelopmentView.vue'),
        meta: {
            title: 'Under Development',
            requiresAuth: true
        }
    }
]

export default routes
