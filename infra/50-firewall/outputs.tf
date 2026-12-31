output "firewall_id" {
  description = "Azure Firewall resource ID"
  value       = azurerm_firewall.hub.id
}

output "firewall_name" {
  description = "Azure Firewall name"
  value       = azurerm_firewall.hub.name
}

output "firewall_private_ip" {
  description = "Firewall private IP, used as the next hop in spoke route tables"
  value       = azurerm_firewall.hub.ip_configuration[0].private_ip_address
}

output "firewall_public_ip" {
  description = "Outbound (SNAT) public IP that external services see"
  value       = azurerm_public_ip.firewall.ip_address
}

output "firewall_policy_id" {
  description = "Firewall policy ID, where workload layers add their rule collection groups"
  value       = azurerm_firewall_policy.main.id
}
