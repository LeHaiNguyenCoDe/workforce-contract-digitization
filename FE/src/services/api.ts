/**
 * API Service - Central export for HTTP client
 * Re-exports httpClient from plugins/api for easier imports
 */

import { httpClient } from '@/plugins/api/httpClient'

export default httpClient
export { httpClient as api }
