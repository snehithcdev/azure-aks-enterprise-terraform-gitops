locals {
  name_suffix = "${var.prefix}-spoke-${var.environment}"

  tags = {
    project     = var.prefix
    layer       = "20-spoke"
    environment = var.environment
    managed_by  = "terraform"
  }
}

resource "azurerm_resource_group" "spoke" {
  name     = "rg-${local.name_suffix}"
  location = var.location
  tags     = local.tags
}

resource "azurerm_virtual_network" "spoke" {
  name                = "vnet-${local.name_suffix}"
  resource_group_name = azurerm_resource_group.spoke.name
  location            = azurerm_resource_group.spoke.location
  address_space       = var.spoke_address_space
  tags                = local.tags
}
