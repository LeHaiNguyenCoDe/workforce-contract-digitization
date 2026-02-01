import { computed, type Ref } from 'vue'
import { useI18n } from 'vue-i18n'
import type { ApexOptions } from 'apexcharts'

export function useDashboardCharts(sampleChartData: Ref<any[]>, formatCurrency: (n: number) => string, formatDate: (s: string) => string) {
  const { t } = useI18n()
  
  
  // Helper for sparklines options (reusable)
  const getSparklineOptions = (color: string): ApexOptions => ({
    chart: { type: 'area', sparkline: { enabled: true } },
    stroke: { curve: 'smooth', width: 2 },
    fill: {
      type: 'gradient',
      gradient: {
        shadeIntensity: 1,
        opacityFrom: 0.45,
        opacityTo: 0.05,
        stops: [50, 100, 100, 100]
      }
    },
    colors: [color],
    tooltip: {
      fixed: { enabled: false },
      x: { show: false },
      y: { title: { formatter: () => '' } }
    }
  })

  // Chart Options (ApexCharts)
  const chartOptions = computed(() => ({
    chart: {
      id: 'revenue-mixed-chart',
      stacked: false,
      toolbar: { show: false },
      fontFamily: 'Inter, sans-serif',
      background: 'transparent'
    },
    stroke: {
      width: [0, 4, 4],
      curve: 'smooth',
      dashArray: [0, 0, 0]
    },
    plotOptions: {
      bar: {
        columnWidth: '35%',
        borderRadius: 6
      }
    },
    fill: {
      opacity: [0.85, 0.25, 1],
      gradient: {
        inverseColors: false,
        shade: 'dark',
        type: 'vertical',
        opacityFrom: [0.85, 0.75, 1],
        opacityTo: [0.85, 0.2, 1],
        stops: [0, 100, 100, 100]
      }
    },
    labels: sampleChartData.value.map(d => formatDate(d.date)),
    markers: {
      size: [0, 5, 5],
      strokeWidth: 2,
      strokeColors: '#fff',
      hover: { size: 7 }
    },
    xaxis: {
      type: 'category',
      axisBorder: { show: false },
      axisTicks: { show: false },
      labels: {
        style: {
          colors: '#a0aec0',
          fontSize: '12px'
        }
      }
    },
    yaxis: [
      {
        title: { text: t('dashboard.order_label'), style: { color: '#405189' } },
        labels: { style: { colors: '#405189' } }
      },
      {
        opposite: true,
        title: { text: t('dashboard.earnings_label') + ' (k)', style: { color: '#0ab39c' } },
        labels: {
          style: { colors: '#0ab39c' },
          formatter: (val: number) => (val / 1000000).toFixed(1) + 'M'
        }
      }
    ],
    grid: {
      borderColor: 'rgba(255, 255, 255, 0.05)',
      padding: { top: 0, bottom: 0, left: 20, right: 20 }
    },
    legend: {
      show: true,
      position: 'top',
      horizontalAlign: 'right',
      labels: { colors: '#fff' }
    },
    theme: { mode: 'dark' },
    colors: ['#405189', '#0ab39c', '#f7b84b'],
    tooltip: {
      shared: true,
      intersect: false,
      y: {
        formatter: function (y: number, { seriesIndex }: any) {
          if (typeof y !== 'undefined') {
            if (seriesIndex === 0) return y.toFixed(0) + ' ' + t('dashboard.order_label').toLowerCase()
            return formatCurrency(y)
          }
          return y
        }
      }
    }
  }))

  const chartSeries = computed(() => [
    {
      name: t('dashboard.order_label'),
      type: 'column',
      data: sampleChartData.value.map(d => d.count)
    },
    {
      name: t('dashboard.earnings_label'),
      type: 'area', // Area gives that nice glow below the line
      data: sampleChartData.value.map(d => d.total)
    },
    {
      name: t('dashboard.refunds_label'),
      type: 'line',
      data: sampleChartData.value.map(d => Math.floor(d.count * 0.1 * Math.random() * 1000000)) // Fake refund data for mockup
    }
  ])

  // 2. Top Selling Categories (Donut)
  const categoryChart = computed((): { series: number[], options: ApexOptions } => ({
    series: [70.02, 24.53, 16.47, 18],
    options: {
      chart: { type: 'donut', fontFamily: 'Inter, sans-serif', offsetY: 0 },
      labels: [t('dashboard.fashion'), t('dashboard.electronics'), t('dashboard.automobiles'), t('dashboard.property')],
      colors: ['#796df6', '#22c55e', '#9f1239', '#0ea5e9'],
      plotOptions: {
        pie: {
          startAngle: -90,
          endAngle: 90,
          offsetY: 0,
          donut: {
            size: '65%',
            labels: {
              show: false,
              name: { show: true, fontSize: '12px', offsetY: 18, color: '#888' },
              value: { show: true, fontSize: '24px', fontWeight: 600, offsetY: -18, color: '#333' },
              total: {
                show: true,
                showAlways: true,
                label: t('dashboard.total_sales_chart_label'),
                fontSize: '13px',
                color: '#878a99',
                fontWeight: 600,
                formatter: () => '15,685'
              }
            }
          }
        }
      },
      dataLabels: { enabled: false },
      legend: { show: false },
      stroke: { width: 0 },
      responsive: [{
        breakpoint: 480,
        options: {
          chart: {
            height: 300
          },
          plotOptions: {
            pie: {
              donut: {
                size: '70%'
              }
            }
          }
        }
      }]
    }
  }))

  // 3. Sales Overtime (Area - Custom Gradient)
  const salesOvertimeChart = computed((): { series: any[], options: ApexOptions } => ({
    series: [
      {
        name: t('dashboard.revenue_label'),
        data: [9000, 14000, 7000, 10000, 15000, 9000, 14000, 18000, 12000, 10000, 15000, 18000]
      },
      {
        name: t('dashboard.order_label'),
        data: [5000, 3000, 12000, 5000, 9000, 13000, 18000, 10000, 4000, 13000, 10000, 8500]
      }
    ],
    options: {
      chart: {
        type: 'area',
        height: 350,
        fontFamily: 'Inter, sans-serif',
        toolbar: { show: false },
        zoom: { enabled: false }
      },
      colors: ['#796df6', '#22c55e'],
      dataLabels: { enabled: false },
      stroke: { curve: 'smooth', width: 3 },
      fill: {
        type: 'gradient',
        gradient: {
          shadeIntensity: 1,
          opacityFrom: 0.55,
          opacityTo: 0.05,
          stops: [0, 90, 100]
        }
      },
      xaxis: {
        categories: [
          t('dashboard.january_short'),
          t('dashboard.february_short'),
          t('dashboard.march_short'),
          t('dashboard.april_short'),
          t('dashboard.may_short'),
          t('dashboard.june_short'),
          t('dashboard.july_short'),
          t('dashboard.august_short'),
          t('dashboard.september_short'),
          t('dashboard.october_short'),
          t('dashboard.november_short'),
          t('dashboard.december_short')
        ],
        axisBorder: { show: false },
        axisTicks: { show: false },
        labels: { style: { colors: '#878a99', fontFamily: 'Inter, sans-serif' } }
      },
      yaxis: {
        labels: {
          style: { colors: '#878a99', fontFamily: 'Inter, sans-serif' },
          formatter: (val: number): string => {
            return val >= 1000 ? '$' + (val / 1000).toFixed(0) + 'K' : val.toString()
          }
        },
        tickAmount: 4,
        min: 0,
        max: 20000
      },
      grid: {
        borderColor: '#f1f1f1',
        strokeDashArray: 4, // dotted
        xaxis: { lines: { show: false } },   
        yaxis: { lines: { show: true } },
        padding: { top: 0, right: 0, bottom: 0, left: 10 }
      },
      legend: { 
        show: true,
        position: 'top',
        horizontalAlign: 'right', 
        fontFamily: 'Inter, sans-serif',
        itemMargin: { horizontal: 10, vertical: 0 }
      },
      markers: { size: 0, hover: { size: 5 } },
      responsive: [
        {
          breakpoint: 600,
          options: {
            chart: {
              height: 220
            },
            legend: {
              position: 'bottom',
              horizontalAlign: 'center',
              itemMargin: { horizontal: 8, vertical: 5 }
            }
          }
        },
        {
          breakpoint: 991,
          options: {
            chart: {
              height: 250
            }
          }
        }
      ]
    }
  }))

  // 5. Revenue Statistics (Column Chart)
  const revenueStatsChart = computed(() => ({
    series: [
      { name: t('dashboard.total_revenue_label'), data: [60, 70, 85, 90, 65, 55, 45] },
      { name: t('dashboard.total_profit_label'), data: [40, 55, 45, 60, 80, 40, 80] }
    ],
    options: {
      chart: { type: 'bar' as const, toolbar: { show: false }, fontFamily: 'Inter, sans-serif' },
      colors: ['#04f0c9', '#f06548'], // Teal, Orange
      plotOptions: {
        bar: {
          horizontal: false,
          columnWidth: '45%',
          borderRadius: 4
        }
      },
      dataLabels: { enabled: false },
      xaxis: {
        categories: [
          t('dashboard.monday'),
          t('dashboard.tuesday'),
          t('dashboard.wednesday'),
          t('dashboard.thursday'),
          t('dashboard.friday'),
          t('dashboard.saturday'),
          t('dashboard.sunday')
        ],
        axisBorder: { show: false },
        axisTicks: { show: false },
        labels: { style: { colors: '#94a3b8' } }
      },
      yaxis: { 
        show: true,
        labels: {
            style: { colors: '#94a3b8' },
            formatter: (val: number) => val.toString()
        },
        tickAmount: 3,
        min: 0,
        max: 90
      },
      grid: { 
        show: true,
        borderColor: '#f1f1f1',
        strokeDashArray: 4,
        xaxis: { lines: { show: false } },
        yaxis: { lines: { show: true } }
      },
      legend: { show: false },
      responsive: [{
        breakpoint: 600,
        options: {
          chart: {
            height: 250
          },
          plotOptions: {
            bar: {
              columnWidth: '60%'
            }
          }
        }
      }]
    }
  }))

  return {
    getSparklineOptions,
    chartOptions,
    chartSeries,
    categoryChart,
    salesOvertimeChart,
    revenueStatsChart
  }
}
