resource "random_string" "acr_suffix" {
  length  = 6
  lower   = true
  upper   = false
  numeric = true
  special = false
}

resource "azurerm_container_registry" "main" {
  #checkov:skip=CKV_AZURE_139:Basic SKU cannot use private endpoints; Premium deferred for cost in lab
  #checkov:skip=CKV_AZURE_165:Single-region baseline; geo-replication (Premium) revisited in multi-region phase
  #checkov:skip=CKV_AZURE_233:Zone redundancy requires Premium; deferred for cost in lab
  #checkov:skip=CKV_AZURE_237:Dedicated data endpoints require Premium; deferred for cost in lab
  #checkov:skip=CKV_AZURE_167:Retention policy requires Premium; images cleaned up manually in lab
  #checkov:skip=CKV_AZURE_166:Quarantine requires Premium; compensated by Trivy image scanning in CI
  #checkov:skip=CKV_AZURE_164:Content trust requires Premium; deferred for cost in lab
  #checkov:skip=CKV_AZURE_163:Registry scanning needs Defender for Containers; compensated by Trivy image scanning in CI
  name                = "acr${var.prefix}${random_string.acr_suffix.result}"
  resource_group_name = azurerm_resource_group.shared.name
  location            = azurerm_resource_group.shared.location
  sku                 = "Basic"
  admin_enabled       = false
  tags                = local.tags
}
