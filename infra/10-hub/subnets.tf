resource "azurerm_subnet" "hub" {
  #checkov:skip=CKV2_AZURE_31:Hub subnets are Azure Firewall subnets; Azure does not support NSGs on them
  for_each = var.hub_subnets

  name                 = each.key
  resource_group_name  = azurerm_resource_group.hub.name
  virtual_network_name = azurerm_virtual_network.hub.name
  address_prefixes     = each.value.address_prefixes
}
