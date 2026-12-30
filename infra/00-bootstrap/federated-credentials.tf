resource "azurerm_federated_identity_credential" "gh_plan_pr" {
  name                      = "fic-github-pull-request"
  user_assigned_identity_id = azurerm_user_assigned_identity.gh_plan.id
  issuer                    = "https://token.actions.githubusercontent.com"
  audience                  = ["api://AzureADTokenExchange"]
  subject                   = "${local.github_subject_prefix}:pull_request"
}

resource "azurerm_federated_identity_credential" "gh_apply_env_dev" {
  name                      = "fic-github-env-dev"
  user_assigned_identity_id = azurerm_user_assigned_identity.gh_apply.id
  issuer                    = "https://token.actions.githubusercontent.com"
  audience                  = ["api://AzureADTokenExchange"]
  subject                   = "${local.github_subject_prefix}:environment:dev"
}
