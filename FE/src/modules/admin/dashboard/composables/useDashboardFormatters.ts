export function useDashboardFormatters() {
  const formatNumber = (n: number) => new Intl.NumberFormat('vi-VN').format(n || 0)
  
  const formatCurrency = (n: number) =>
    new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(n || 0)

  const formatCompact = (n: number) => {
    if (!n) return '0₫'
    if (n >= 1e9) return (n / 1e9).toFixed(1) + ' tỷ'
    if (n >= 1e6) return (n / 1e6).toFixed(1) + 'M'
    if (n >= 1e3) return (n / 1e3).toFixed(1) + 'K'
    return formatNumber(n) + '₫'
  }

  const formatTime = (d: Date) =>
    d.toLocaleTimeString('vi-VN', { hour: '2-digit', minute: '2-digit' })

  const formatDate = (s: string) =>
    new Date(s).toLocaleDateString('vi-VN', { day: '2-digit', month: '2-digit' })

  const getStatusColor = (s: string) =>
    ({
      pending: 'from-amber-500 to-yellow-500',
      confirmed: 'from-blue-500 to-cyan-500',
      processing: 'from-purple-500 to-pink-500',
      shipping: 'from-indigo-500 to-blue-500',
      delivered: 'from-green-500 to-emerald-500',
      completed: 'from-green-500 to-teal-500',
      cancelled: 'from-red-500 to-rose-500'
    })[s] || 'from-gray-500 to-slate-500'

  const getStatusLabel = (s: string) =>
    ({
      pending: 'Chờ xử lý',
      confirmed: 'Đã xác nhận',
      processing: 'Đang xử lý',
      shipping: 'Đang giao',
      delivered: 'Đã giao',
      completed: 'Hoàn thành',
      cancelled: 'Đã hủy'
    })[s] || s

  return {
    formatNumber,
    formatCurrency,
    formatCompact,
    formatTime,
    formatDate,
    getStatusColor,
    getStatusLabel
  }
}
