variable "location" {
  description = "Azure region for the spoke network."
  type        = string
  default     = "eastus"
}

variable "prefix" {
  description = "Short project prefix used in resource names."
  type        = string
  default     = "aeb"
}

variable "environment" {
  description = "Environment name (dev or prod)."
  type        = string

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "environment must be either \"dev\" or \"prod\"."
  }
}

variable "spoke_address_space" {
  description = "Address space for the spoke VNet."
  type        = list(string)
}

variable "spoke_subnets" {
  description = "Spoke subnets, keyed by subnet name."
  type = map(object({
    address_prefixes = list(string)
  }))
}
