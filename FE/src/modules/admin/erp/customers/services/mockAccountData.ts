/**
 * Mock Account Data Generator
 * Provides fake data for testing UI without backend
 */

import type { Account, AccountListResponse, AccountType, AccountLifecycleStage, AccountHealthStatus } from '../types/account'

const COMPANIES = [
  'FPT Software', 'Viettel Group', 'VNPT Technology', 'CMC Corporation', 
  'TMA Solutions', 'NashTech Vietnam', 'KMS Technology', 'Tiki Corporation',
  'Shopee Vietnam', 'Grab Vietnam', 'VNG Corporation', 'Sendo', 
  'VinID', 'MoMo', 'ZaloPay', 'VietnamWorks', 'TopCV', 'Cốc Cốc'
]

const INDUSTRIES = ['Technology', 'E-commerce', 'Fintech', 'Logistics', 'Education', 'Healthcare']
const TYPES = ['customer', 'prospect', 'partner', 'competitor']
const LIFECYCLE_STAGES = ['lead', 'opportunity', 'customer', 'at_risk', 'churned']
const HEALTH_STATUSES = ['healthy', 'at_risk', 'critical']

function randomItem<T>(array: T[]): T {
  return array[Math.floor(Math.random() * array.length)]
}

function randomNumber(min: number, max: number): number {
  return Math.floor(Math.random() * (max - min + 1)) + min
}

function generateMockAccount(id: number): Account {
  const name = randomItem(COMPANIES)
  const type = randomItem(TYPES) as AccountType
  const industry = randomItem(INDUSTRIES)
  const lifecycle_stage = randomItem(LIFECYCLE_STAGES) as AccountLifecycleStage
  const health_status = randomItem(HEALTH_STATUSES) as AccountHealthStatus
  const health_score = randomNumber(0, 100)
  
  return {
    id,
    name,
    type,
    industry,
    website: `https://www.${name.toLowerCase().replace(/\s+/g, '')}.vn`,
    billing_address: {
      street: `${randomNumber(1, 999)} Đường ${randomItem(['Lê Lợi', 'Nguyễn Huệ', 'Trần Hưng Đạo'])}`,
      city: 'TP.HCM',
      state: 'Hồ Chí Minh',
      country: 'Vietnam'
    },
    shipping_address: {
      street: `${randomNumber(1, 999)} Đường ${randomItem(['Lê Lợi', 'Nguyễn Huệ', 'Trần Hưng Đạo'])}`,
      city: 'TP.HCM',
      state: 'Hồ Chí Minh',
      country: 'Vietnam'
    },
    description: `Leading ${industry} company in Vietnam`,
    employee_count: randomNumber(50, 5000),
    annual_revenue: randomNumber(1000000, 500000000),
    lifecycle_stage,
    health_status,
    health_score,
    parent_account_id: Math.random() > 0.7 ? randomNumber(1, 10) : undefined,
    tags: [type, industry],
    created_at: new Date(Date.now() - randomNumber(0, 365) * 24 * 60 * 60 * 1000).toISOString(),
    updated_at: new Date().toISOString()
  }
}

export function generateMockAccounts(count: number = 30): Account[] {
  const accounts: Account[] = []
  for (let i = 1; i <= count; i++) {
    accounts.push(generateMockAccount(i))
  }
  return accounts
}

export function getMockAccountListResponse(page: number = 1, perPage: number = 15): AccountListResponse {
  const allAccounts = generateMockAccounts(30)
  const start = (page - 1) * perPage
  const end = start + perPage
  const paginatedAccounts = allAccounts.slice(start, end)
  
  return {
    items: paginatedAccounts,
    meta: {
      total: allAccounts.length,
      per_page: perPage,
      current_page: page,
      last_page: Math.ceil(allAccounts.length / perPage)
    }
  }
}

export function getMockAccountById(id: number): Account {
  return generateMockAccount(id)
}
