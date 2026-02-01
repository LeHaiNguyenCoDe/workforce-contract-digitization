import type { RouteRecordRaw } from 'vue-router'
import type { MenuItem } from '@/router/autoRoutes'

export const routes: RouteRecordRaw[] = [
  {
    path: 'catalog/categories',
    name: 'admin-catalog-categories',
    component: () => import('../views/index.vue'),
    meta: { title: 'Danh mục sản phẩm' }
  }
]

export const menu: MenuItem = {
  id: 'catalog',
  label: 'admin.catalog.title',
  icon: 'ri-product-hunt-line',
  order: 40,
  group: 'crm',
  children: [
    { id: 'products', label: 'admin.catalog.list', icon: 'ri-shopping-bag-3-line', to: '/admin/catalog/products' },
    { id: 'categories', label: 'admin.catalog.categories', icon: 'ri-folder-line', to: '/admin/catalog/categories' },
    { id: 'attributes', label: 'admin.catalog.attributes', icon: 'ri-list-check', to: '/admin/catalog/attributes' }, 
    { id: 'attribute-sets', label: 'admin.catalog.attribute_sets', icon: 'ri-stack-line', to: '/admin/catalog/attribute-sets' },
    { id: 'product-info', label: 'admin.catalog.product_info', icon: 'ri-information-line' },
    { id: 'pricing', label: 'admin.catalog.pricing', icon: 'ri-price-tag-3-line' },
    { id: 'status', label: 'admin.catalog.status', icon: 'ri-checkbox-circle-line' },
    { id: 'history-trends', label: 'admin.catalog.history_trends', icon: 'ri-line-chart-line' },
    { id: 'promotions', label: 'admin.catalog.promotions', icon: 'ri-coupon-line' },
  ]
}

export default routes
