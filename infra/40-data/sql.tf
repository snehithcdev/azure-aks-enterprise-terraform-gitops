resource "azurerm_mssql_server" "main" {
  name                          = "sql-${local.name_suffix}-${random_string.suffix.result}"
  location                      = azurerm_resource_group.data.location
  resource_group_name           = azurerm_resource_group.data.name
  version                       = "12.0"
  minimum_tls_version           = "1.2"
  public_network_access_enabled = false

  azuread_administrator {
    login_username              = var.sql_admin_group_name
    object_id                   = var.sql_admin_group_object_id
    azuread_authentication_only = true
  }

  identity {
    type = "SystemAssigned"
  }

  tags = local.tags
}

resource "azurerm_mssql_database" "app" {
  name                        = "sqldb-app"
  server_id                   = azurerm_mssql_server.main.id
  sku_name                    = var.sql_sku
  min_capacity                = var.sql_min_capacity
  auto_pause_delay_in_minutes = var.sql_auto_pause_minutes
  max_size_gb                 = var.sql_max_size_gb
  storage_account_type        = "Local"
  zone_redundant              = false

  tags = local.tags
}

resource "azurerm_private_endpoint" "sql" {
  name                = "pe-sql-${local.name_suffix}"
  location            = azurerm_resource_group.data.location
  resource_group_name = azurerm_resource_group.data.name
  subnet_id           = data.terraform_remote_state.spoke.outputs.subnet_ids["snet-data"]

  private_service_connection {
    name                           = "psc-sql-${local.name_suffix}"
    private_connection_resource_id = azurerm_mssql_server.main.id
    subresource_names              = ["sqlServer"]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "default"
    private_dns_zone_ids = [data.terraform_remote_state.shared.outputs.private_dns_zone_ids["sql"]]
  }

  tags = local.tags
}
