import {
  to = github_repository.infra_admin
  id = "infra-admin"
}

resource "github_repository" "infra_admin" {
  name        = "infra-admin"
  description = "LZ AWS, GCP and GitHub administration with OpenTofu and Terragrunt"
  visibility  = "public"

  has_issues   = true
  has_projects = true
  has_wiki     = true

  lifecycle {
    prevent_destroy = true
  }
}
