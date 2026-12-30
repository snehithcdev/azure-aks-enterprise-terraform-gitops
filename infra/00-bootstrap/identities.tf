resource "azurerm_user_assigned_identity" "gh_plan" {
  name                = "id-${var.prefix}-gh-plan"
  resource_group_name = azurerm_resource_group.cicd.name
  location            = azurerm_resource_group.cicd.location
  tags                = local.tags
}

resource "azurerm_user_assigned_identity" "gh_apply" {
  name                = "id-${var.prefix}-gh-apply"
  resource_group_name = azurerm_resource_group.cicd.name
  location            = azurerm_resource_group.cicd.location
  tags                = local.tags
}
