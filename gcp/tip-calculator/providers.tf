variable "google_access_token" {
  type      = string
  sensitive = true
  ephemeral = true
}

provider "google" {
  access_token                    = var.google_access_token
  add_terraform_attribution_label = false
  deletion_policy                 = "PREVENT"
}

provider "google-beta" {
  access_token                    = var.google_access_token
  add_terraform_attribution_label = false
  deletion_policy                 = "PREVENT"
  user_project_override           = true
}
