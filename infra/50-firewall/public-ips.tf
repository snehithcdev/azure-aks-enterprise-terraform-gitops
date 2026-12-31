resource "azurerm_public_ip" "firewall" {
  name                = "pip-${var.prefix}-fw"
  location            = var.location
  resource_group_name = local.hub_resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"

  tags = local.tags
}

resource "azurerm_public_ip" "firewall_mgmt" {
  name                = "pip-${var.prefix}-fw-mgmt"
  location            = var.location
  resource_group_name = local.hub_resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"

  tags = local.tags
}
