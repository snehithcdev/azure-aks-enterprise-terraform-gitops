resource "azurerm_monitor_diagnostic_setting" "firewall" {
  name                           = "diag-fw-${var.prefix}-hub"
  target_resource_id             = azurerm_firewall.hub.id
  log_analytics_workspace_id     = data.terraform_remote_state.shared.outputs.log_analytics_workspace_id
  log_analytics_destination_type = "Dedicated"

  enabled_log {
    category_group = "allLogs"
  }
}
