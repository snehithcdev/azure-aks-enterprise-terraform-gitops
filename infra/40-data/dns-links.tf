resource "azurerm_private_dns_zone_virtual_network_link" "spoke" {
  for_each = data.terraform_remote_state.shared.outputs.private_dns_zone_names

  name                  = "link-${each.key}-spoke-${var.environment}"
  resource_group_name   = data.terraform_remote_state.shared.outputs.resource_group_name
  private_dns_zone_name = each.value
  virtual_network_id    = data.terraform_remote_state.spoke.outputs.vnet_id
  registration_enabled  = false

  tags = local.tags
}
