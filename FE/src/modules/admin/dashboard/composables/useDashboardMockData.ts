import { computed } from 'vue'
import { useI18n } from 'vue-i18n'

export function useDashboardMockData() {
  const { t } = useI18n()
  
  // 1. Sparklines for Top Cards
  const sparklineData = computed(() => ({
    sales: [30, 40, 35, 50, 49, 60, 70, 91, 125],
    orders: [40, 35, 50, 49, 60, 70, 91, 125, 100],
    customers: [35, 40, 45, 50, 55, 60, 65, 70, 75],
    income: [50, 60, 55, 70, 65, 80, 75, 90, 85],
    returns: [10, 15, 12, 20, 18, 25, 22, 30, 28]
  }))

  const useDashboardStats = computed(() => [
    {
      title: t('admin.total_sales_label'),
      value: '8,848',
      trend: '16.8%',
      isUp: true,
      color: '#f97316',
      chartData: sparklineData.value.sales
    },
    {
      title: t('admin.total_orders_label'),
      value: '2,756',
      trend: '3.51%',
      isUp: true,
      color: '#22c55e',
      chartData: sparklineData.value.orders
    },
    {
      title: t('admin.new_customers_label'),
      value: '5,957',
      trend: '6.87%',
      isUp: false,
      color: '#ec4899',
      chartData: sparklineData.value.customers
    },
    {
      title: t('admin.total_income_label'),
      value: '$8,473',
      trend: '9.19%',
      isUp: true,
      color: '#796df6',
      chartData: sparklineData.value.income
    },
    {
      title: t('admin.total_returns_label'),
      value: '9.62K',
      trend: '16.8%',
      isUp: true,
      color: '#f59e0b',
      chartData: sparklineData.value.returns
    }
  ])

  // 4. Traffic Analytic (Bar/Progress)
  const trafficStats = computed(() => [
    { platformKey: 'website', users: 220000, percent: 85, color: '#796df6', icon: 'ri-global-line' },
    {
      platformKey: 'instagram',
      users: 124000,
      percent: 65,
      color: '#d946ef',
      icon: 'ri-instagram-line'
    },
    {
      platformKey: 'meta',
      users: 64000,
      percent: 45,
      color: '#3b82f6',
      icon: 'ri-facebook-circle-fill'
    },
    {
      platformKey: 'linkedin',
      users: 64000,
      percent: 25,
      color: '#0ea5e9',
      icon: 'ri-linkedin-box-fill'
    }
  ])

  // 6. Latest Orders Mock
  const latestOrdersMock = computed(() => [
    {
      image: 'https://img.freepik.com/free-photo/elegant-smartphone-composition_23-2149437106.jpg',
      productName: 'Shirt Creme',
      orderId: '#ADC098',
      date: 'February 14, 2025',
      time: '10:20 AM',
      statusKey: 'received',
      price: '$130',
      customer: 'Jenny Wilson',
      customerSub: 'Branding'
    },
    {
      image: 'https://img.freepik.com/free-photo/pair-trainers_144627-3800.jpg',
      productName: 'Asics Gel Nimbus',
      orderId: '#ADC099',
      date: 'January 21, 2025',
      time: '11:20 AM',
      statusKey: 'shopping',
      price: '$250',
      customer: 'Levi Ackerman',
      customerSub: 'Branding'
    },
    {
      image: 'https://img.freepik.com/free-vector/realistic-electric-kettle_1284-11440.jpg',
      productName: 'Stainless Kettle',
      orderId: '#ADC108',
      date: 'March 24, 2024',
      time: '09:20 AM',
      statusKey: 'in_order',
      price: '$150',
      customer: 'Historia Reiss',
      customerSub: 'Branding'
    },
    {
      image: 'https://img.freepik.com/free-photo/leather-wallet_144627-26466.jpg',
      productName: 'Leather Wallet',
      orderId: '#ADC110',
      date: 'April 15, 2024',
      time: '10:43 AM',
      statusKey: 'received',
      price: '$178',
      customer: 'Charlie Baptista',
      customerSub: 'Branding'
    },
    {
      image: 'https://img.freepik.com/free-photo/high-heels_144627-1234.jpg',
      productName: 'White Heels',
      orderId: '#ADC115',
      date: 'May 13, 2024',
      time: '08:45 AM',
      statusKey: 'received',
      price: '$125',
      customer: 'Ashlynn Stanton',
      customerSub: 'Branding'
    }
  ])

  const topProductsMock = computed(() => [
    { 
      id: 1, 
      name: "FuelCell Men's Running Shoes", 
      total_qty: 12457, 
      status: t('admin.available_status'), 
      stocks: 132,
      image: 'https://img.freepik.com/free-photo/elegant-smartphone-composition_23-2149437106.jpg'
    },
    { 
      id: 2, 
      name: 'Jacket Utilitas', 
      total_qty: 13021, 
      status: t('admin.available_status'), 
      stocks: 95,
      image: 'https://img.freepik.com/free-photo/pair-trainers_144627-3800.jpg'
    },
    { 
      id: 3, 
      name: "605's Black Shirt Limited Edition", 
      total_qty: 10547, 
      status: t('admin.available_status'), 
      stocks: 73,
      image: 'https://img.freepik.com/free-vector/realistic-electric-kettle_1284-11440.jpg'
    },
    { 
      id: 4, 
      name: 'Green Velvet Sofa', 
      total_qty: 18547, 
      status: t('admin.available_status'), 
      stocks: 86,
      image: 'https://img.freepik.com/free-photo/leather-wallet_144627-26466.jpg'
    },
    { 
      id: 5, 
      name: 'Puma Limited Shoes', 
      total_qty: 16784, 
      status: t('admin.available_status'), 
      stocks: 95,
      image: 'https://img.freepik.com/free-photo/high-heels_144627-1234.jpg'
    }
  ])

  return {
    sparklineData,
    useDashboardStats,
    trafficStats,
    latestOrdersMock,
    topProductsMock
  }
}

