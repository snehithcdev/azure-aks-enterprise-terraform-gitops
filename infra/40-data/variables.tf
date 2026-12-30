variable "location" {
  description = "Azure region for the data tier"
  type        = string
  default     = "eastus"
}

variable "prefix" {
  description = "Short project prefix used in resource names"
  type        = string
  default     = "aeb"
}

variable "environment" {
  description = "Environment name (dev or prod)"
  type        = string

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "environment must be dev or prod."
  }
}

variable "kv_soft_delete_days" {
  description = "Days a deleted vault or secret can be recovered"
  type        = number
  default     = 7
}

variable "sql_sku" {
  description = "SQL database SKU (GP_S = General Purpose serverless)"
  type        = string
  default     = "GP_S_Gen5_1"
}

variable "sql_min_capacity" {
  description = "Minimum vCores when the database is running"
  type        = number
  default     = 0.5
}

variable "sql_auto_pause_minutes" {
  description = "Idle minutes before the database pauses"
  type        = number
  default     = 60
}

variable "sql_max_size_gb" {
  description = "Maximum database size in GB"
  type        = number
  default     = 2
}

variable "sql_admin_group_name" {
  description = "Entra ID group that is the SQL server admin"
  type        = string
}

variable "sql_admin_group_object_id" {
  description = "Object ID of the Entra ID SQL admin group"
  type        = string
}

variable "sql_location" {
  description = "Region for the SQL server; separate from location because SQL provisioning is restricted in East US for this subscription (see ADR 0002)"
  type        = string
  default     = "centralus"
}
