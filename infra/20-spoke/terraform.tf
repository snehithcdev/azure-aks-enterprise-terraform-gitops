terraform {
  required_version = ">= 1.9"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  # The state key is supplied per environment at init time, e.g.
  # terraform init -backend-config=dev.backend.hcl
  backend "azurerm" {
    resource_group_name  = "rg-aeb-tfstate"
    storage_account_name = "staebtfstate15338"
    container_name       = "tfstate"
    use_azuread_auth     = true
  }
}

provider "azurerm" {
  features {}
  resource_provider_registrations = "none"
}
