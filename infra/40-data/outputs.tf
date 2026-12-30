output "resource_group_name" {
  description = "Data tier resource group"
  value       = azurerm_resource_group.data.name
}

output "key_vault_id" {
  description = "Key Vault resource ID (for RBAC role assignments)"
  value       = azurerm_key_vault.main.id
}

output "key_vault_name" {
  description = "Key Vault name"
  value       = azurerm_key_vault.main.name
}

output "key_vault_uri" {
  description = "Key Vault URI the app uses to read secrets"
  value       = azurerm_key_vault.main.vault_uri
}

output "sql_server_id" {
  description = "SQL server resource ID"
  value       = azurerm_mssql_server.main.id
}

output "sql_server_fqdn" {
  description = "SQL server hostname the app connects to"
  value       = azurerm_mssql_server.main.fully_qualified_domain_name
}

output "sql_database_name" {
  description = "Application database name"
  value       = azurerm_mssql_database.app.name
}
