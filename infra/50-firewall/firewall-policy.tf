resource "azurerm_firewall_policy" "main" {
  #checkov:skip=CKV_AZURE_220:IDPS requires the Premium tier; Basic is used for dev cost, prod would use Premium with IDPS in Deny mode
  name                     = "afwp-${var.prefix}-hub"
  location                 = var.location
  resource_group_name      = local.hub_resource_group_name
  sku                      = var.firewall_sku_tier
  threat_intelligence_mode = "Alert"

  tags = local.tags
}
