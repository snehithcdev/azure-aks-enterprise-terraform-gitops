resource "azurerm_key_vault" "main" {
  name                = "kv-${local.name_suffix}-${random_string.suffix.result}"
  location            = azurerm_resource_group.data.location
  resource_group_name = azurerm_resource_group.data.name
  tenant_id           = data.azurerm_client_config.current.tenant_id
  sku_name            = "standard"

  rbac_authorization_enabled    = true
  soft_delete_retention_days    = var.kv_soft_delete_days
  purge_protection_enabled      = true
  public_network_access_enabled = false

  network_acls {
    default_action = "Deny"
    bypass         = "AzureServices"
  }

  lifecycle {
    prevent_destroy = true
  }

  tags = local.tags
}

resource "azurerm_private_endpoint" "key_vault" {
  name                = "pe-kv-${local.name_suffix}"
  location            = azurerm_resource_group.data.location
  resource_group_name = azurerm_resource_group.data.name
  subnet_id           = data.terraform_remote_state.spoke.outputs.subnet_ids["snet-data"]

  private_service_connection {
    name                           = "psc-kv-${local.name_suffix}"
    private_connection_resource_id = azurerm_key_vault.main.id
    subresource_names              = ["vault"]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "default"
    private_dns_zone_ids = [data.terraform_remote_state.shared.outputs.private_dns_zone_ids["keyvault"]]
  }

  tags = local.tags
}
