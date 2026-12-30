variable "location" {
  description = "Azure region for shared services."
  type        = string
  default     = "eastus"
}

variable "prefix" {
  description = "Short project prefix used in resource names."
  type        = string
  default     = "aeb"
}

variable "log_retention_days" {
  description = "Days to keep logs in the Log Analytics workspace."
  type        = number
  default     = 30
}

variable "log_daily_quota_gb" {
  description = "Daily ingestion cap in GB for the Log Analytics workspace (cost guardrail)."
  type        = number
  default     = 1
}

variable "private_dns_zones" {
  description = "Private DNS zones for private endpoints, keyed by a short name."
  type        = map(string)
  default = {
    keyvault = "privatelink.vaultcore.azure.net"
    sql      = "privatelink.database.windows.net"
  }
}
