<script setup lang="ts">
import { computed } from 'vue'

interface Props {
  name: string
  size?: number | string
  color?: string
  strokeWidth?: number | string
}

const props = withDefaults(defineProps<Props>(), {
  size: 24,
  strokeWidth: 2
})

// Icon mapping - Add more icons here as needed
const icons: Record<string, any> = {
  orders: {
    viewBox: '0 0 24 24',
    content: '<path d="M6 2 3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4Z" /><path d="M3 6h18" />'
  },
  products: {
    viewBox: '0 0 24 24',
    content: '<path d="m7.5 4.27 9 5.15" /><path d="M21 8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16Z" />'
  },
  users: {
    viewBox: '0 0 24 24',
    content: '<path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2" /><circle cx="9" cy="7" r="4" />'
  },
  revenue: {
    viewBox: '0 0 24 24',
    content: '<line x1="12" x2="12" y1="2" y2="22" /><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6" />'
  },
  'arrow-down': {
    viewBox: '0 0 24 24',
    content: '<path d="M12 5v14M5 12l7 7 7-7" />'
  },
  eye: {
    viewBox: '0 0 24 24',
    content: '<path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" /><circle cx="12" cy="12" r="3" />'
  },
  chevron: {
    viewBox: '0 0 24 24',
    content: '<path d="m9 18 6-6-6-6" />'
  },
  'chevron-left': {
    viewBox: '0 0 24 24',
    content: '<path d="m15 18-6-6 6-6" />'
  },
  'chevron-right': {
    viewBox: '0 0 24 24',
    content: '<path d="m9 18 6-6-6-6" />'
  },
  inbox: {
    viewBox: '0 0 24 24',
    content: '<path d="M22 12h-6l-2 3h-4l-2-3H2" /><path d="M5.45 5.11 2 12v6a2 2 0 0 0 2 2h16a2 2 0 0 0 2-2v-6l-3.45-6.89A2 2 0 0 0 16.76 4H7.24a2 2 0 0 0-1.79 1.11z" />'
  },
  star: {
     viewBox: '0 0 24 24',
     content: '<polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2" />'
  },
  cart: {
    viewBox: '0 0 21 24',
    content: '<path d="M16 7.5V6C16 2.69156 13.3084 0 10 0C6.69156 0 4 2.69156 4 6V7.5H-0.5V20.25C-0.5 22.3211 1.17892 24 3.25 24H16.75C18.8211 24 20.5 22.3211 20.5 20.25V7.5H16ZM7 6C7 4.34578 8.34578 3 10 3C11.6542 3 13 4.34578 13 6V7.5H7V6ZM14.5 11.625C13.8787 11.625 13.375 11.1213 13.375 10.5C13.375 9.87867 13.8787 9.375 14.5 9.375C15.1213 9.375 15.625 9.87867 15.625 10.5C15.625 11.1213 15.1213 11.625 14.5 11.625ZM5.5 11.625C4.87867 11.625 4.375 11.1213 4.375 10.5C4.375 9.87867 4.87867 9.375 5.5 9.375C6.12133 9.375 6.625 9.87867 6.625 10.5C6.625 11.1213 6.12133 11.625 5.5 11.625Z" />'
  },
  heart: {
    viewBox: '0 0 20 18',
    content: '<path d="M7.94048e-08 5.40093C-0.000122982 4.68329 0.142796 3.97284 0.420403 3.31107C0.69801 2.64931 1.10474 2.04952 1.61681 1.54675C2.12889 1.04399 2.73604 0.648335 3.40279 0.382916C4.06953 0.117496 4.78249 -0.0123634 5.5 0.000926073C6.34896 -0.00358242 7.18919 0.172396 7.96499 0.517197C8.74079 0.861998 9.43445 1.36775 10 2.00093C10.5655 1.36775 11.2592 0.861998 12.035 0.517197C12.8108 0.172396 13.651 -0.00358242 14.5 0.000926073C15.2175 -0.0123634 15.9305 0.117496 16.5972 0.382916C17.264 0.648335 17.8711 1.04399 18.3832 1.54675C18.8953 2.04952 19.302 2.64931 19.5796 3.31107C19.8572 3.97284 20.0001 4.68329 20 5.40093C20 10.7569 13.621 14.8009 10 18.0009C6.387 14.7739 7.94048e-08 10.7609 7.94048e-08 5.40093Z" />'
  },
  user: {
     viewBox: '0 0 21 24',
     content: '<path d="M10.5 12C13.8141 12 16.5 9.31406 16.5 6C16.5 2.68594 13.8141 0 10.5 0C7.18594 0 4.5 2.68594 4.5 6C4.5 9.31406 7.18594 12 10.5 12ZM14.7 13.5H13.9172C12.8766 13.9781 11.7188 14.25 10.5 14.25C9.28125 14.25 8.12813 13.9781 7.08281 13.5H6.3C2.82187 13.5 0 16.3219 0 19.8V21.75C0 22.9922 1.00781 24 2.25 24H18.75C19.9922 24 21 22.9922 21 21.75V19.8C21 16.3219 18.1781 13.5 14.7 13.5Z" />'
  },
  menu: {
    viewBox: '0 0 24 24',
    content: '<line x1="3" y1="12" x2="21" y2="12"></line><line x1="3" y1="6" x2="21" y2="6"></line><line x1="3" y1="18" x2="21" y2="18"></line>'
  },
  x: {
    viewBox: '0 0 24 24',
    content: '<line x1="18" y1="6" x2="6" y2="18"></line><line x1="6" y1="6" x2="18" y2="18"></line>'
  },
  search: {
    viewBox: '0 0 24 24',
    content: '<circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line>'
  },
  error: {
    viewBox: '0 0 24 24',
    content: '<path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"></path><line x1="12" y1="9" x2="12" y2="13"></line><line x1="12" y1="17" x2="12.01" y2="17"></line>'
  },
  folder: {
    viewBox: '0 0 24 24',
    content: '<path d="M22 19a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h5l2 2h9a2 2 0 0 1 2 2z"></path>'
  },
  'face-sad': {
    viewBox: '0 0 24 24',
    content: '<circle cx="12" cy="12" r="10"></circle><path d="M16 16s-1.5-2-4-2-4 2-4 2"></path><line x1="9" y1="9" x2="9.01" y2="9"></line><line x1="15" y1="9" x2="15.01" y2="9"></line>'
  },
  home: {
    viewBox: '0 0 24 24',
    content: '<path d="m3 9 9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path><polyline points="9 22 9 12 15 12 15 22"></polyline>'
  },
  'arrow-left': {
    viewBox: '0 0 24 24',
    content: '<path d="m12 19-7-7 7-7"></path><path d="M19 12H5"></path>'
  },
  'grip-vertical': {
    viewBox: '0 0 24 24',
    content: '<circle cx="9" cy="12" r="1"></circle><circle cx="9" cy="5" r="1"></circle><circle cx="9" cy="19" r="1"></circle><circle cx="15" cy="12" r="1"></circle><circle cx="15" cy="5" r="1"></circle><circle cx="15" cy="19" r="1"></circle>'
  },
  list: {
    viewBox: '0 0 24 24',
    content: '<line x1="8" y1="6" x2="21" y2="6"></line><line x1="8" y1="12" x2="21" y2="12"></line><line x1="8" y1="18" x2="21" y2="18"></line><line x1="3" y1="6" x2="3.01" y2="6"></line><line x1="3" y1="12" x2="3.01" y2="12"></line><line x1="3" y1="18" x2="3.01" y2="18"></line>'
  },
  edit: {
    viewBox: '0 0 24 24',
    content: '<path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>'
  },
  'chevron-down': {
    viewBox: '0 0 24 24',
    content: '<path d="m6 9 6 6 6-6" />'
  },
  check: {
    viewBox: '0 0 24 24',
    content: '<path d="M20 6 9 17l-5-5" />'
  }
}

const icon = computed(() => icons[props.name] || icons.products)
</script>

<template>
  <svg
    xmlns="http://www.w3.org/2000/svg"
    :width="props.size"
    :height="props.size"
    :viewBox="icon.viewBox"
    fill="none"
    :stroke="props.color || 'currentColor'"
    :stroke-width="props.strokeWidth"
    stroke-linecap="round"
    stroke-linejoin="round"
    v-html="icon.content"
  ></svg>
</template>

<script lang="ts">
import { defineComponent } from 'vue'
export default defineComponent({
  name: 'DIcon'
})
</script>
