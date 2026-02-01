<template>
    <b-card no-body class="border-0 p-0 shadow-sm">
        <b-card-header class="bg-white border-bottom border-light">
            <h6 class="mb-0 fw-bold text-dark">{{ $t('dashboard.latest_order') }}</h6>
        </b-card-header>
        <DTable :columns="latestOrderColumns" :data="props.orders" hoverable class="border-0">
            <template #cell-productName="{ item }">
                <div class="d-flex align-items-center">
                    <div class="flex-shrink-0 me-3">
                        <img :src="item.image" alt="" class="rounded-circle avatar-xs"
                            style="width: 40px; height: 40px; object-fit: cover;">
                    </div>
                    <div class="flex-grow-1">
                        <h6 class="mb-0 text-dark fs-14">{{ item.productName }}</h6>
                        <small class="text-muted">{{ item.orderId }}</small>
                    </div>
                </div>
            </template>
            <template #cell-date="{ item }">
                <div class="text-dark fs-14">{{ item.date }}</div>
                <small class="text-muted">{{ item.time }}</small>
            </template>
            <template #cell-status="{ value }">
                <span class="badge rounded-pill" :class="{
                    'bg-primary-subtle text-primary': value === 'received',
                    'bg-warning-subtle text-warning': value === 'shopping',
                    'bg-danger-subtle text-danger': value === 'in_order'
                }">{{ $t(`dashboard.status_${value}`) }}</span>
            </template>
            <template #cell-customer="{ item }">
                <h6 class="mb-0 text-dark fs-14">{{ item.customer }}</h6>
                <small class="text-muted">{{ item.customerSub }}</small>
            </template>
            <template #actions>
                <div class="d-flex gap-2">
                    <b-button size="sm" variant="light" class="btn-soft-primary btn-icon waves-effect waves-light"><i
                            class="ri-pencil-fill"></i></b-button>
                    <b-button size="sm" variant="light" class="btn-soft-danger btn-icon waves-effect waves-light"><i
                            class="ri-delete-bin-fill"></i></b-button>
                </div>
            </template>
        </DTable>
    </b-card>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import { useI18n } from 'vue-i18n'
import DTable from '../../../../components/data/DTable.vue'

defineOptions({
    name: 'LatestOrders'
})

const { t } = useI18n()

const props = defineProps<{
    orders: any[]
}>()

const latestOrderColumns = computed(() => [
    { key: 'productName', label: t('dashboard.product_name_label') },
    { key: 'date', label: t('dashboard.order_date_label') },
    { key: 'statusKey', label: t('dashboard.status_label') },
    { key: 'price', label: t('dashboard.price_label') },
    { key: 'customer', label: t('dashboard.customer_label') }
])
</script>

