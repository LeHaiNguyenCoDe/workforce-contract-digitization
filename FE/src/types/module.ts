/**
 * Module Management Types
 */

export type ModuleId = string

export interface ModuleAuthor {
  name: string
  email?: string
  website?: string
}

export interface ModuleManifest {
  id: ModuleId
  name: string
  version: string
  description: string
  
  // Categorization
  category: 'core' | 'erp' | 'crm' | 'hrm' | 'marketing' | 'system'
  icon?: string // RemixIcon
  
  // Metadata
  author?: ModuleAuthor
  license?: 'MIT' | 'Proprietary' | 'Enterprise'
  
  // Requirements
  dependencies?: ModuleId[] // IDs of required modules
  minAppVersion?: string
  
  // UI Integration
  active?: boolean // Is currently enabled?
  configurable?: boolean // Has settings page?
}

// Module Registry (runtime state)
export interface ModuleState {
  manifest: ModuleManifest
  isLoaded: boolean
  error?: string
}
