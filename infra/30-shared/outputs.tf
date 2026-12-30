output "resource_group_name" {
  description = "Shared services resource group name."
  value       = azurerm_resource_group.shared.name
}

output "log_analytics_workspace_id" {
  description = "Log Analytics workspace ID."
  value       = azurerm_log_analytics_workspace.main.id
}

output "acr_id" {
  description = "Container registry ID."
  value       = azurerm_container_registry.main.id
}

output "acr_login_server" {
  description = "Container registry login server, e.g. acraebxxxxxx.azurecr.io."
  value       = azurerm_container_registry.main.login_server
}

output "private_dns_zone_ids" {
  description = "Private DNS zone IDs, keyed by short name."
  value       = { for key, zone in azurerm_private_dns_zone.main : key => zone.id }
}

output "private_dns_zone_names" {
  description = "Private DNS zone names, keyed by short name."
  value       = { for key, zone in azurerm_private_dns_zone.main : key => zone.name }
}
