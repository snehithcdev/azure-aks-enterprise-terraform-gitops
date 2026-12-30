locals {
  tags = {
    project    = var.prefix
    layer      = "30-shared"
    managed_by = "terraform"
  }
}

resource "azurerm_resource_group" "shared" {
  name     = "rg-${var.prefix}-shared"
  location = var.location
  tags     = local.tags
}
