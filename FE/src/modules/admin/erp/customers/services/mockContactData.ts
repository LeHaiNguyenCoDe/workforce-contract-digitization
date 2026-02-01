/**
 * Mock Contact Data Generator
 * Provides fake data for testing UI without backend
 */

import type { Contact, ContactListResponse, ContactRole } from '../types/contact'

const FIRST_NAMES = ['Nguyễn Văn', 'Trần Thị', 'Lê Minh', 'Phạm Hoàng', 'Hoàng Thị', 'Huỳnh Văn', 'Võ Thị', 'Đặng Minh', 'Bùi Thị', 'Đỗ Văn']
const LAST_NAMES = ['Anh', 'Bình', 'Châu', 'Dũng', 'Hoa', 'Khoa', 'Lan', 'Nam', 'Oanh', 'Phong', 'Quân', 'Trang', 'Uyên', 'Vân', 'Xuân']
const TITLES = ['CEO', 'CTO', 'CFO', 'COO', 'VP Sales', 'VP Marketing', 'Director', 'Manager', 'Team Lead', 'Senior Engineer']
const ROLES: ContactRole[] = ['decision_maker', 'influencer', 'end_user', 'champion', 'blocker']
const DEPARTMENTS = ['Sales', 'Marketing', 'Engineering', 'Finance', 'Operations', 'HR']

function randomItem<T>(array: T[]): T {
  return array[Math.floor(Math.random() * array.length)]
}

function randomNumber(min: number, max: number): number {
  return Math.floor(Math.random() * (max - min + 1)) + min
}

function generateMockContact(id: number): Contact {
  const firstName = randomItem(FIRST_NAMES)
  const lastName = randomItem(LAST_NAMES)
  const title = randomItem(TITLES)
  const role = randomItem(ROLES)
  const department = randomItem(DEPARTMENTS)
  
  return {
    id,
    first_name: firstName,
    last_name: lastName,
    email: `${firstName.toLowerCase().replace(/\s+/g, '.')}.${lastName.toLowerCase()}@company.vn`,
    phone: `0${randomNumber(900000000, 999999999)}`,
    mobile: `0${randomNumber(900000000, 999999999)}`,
    title,
    department,
    role,
    account_id: randomNumber(1, 30),
    is_primary: Math.random() > 0.8,
    linkedin_url: `https://linkedin.com/in/${firstName.toLowerCase()}-${lastName.toLowerCase()}`,
    communication_preferences: {
      email: true,
      phone: true,
      sms: false,
      whatsapp: false,
      preferred_method: 'email'
    },
    tags: [role, department],
    created_at: new Date(Date.now() - randomNumber(0, 180) * 24 * 60 * 60 * 1000).toISOString(),
    updated_at: new Date().toISOString()
  }
}

export function generateMockContacts(count: number = 40): Contact[] {
  const contacts: Contact[] = []
  for (let i = 1; i <= count; i++) {
    contacts.push(generateMockContact(i))
  }
  return contacts
}

export function getMockContactListResponse(page: number = 1, perPage: number = 15): ContactListResponse {
  const allContacts = generateMockContacts(40)
  const start = (page - 1) * perPage
  const end = start + perPage
  const paginatedContacts = allContacts.slice(start, end)
  
  return {
    items: paginatedContacts,
    meta: {
      total: allContacts.length,
      per_page: perPage,
      current_page: page,
      last_page: Math.ceil(allContacts.length / perPage)
    }
  }
}

export function getMockContactById(id: number): Contact {
  return generateMockContact(id)
}
