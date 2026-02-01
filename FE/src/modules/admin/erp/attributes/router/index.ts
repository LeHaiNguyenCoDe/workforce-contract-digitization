import type { RouteRecordRaw } from 'vue-router'

export const routes: RouteRecordRaw[] = [
  {
    path: 'catalog/attributes',
    name: 'admin-catalog-attributes',
    component: () => import('../views/index.vue'),
    meta: { title: 'Thuộc tính sản phẩm' }
  }
]

// Note: Menu is already defined in 'categories' module for the whole 'Catalog' group.
// We typically don't redefine the same group ID 'catalog' here to avoid overwrite/conflict,
// unless we use a merging strategy.
// For now, the 'categories' module effectively owns the 'catalog' menu definition.
// If we wanted to decouple, we would use a shared configuration or checking logic.
// But following the current pattern, we just export routes.

export default routes
