variable "location" {
  description = "Azure region for the firewall (same as the hub VNet)"
  type        = string
  default     = "eastus"
}

variable "prefix" {
  description = "Short project prefix used in resource names"
  type        = string
  default     = "aeb"
}

variable "firewall_sku_tier" {
  description = "Azure Firewall tier: Basic for dev cost, Standard or Premium for production"
  type        = string
  default     = "Basic"

  validation {
    condition     = contains(["Basic", "Standard", "Premium"], var.firewall_sku_tier)
    error_message = "firewall_sku_tier must be Basic, Standard or Premium."
  }
}
