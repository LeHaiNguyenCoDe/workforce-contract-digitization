import type { Attribute } from '../../attributes/types'

export interface AttributeGroup {
  id: number // or string (temp id for new groups)
  name: string
  position: number
  attribute_ids: number[] // IDs of attributes in this group
  attributes?: Attribute[] // Hydrated attributes
}

export interface AttributeSet {
  id: number
  name: string
  groups: AttributeGroup[]
}
