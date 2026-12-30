resource "azurerm_subnet" "spoke" {
  for_each = var.spoke_subnets

  name                 = each.key
  resource_group_name  = azurerm_resource_group.spoke.name
  virtual_network_name = azurerm_virtual_network.spoke.name
  address_prefixes     = each.value.address_prefixes

  # Private subnets: no implicit internet egress; all outbound traffic must go through the hub firewall
  default_outbound_access_enabled = false
}
