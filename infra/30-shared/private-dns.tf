resource "azurerm_private_dns_zone" "main" {
  for_each = var.private_dns_zones

  name                = each.value
  resource_group_name = azurerm_resource_group.shared.name
  tags                = local.tags
}

resource "azurerm_private_dns_zone_virtual_network_link" "hub" {
  for_each = var.private_dns_zones

  name                  = "link-${each.key}-hub"
  resource_group_name   = azurerm_resource_group.shared.name
  private_dns_zone_name = azurerm_private_dns_zone.main[each.key].name
  virtual_network_id    = data.terraform_remote_state.hub.outputs.vnet_id
  registration_enabled  = false
  tags                  = local.tags
}
