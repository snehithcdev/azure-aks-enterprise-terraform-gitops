output "gh_plan_client_id" {
  description = "Client ID for the GitHub plan identity (AZURE_CLIENT_ID_PLAN)."
  value       = azurerm_user_assigned_identity.gh_plan.client_id
}

output "gh_apply_client_id" {
  description = "Client ID for the GitHub apply identity (AZURE_CLIENT_ID_APPLY)."
  value       = azurerm_user_assigned_identity.gh_apply.client_id
}

output "tenant_id" {
  description = "Entra ID tenant ID (AZURE_TENANT_ID)."
  value       = data.azurerm_subscription.current.tenant_id
}
