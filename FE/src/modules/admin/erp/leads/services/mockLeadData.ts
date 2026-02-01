/**
 * Mock Lead Data Generator
 * Provides fake data for testing UI without backend
 */

import type { Lead, LeadListResponse } from '../types/lead'

const FIRST_NAMES = ['Nguyễn', 'Trần', 'Lê', 'Phạm', 'Hoàng', 'Huỳnh', 'Võ', 'Đặng', 'Bùi', 'Đỗ']
const LAST_NAMES = ['Văn Anh', 'Thị Bình', 'Minh Châu', 'Hoàng Dũng', 'Thị Hoa', 'Văn Khoa', 'Thị Lan', 'Minh Nam', 'Thị Oanh', 'Văn Phong']
const COMPANIES = ['FPT Software', 'Viettel', 'VNPT', 'CMC Corporation', 'TMA Solutions', 'NashTech', 'KMS Technology', 'Tiki', 'Shopee Vietnam', 'Grab Vietnam']
const SOURCES = ['web_form', 'referral', 'campaign', 'manual', 'import', 'api']
const STATUSES = ['new', 'contacted', 'qualified', 'unqualified', 'converted', 'lost']
const GRADES = ['A', 'B', 'C', 'D']

function randomItem<T>(array: T[]): T {
  return array[Math.floor(Math.random() * array.length)]
}

function randomNumber(min: number, max: number): number {
  return Math.floor(Math.random() * (max - min + 1)) + min
}

function generateMockLead(id: number): Lead {
  const firstName = randomItem(FIRST_NAMES)
  const lastName = randomItem(LAST_NAMES)
  const company = randomItem(COMPANIES)
  const source = randomItem(SOURCES) as Lead['source']
  const status = randomItem(STATUSES) as Lead['status']
  const grade = randomItem(GRADES) as Lead['grade']
  const score = randomNumber(0, 100)
  
  return {
    id,
    company_name: company,
    contact_name: `${firstName} ${lastName}`,
    email: `${firstName.toLowerCase()}.${lastName.toLowerCase().replace(/\s+/g, '')}@${company.toLowerCase().replace(/\s+/g, '')}.vn`,
    phone: `0${randomNumber(900000000, 999999999)}`,
    title: randomItem(['CEO', 'CTO', 'Manager', 'Director', 'Team Lead']),
    source,
    status,
    score,
    grade,
    website: `https://www.${company.toLowerCase().replace(/\s+/g, '')}.vn`,
    industry: randomItem(['Technology', 'Finance', 'Healthcare', 'Education', 'Retail']),
    company_size: randomItem(['1-10', '11-50', '51-200', '201-500', '501-1000', '1000+']),
    number_of_employees: randomNumber(10, 1000),
    annual_revenue: randomNumber(1000000, 100000000),
    assigned_to: randomNumber(1, 10),
    tags: [source, status],
    created_at: new Date(Date.now() - randomNumber(0, 90) * 24 * 60 * 60 * 1000).toISOString(),
    updated_at: new Date().toISOString()
  }
}

export function generateMockLeads(count: number = 50): Lead[] {
  const leads: Lead[] = []
  for (let i = 1; i <= count; i++) {
    leads.push(generateMockLead(i))
  }
  return leads
}

export function getMockLeadListResponse(page: number = 1, perPage: number = 20): LeadListResponse {
  const allLeads = generateMockLeads(50)
  const start = (page - 1) * perPage
  const end = start + perPage
  const paginatedLeads = allLeads.slice(start, end)
  
  return {
    data: paginatedLeads,
    total: allLeads.length,
    per_page: perPage,
    current_page: page,
    last_page: Math.ceil(allLeads.length / perPage)
  }
}

export function getMockLeadById(id: number): Lead {
  return generateMockLead(id)
}
