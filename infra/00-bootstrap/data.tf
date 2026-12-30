data "azurerm_subscription" "current" {}

data "azurerm_storage_account" "state" {
  name                = "staebtfstate15338"
  resource_group_name = "rg-aeb-tfstate"
}
