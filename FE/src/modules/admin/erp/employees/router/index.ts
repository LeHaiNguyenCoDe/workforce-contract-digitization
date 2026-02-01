import type { RouteRecordRaw } from 'vue-router'
import type { MenuItem } from '@/router/autoRoutes'

export const routes: RouteRecordRaw[] = [
  {
    path: 'hr/employees',
    name: 'admin-hr-employees',
    component: () => import('../views/index.vue'),
    meta: { title: 'Employee Records' }
  },
  {
    path: 'hr/leave',
    name: 'admin-hr-leave',
    component: () => import('../views/LeaveView.vue'),
    meta: { title: 'Leave Management' }
  },
  {
    path: 'hr/benefits',
    name: 'admin-hr-benefits',
    component: () => import('../views/BenefitsView.vue'),
    meta: { title: 'Benefits & Insurance' }
  },
  {
    path: 'hr/payroll/table',
    name: 'admin-hr-payroll-table',
    component: () => import('../views/payroll/PayrollTableView.vue'),
    meta: { title: 'Payroll Table' }
  },
  {
    path: 'hr/payroll/payslips',
    name: 'admin-hr-payroll-payslips',
    component: () => import('../views/payroll/PayslipsView.vue'),
    meta: { title: 'Payslips' }
  },
  {
    path: 'hr/payroll/structure',
    name: 'admin-hr-payroll-structure',
    component: () => import('../views/payroll/StructureView.vue'),
    meta: { title: 'Salary Structure' }
  },
  {
    path: 'hr/payroll/advances',
    name: 'admin-hr-payroll-advances',
    component: () => import('../views/payroll/AdvancesView.vue'),
    meta: { title: 'Salary Advances' }
  },
  {
    path: 'hr/payroll/tax',
    name: 'admin-hr-payroll-tax',
    component: () => import('../views/payroll/TaxInsuranceView.vue'),
    meta: { title: 'Tax & Insurance' }
  },
  {
    path: 'hr/performance/360',
    name: 'admin-hr-performance-360',
    component: () => import('../views/performance/Review360View.vue'),
    meta: { title: '360 Degree Review' }
  },
  {
    path: 'hr/performance/development',
    name: 'admin-hr-performance-dev',
    component: () => import('../views/performance/CareerDevView.vue'),
    meta: { title: 'Career Development' }
  },
  {
    path: 'hr/schedule',
    name: 'admin-hr-schedule',
    component: () => import('../views/ScheduleTasksView.vue'),
    meta: { title: 'Schedule & Tasks' }
  },
  {
    path: 'hr/skills/tracking',
    name: 'admin-hr-skills-tracking',
    component: () => import('../views/skills/TrackingView.vue'),
    meta: { title: 'Skill Tracking' }
  },
  {
    path: 'hr/skills/assessment',
    name: 'admin-hr-skills-assessment',
    component: () => import('../views/skills/AssessmentView.vue'),
    meta: { title: 'Skill Assessment' }
  }
]

export const menu: MenuItem = {
  id: 'employees',
  label: 'admin.employees.title',
  icon: 'ri-team-line',
  order: 10,
  group: 'hrm',
  children: [
    { id: 'hr-records', label: 'admin.employees.hr_records', icon: 'ri-folder-user-line', to: '/admin/hr/employees' },
    { id: 'user-accounts', label: 'admin.employees.user_accounts', icon: 'ri-account-circle-line', to: '/admin/users' },
    { 
      id: 'timekeeping', 
      label: 'admin.employees.timekeeping.title', 
      icon: 'ri-time-line',
      children: [
        { id: 'leave', label: 'admin.employees.timekeeping.leave', icon: 'ri-flight-takeoff-line', to: '/admin/hr/leave' },
        { id: 'benefits', label: 'admin.employees.timekeeping.benefits', icon: 'ri-shield-check-line', to: '/admin/hr/benefits' }
      ]
    },
    { 
      id: 'payroll', 
      label: 'admin.employees.payroll.title', 
      icon: 'ri-money-dollar-circle-line',
      children: [
        { id: 'payroll-table', label: 'admin.employees.payroll.table', icon: 'ri-table-line', to: '/admin/hr/payroll/table' },
        { id: 'payslips', label: 'admin.employees.payroll.payslips', icon: 'ri-bill-line', to: '/admin/hr/payroll/payslips' },
        { id: 'salary-structure', label: 'admin.employees.payroll.structure', icon: 'ri-settings-4-line', to: '/admin/hr/payroll/structure' },
        { id: 'advances', label: 'admin.employees.payroll.advances', icon: 'ri-hand-coin-line', to: '/admin/hr/payroll/advances' },
        { id: 'tax-insurance', label: 'admin.employees.payroll.tax_insurance', icon: 'ri-govern-line', to: '/admin/hr/payroll/tax' }
      ]
    },
    { 
      id: 'performance', 
      label: 'admin.employees.performance.title', 
      icon: 'ri-star-line',
      children: [
        { id: 'review-360', label: 'admin.employees.performance.review_360', icon: 'ri-group-2-line', to: '/admin/hr/performance/360' },
        { id: 'career-dev', label: 'admin.employees.performance.career_dev', icon: 'ri-line-chart-line', to: '/admin/hr/performance/development' }
      ]
    },
    { id: 'schedule-tasks', label: 'admin.employees.schedule_tasks', icon: 'ri-calendar-check-line', to: '/admin/hr/schedule' },
    { 
      id: 'skills', 
      label: 'admin.employees.skills.title', 
      icon: 'ri-book-open-line',
      children: [
        { id: 'skill-tracking', label: 'admin.employees.skills.tracking', icon: 'ri-checkbox-circle-line', to: '/admin/hr/skills/tracking' },
        { id: 'skill-assessment', label: 'admin.employees.skills.assessment', icon: 'ri-file-list-3-line', to: '/admin/hr/skills/assessment' }
      ]
    }
  ]
}

export default routes
