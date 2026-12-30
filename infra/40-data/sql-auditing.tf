resource "azurerm_monitor_diagnostic_setting" "sql_audit" {
  name                       = "diag-sql-audit-${local.name_suffix}"
  target_resource_id         = "${azurerm_mssql_server.main.id}/databases/master"
  log_analytics_workspace_id = data.terraform_remote_state.shared.outputs.log_analytics_workspace_id

  enabled_log {
    category = "SQLSecurityAuditEvents"
  }
}

resource "azurerm_mssql_server_extended_auditing_policy" "main" {
  server_id              = azurerm_mssql_server.main.id
  log_monitoring_enabled = true

  depends_on = [azurerm_monitor_diagnostic_setting.sql_audit]
}
