data "terraform_remote_state" "hub" {
  backend = "azurerm"

  config = {
    resource_group_name  = "rg-aeb-tfstate"
    storage_account_name = "staebtfstate15338"
    container_name       = "tfstate"
    key                  = "hub.tfstate"
    use_azuread_auth     = true
  }
}

data "terraform_remote_state" "shared" {
  backend = "azurerm"

  config = {
    resource_group_name  = "rg-aeb-tfstate"
    storage_account_name = "staebtfstate15338"
    container_name       = "tfstate"
    key                  = "shared.tfstate"
    use_azuread_auth     = true
  }
}
