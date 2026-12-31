resource "azurerm_firewall" "hub" {
  name                = "fw-${var.prefix}-hub"
  location            = var.location
  resource_group_name = local.hub_resource_group_name
  sku_name            = "AZFW_VNet"
  sku_tier            = var.firewall_sku_tier
  firewall_policy_id  = azurerm_firewall_policy.main.id

  ip_configuration {
    name                 = "ipconfig-data"
    subnet_id            = data.terraform_remote_state.hub.outputs.subnet_ids["AzureFirewallSubnet"]
    public_ip_address_id = azurerm_public_ip.firewall.id
  }

  management_ip_configuration {
    name                 = "ipconfig-mgmt"
    subnet_id            = data.terraform_remote_state.hub.outputs.subnet_ids["AzureFirewallManagementSubnet"]
    public_ip_address_id = azurerm_public_ip.firewall_mgmt.id
  }

  tags = local.tags
}
