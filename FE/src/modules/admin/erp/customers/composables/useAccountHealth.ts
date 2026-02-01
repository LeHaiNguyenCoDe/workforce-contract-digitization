/**
 * useAccountHealth Composable
 * Account Health Score Calculation Logic
 */
import { computed } from 'vue'
import type { Account, AccountHealthBreakdown, AccountHealthStatus } from '../types/account'

export function useAccountHealth() {
  /**
   * Calculate engagement score (0-40 points)
   * Based on: last contact date, activity frequency
   */
  const calculateEngagementScore = (account: Account, activities?: any[]): number => {
    let score = 0
    
    // Last contact date (0-20 points)
    if (account.last_contact_date) {
      const daysSinceContact = Math.floor(
        (Date.now() - new Date(account.last_contact_date).getTime()) / (1000 * 60 * 60 * 24)
      )
      
      if (daysSinceContact <= 7) score += 20
      else if (daysSinceContact <= 14) score += 15
      else if (daysSinceContact <= 30) score += 10
      else if (daysSinceContact <= 60) score += 5
      else score += 0
    }
    
    // Activity frequency (0-20 points)
    if (activities && activities.length > 0) {
      const last30Days = activities.filter(a => {
        const activityDate = new Date(a.created_at || a.date)
        const daysAgo = Math.floor((Date.now() - activityDate.getTime()) / (1000 * 60 * 60 * 24))
        return daysAgo <= 30
      })
      
      const activityCount = last30Days.length
      if (activityCount >= 10) score += 20
      else if (activityCount >= 5) score += 15
      else if (activityCount >= 3) score += 10
      else if (activityCount >= 1) score += 5
    }
    
    return score
  }

  /**
   * Calculate revenue score (0-30 points)
   * Based on: total revenue, growth trend
   */
  const calculateRevenueScore = (account: Account): number => {
    let score = 0
    
    // Total revenue (0-20 points)
    const revenue = account.total_revenue || 0
    if (revenue >= 100000) score += 20
    else if (revenue >= 50000) score += 15
    else if (revenue >= 25000) score += 10
    else if (revenue >= 10000) score += 5
    
    // Active opportunities (0-10 points)
    const opportunities = account.total_opportunities || 0
    if (opportunities >= 5) score += 10
    else if (opportunities >= 3) score += 7
    else if (opportunities >= 1) score += 5
    
    return score
  }

  /**
   * Calculate support score (0-20 points)
   * Based on: ticket volume, satisfaction
   */
  const calculateSupportScore = (account: Account): number => {
    let score = 20 // Start with perfect score
    
    // Deduct points for high ticket volume
    const tickets = account.total_tickets || 0
    if (tickets >= 10) score -= 10
    else if (tickets >= 5) score -= 5
    else if (tickets >= 3) score -= 3
    
    // Ensure score doesn't go below 0
    return Math.max(0, score)
  }

  /**
   * Calculate product usage score (0-10 points)
   * Based on: contracts, engagement
   */
  const calculateProductUsageScore = (account: Account): number => {
    let score = 0
    
    // Active contracts (0-10 points)
    const contracts = account.total_contracts || 0
    if (contracts >= 3) score += 10
    else if (contracts >= 2) score += 7
    else if (contracts >= 1) score += 5
    
    return score
  }

  /**
   * Calculate overall health score (0-100)
   */
  const calculateHealthScore = (account: Account, activities?: any[]): number => {
    const engagement = calculateEngagementScore(account, activities)
    const revenue = calculateRevenueScore(account)
    const support = calculateSupportScore(account)
    const productUsage = calculateProductUsageScore(account)
    
    return Math.min(engagement + revenue + support + productUsage, 100)
  }

  /**
   * Get health score breakdown
   */
  const getHealthBreakdown = (account: Account, activities?: any[]): AccountHealthBreakdown => {
    return {
      engagement_score: calculateEngagementScore(account, activities),
      revenue_score: calculateRevenueScore(account),
      support_score: calculateSupportScore(account),
      product_usage_score: calculateProductUsageScore(account)
    }
  }

  /**
   * Determine health status based on score
   */
  const getHealthStatus = (score: number): AccountHealthStatus => {
    if (score >= 70) return 'healthy'
    if (score >= 40) return 'at_risk'
    return 'critical'
  }

  /**
   * Get health status color
   */
  const getHealthColor = (status: AccountHealthStatus): string => {
    const colors: Record<AccountHealthStatus, string> = {
      healthy: 'success',
      at_risk: 'warning',
      critical: 'danger'
    }
    return colors[status]
  }

  /**
   * Get recommendations based on health score
   */
  const getRecommendations = (account: Account, breakdown: AccountHealthBreakdown): string[] => {
    const recommendations: string[] = []
    
    if (breakdown.engagement_score < 20) {
      recommendations.push('Schedule a follow-up call or meeting')
      recommendations.push('Send a check-in email')
    }
    
    if (breakdown.revenue_score < 15) {
      recommendations.push('Identify upsell opportunities')
      recommendations.push('Review product usage and needs')
    }
    
    if (breakdown.support_score < 10) {
      recommendations.push('Address open support tickets')
      recommendations.push('Schedule a customer success review')
    }
    
    if (breakdown.product_usage_score < 5) {
      recommendations.push('Provide product training')
      recommendations.push('Share best practices and use cases')
    }
    
    return recommendations
  }

  return {
    calculateHealthScore,
    getHealthBreakdown,
    getHealthStatus,
    getHealthColor,
    getRecommendations,
    calculateEngagementScore,
    calculateRevenueScore,
    calculateSupportScore,
    calculateProductUsageScore
  }
}
