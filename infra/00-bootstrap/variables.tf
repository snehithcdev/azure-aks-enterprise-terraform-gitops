variable "location" {
  description = "Azure region for bootstrap resources."
  type        = string
  default     = "eastus"
}

variable "prefix" {
  description = "Short project prefix used in resource names."
  type        = string
  default     = "aeb"
}

variable "github_owner" {
  description = "GitHub user or organization that owns the repo."
  type        = string
}

variable "github_repo" {
  description = "GitHub repository name."
  type        = string
}

variable "github_owner_id" {
  description = "Numeric GitHub owner ID (used in OIDC subject claims)."
  type        = string
}

variable "github_repo_id" {
  description = "Numeric GitHub repository ID (used in OIDC subject claims)."
  type        = string
}
