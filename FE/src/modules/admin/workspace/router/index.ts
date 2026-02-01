/**
 * Workspace Module Routes
 * Quản lý dự án và cộng tác
 */
import type { RouteRecordRaw } from 'vue-router'
import type { MenuItem } from '@/router/autoRoutes'

export const routes: RouteRecordRaw[] = [
  // Placeholder routes
]

// Workspace menu structure
export const menu: MenuItem[] = [
  {
    id: 'projects',
    label: 'admin.workspace.projects.title',
    icon: 'ri-projector-line',
    order: 4,
    group: 'workplace',
    children: [
      { id: 'project-tasks', label: 'admin.workspace.projects.tasks', icon: 'ri-task-line', to: '/admin/workspace/tasks' },
      { id: 'project-progress', label: 'admin.workspace.projects.progress', icon: 'ri-donut-chart-line', to: '/admin/workspace/progress' },
      { id: 'project-realtime', label: 'admin.workspace.projects.realtime', icon: 'ri-timer-line', to: '/admin/workspace/realtime' }
    ]
  },
  {
    id: 'collaboration',
    label: 'admin.workspace.collaboration.title',
    icon: 'ri-team-line',
    order: 5,
    group: 'workplace',
    children: [
      { id: 'collab-docs', label: 'admin.workspace.collaboration.documents', icon: 'ri-file-share-line', to: '/admin/workspace/documents' },
      { id: 'collab-notes', label: 'admin.workspace.collaboration.notes', icon: 'ri-sticky-note-line', to: '/admin/workspace/notes' }
    ]
  }
]

export default routes
