variable "location" {
  description = "Azure region for the hub network."
  type        = string
  default     = "eastus"
}

variable "prefix" {
  description = "Short project prefix used in resource names."
  type        = string
  default     = "aeb"
}

variable "hub_address_space" {
  description = "Address space for the hub VNet."
  type        = list(string)
}

variable "hub_subnets" {
  description = "Hub subnets, keyed by subnet name."
  type = map(object({
    address_prefixes = list(string)
  }))
}

variable "tflint_test_unused" {
  description = "Deliberately unused, to prove tflint catches it. Remove after the test."
  type        = string
  default     = "test"
}
