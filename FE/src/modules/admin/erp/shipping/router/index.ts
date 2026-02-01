import type { RouteRecordRaw } from 'vue-router'

export const routes: RouteRecordRaw[] = [
  {
    path: 'settings/shipping',
    name: 'admin-settings-shipping',
    component: () => import('../views/ShippingView.vue'),
    meta: { title: 'Đối tác vận chuyển' }
  }
]

export default routes
