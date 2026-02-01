import type { RouteRecordRaw } from 'vue-router'

export const routes: RouteRecordRaw[] = [
  {
    path: 'catalog/attribute-sets',
    name: 'admin-catalog-attribute-sets',
    component: () => import('../views/index.vue'),
    meta: { title: 'Bộ thuộc tính' }
  },
  {
    path: 'catalog/attribute-sets/:id',
    name: 'admin-catalog-attribute-sets-edit',
    component: () => import('../views/BuilderView.vue'),
    meta: { title: 'Chỉnh sửa Bộ thuộc tính' },
     props: true // Pass route.params as props
  },
  {
    path: 'catalog/attribute-sets/create',
    name: 'admin-catalog-attribute-sets-create',
    component: () => import('../views/BuilderView.vue'),
    meta: { title: 'Tạo Bộ thuộc tính mới' }
  }
]

export default routes
