output "resource_group_name" {
  description = "Hub resource group name."
  value       = azurerm_resource_group.hub.name
}

output "vnet_id" {
  description = "Hub VNet ID."
  value       = azurerm_virtual_network.hub.id
}

output "vnet_name" {
  description = "Hub VNet name."
  value       = azurerm_virtual_network.hub.name
}

output "subnet_ids" {
  description = "Hub subnet IDs, keyed by subnet name."
  value       = { for name, subnet in azurerm_subnet.hub : name => subnet.id }
}
