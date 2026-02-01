<script setup lang="ts">
import { computed } from 'vue'
import { useRouter } from 'vue-router'
import { useI18n } from 'vue-i18n'
import { getAdminMenus, type MenuItem } from '@/router/autoRoutes'
import PageHeader from '@/layouts/admin-panel/components/page-header.vue'

const { t } = useI18n()
const router = useRouter()
const menuItems = getAdminMenus()

const groupedMenus = computed(() => {
    const groups = {
        workplace: { title: 't-workplace', items: [] as MenuItem[] },
        hrm: { title: 't-hrm', items: [] as MenuItem[] },
        crm: { title: 't-crm', items: [] as MenuItem[] },
        advance: { title: 't-advance', items: [] as MenuItem[] },
        other: { title: 't-others', items: [] as MenuItem[] }
    }

    menuItems.forEach(item => {
        if (item.id === 'dashboard') return 
        if (item.meta?.hidden) return

        if (item.group === 'workplace') groups.workplace.items.push(item)
        else if (item.group === 'hrm') groups.hrm.items.push(item)
        else if (item.group === 'crm') groups.crm.items.push(item)
        else if (item.group === 'advance' || item.group === 'system') groups.advance.items.push(item)
        else groups.other.items.push(item)
    })
    
    // Filter out empty groups
    return Object.fromEntries(Object.entries(groups).filter(([_, g]) => g.items.length > 0))
})

const navigateTo = (to?: string) => {
    if (to) router.push(to)
}
</script>

<template>
  <div class="h-full">
    <PageHeader :title="t('menu.t-dashboards')" pageTitle="Workforce" />

    <div class="row">
        <div v-for="(group, groupKey) in groupedMenus" :key="groupKey" class="col-12">
            <div class="row">
                <div class="col-12 mt-4 mb-2">
                    <h5 class="text-uppercase text-muted fs-13 font-weight-bold ml-2">{{ t('menu.' + group.title) }}</h5>
                </div>
                
                <div class="col-xl-3 col-lg-4 col-sm-6 mb-4" v-for="item in group.items" :key="item.id">
                    <div 
                        class="card h-100 hover:shadow-lg transition-all cursor-pointer border-0 shadow-sm"
                        @click="navigateTo(item.to || item.children?.[0]?.to)"
                    >
                    <div class="card-body text-center p-4 d-flex flex-column align-items-center justify-content-center">
                        <div v-if="item.children?.length" class="position-absolute top-0 end-0 p-2">
                            <i class="ri-stack-line fs-18 text-primary"></i>
                        </div>
                        <div class="avatar-lg mb-3">
                            <div class="avatar-title bg-light text-primary rounded-circle fs-32 shadow-sm">
                                <i :class="item.icon || 'ri-apps-line'"></i>
                            </div>
                        </div>
                        <h5 class="fs-16 mb-1 text-dark">{{ t('menu.' + item.label) }}</h5>
                        <p class="text-muted fs-12 mb-0" v-if="item.children?.length">
                            <span class="badge bg-soft-info text-info px-2 py-1">
                                {{ item.children.length }} sub-modules <i class="ri-arrow-right-s-line ms-1"></i>
                            </span>
                        </p>
                    </div>
                </div>
                </div>
            </div>
        </div>
    </div>
  </div>
</template>

<style scoped>
.avatar-title {
    transition: all 0.3s;
}
.card:hover .avatar-title {
    background-color: var(--vz-primary) !important;
    color: white !important;
}
.card:hover {
    transform: translateY(-5px);
}
</style>
