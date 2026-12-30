resource "azurerm_network_security_group" "spoke" {
  for_each = var.spoke_subnets

  name                = "nsg-${replace(each.key, "snet-", "")}-${local.name_suffix}"
  resource_group_name = azurerm_resource_group.spoke.name
  location            = azurerm_resource_group.spoke.location
  tags                = local.tags
}

resource "azurerm_subnet_network_security_group_association" "spoke" {
  for_each = var.spoke_subnets

  subnet_id                 = azurerm_subnet.spoke[each.key].id
  network_security_group_id = azurerm_network_security_group.spoke[each.key].id
}
