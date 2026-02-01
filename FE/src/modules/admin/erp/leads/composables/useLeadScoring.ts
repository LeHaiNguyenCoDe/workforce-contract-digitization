/**
 * Lead Scoring Composable
 * Implements automatic lead scoring based on demographic, behavioral, and engagement factors
 */

import { computed } from 'vue'
import type { Lead, LeadGrade, LeadScoreBreakdown } from '../types/lead'
import { LEAD_GRADES } from '../configs/leadStatuses'

export function useLeadScoring() {
  /**
   * Calculate demographic score (0-40 points)
   */
  const calculateDemographicScore = (lead: Lead): number => {
    let score = 0

    // Company Size Score (0-15 points)
    const companySizeScores: Record<string, number> = {
      '1000+': 15,
      '501-1000': 12,
      '201-500': 10,
      '51-200': 7,
      '11-50': 4,
      '1-10': 2
    }
    if (lead.company_size) {
      score += companySizeScores[lead.company_size] || 0
    }

    // Industry Match (0-10 points)
    // TODO: Configure target industries in settings
    const targetIndustries = ['Technology', 'Healthcare', 'Finance']
    if (lead.industry && targetIndustries.includes(lead.industry)) {
      score += 10
    }

    // Budget Range (0-10 points)
    if (lead.budget_range) {
      // Simple check if budget is mentioned
      score += 10
    }

    // Timeline (0-5 points)
    const timelineScores: Record<string, number> = {
      'immediate': 5,
      '1-3_months': 4,
      '3-6_months': 3,
      '6-12_months': 2,
      '12+_months': 1
    }
    if (lead.timeline) {
      score += timelineScores[lead.timeline] || 0
    }

    return Math.min(score, 40)
  }

  /**
   * Calculate behavioral score (0-30 points)
   * Based on lead activities
   */
  const calculateBehavioralScore = (lead: Lead, activities?: any[]): number => {
    let score = 0

    if (!activities || activities.length === 0) return 0

    // Website visits (max 10 points)
    const websiteVisits = activities.filter(a => a.type === 'website_visit').length
    score += Math.min(websiteVisits, 10)

    // Email opens (max 10 points)
    const emailOpens = activities.filter(a => a.type === 'email_open').length
    score += Math.min(emailOpens, 10)

    // Content downloads (5 points each, max 10)
    const downloads = activities.filter(a => a.type === 'content_download').length
    score += Math.min(downloads * 5, 10)

    return Math.min(score, 30)
  }

  /**
   * Calculate engagement score (0-30 points)
   * Based on direct interactions
   */
  const calculateEngagementScore = (lead: Lead, activities?: any[]): number => {
    let score = 0

    if (!activities || activities.length === 0) return 0

    // Email responses (10 points)
    const emailResponses = activities.filter(a => a.type === 'email' && a.direction === 'inbound').length
    if (emailResponses > 0) score += 10

    // Attended webinar/demo (15 points)
    const attendedEvents = activities.filter(a => a.type === 'meeting' || a.type === 'webinar').length
    if (attendedEvents > 0) score += 15

    // Requested quote (20 points)
    const requestedQuote = activities.some(a => a.type === 'quote_request')
    if (requestedQuote) score += 20

    // Multiple touchpoints (5 points)
    const uniqueTypes = new Set(activities.map(a => a.type))
    if (uniqueTypes.size >= 3) score += 5

    return Math.min(score, 30)
  }

  /**
   * Calculate total lead score
   */
  const calculateScore = (lead: Lead, activities?: any[]): number => {
    const demographic = calculateDemographicScore(lead)
    const behavioral = calculateBehavioralScore(lead, activities)
    const engagement = calculateEngagementScore(lead, activities)

    return Math.min(demographic + behavioral + engagement, 100)
  }

  /**
   * Calculate score breakdown
   */
  const calculateScoreBreakdown = (lead: Lead, activities?: any[]): LeadScoreBreakdown => {
    return {
      demographic: calculateDemographicScore(lead),
      behavioral: calculateBehavioralScore(lead, activities),
      engagement: calculateEngagementScore(lead, activities)
    }
  }

  /**
   * Get grade based on score
   */
  const getGrade = (score: number): LeadGrade => {
    if (score >= 80) return 'A'
    if (score >= 60) return 'B'
    if (score >= 40) return 'C'
    return 'D'
  }

  /**
   * Get grade color
   */
  const getGradeColor = (grade: LeadGrade): string => {
    return LEAD_GRADES[grade].color
  }

  /**
   * Get grade label
   */
  const getGradeLabel = (grade: LeadGrade): string => {
    return LEAD_GRADES[grade].label
  }

  /**
   * Check if lead should be auto-qualified based on score
   */
  const shouldAutoQualify = (score: number): boolean => {
    return score >= 70
  }

  /**
   * Check if lead should be flagged for review
   */
  const shouldFlagForReview = (score: number, status: string): boolean => {
    // Flag if score is high but status is still 'new' or 'contacted'
    return score >= 70 && (status === 'new' || status === 'contacted')
  }

  return {
    calculateScore,
    calculateScoreBreakdown,
    calculateDemographicScore,
    calculateBehavioralScore,
    calculateEngagementScore,
    getGrade,
    getGradeColor,
    getGradeLabel,
    shouldAutoQualify,
    shouldFlagForReview
  }
}
