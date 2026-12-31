locals {
  hub_resource_group_name = data.terraform_remote_state.hub.outputs.resource_group_name

  tags = {
    project     = "azure-aks-enterprise-terraform-gitops"
    environment = "shared"
    layer       = "50-firewall"
    managed_by  = "terraform"
  }
}
