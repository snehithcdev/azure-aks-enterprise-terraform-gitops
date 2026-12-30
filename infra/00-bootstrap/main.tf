locals {
  tags = {
    project    = var.prefix
    layer      = "00-bootstrap"
    managed_by = "terraform"
  }

  # Front part of every GitHub OIDC subject for this repo, e.g.
  # repo:<owner>@<owner-id>/<repo>@<repo-id>
  github_subject_prefix = "repo:${var.github_owner}@${var.github_owner_id}/${var.github_repo}@${var.github_repo_id}"
}

resource "azurerm_resource_group" "cicd" {
  name     = "rg-${var.prefix}-cicd"
  location = var.location
  tags     = local.tags
}
