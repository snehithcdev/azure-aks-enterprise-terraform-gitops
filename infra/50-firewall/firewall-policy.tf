resource "azurerm_firewall_policy" "main" {
  name                     = "afwp-${var.prefix}-hub"
  location                 = var.location
  resource_group_name      = local.hub_resource_group_name
  sku                      = var.firewall_sku_tier
  threat_intelligence_mode = "Alert"

  tags = local.tags
}
