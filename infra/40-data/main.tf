locals {
  name_suffix = "${var.prefix}-${var.environment}"

  tags = {
    project     = "azure-aks-enterprise-terraform-gitops"
    environment = var.environment
    layer       = "40-data"
    managed_by  = "terraform"
  }
}

resource "random_string" "suffix" {
  length  = 6
  upper   = false
  special = false
}

resource "azurerm_resource_group" "data" {
  name     = "rg-${local.name_suffix}-data"
  location = var.location
  tags     = local.tags
}
