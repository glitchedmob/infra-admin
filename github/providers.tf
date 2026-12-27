variable "github_token" {
  type      = string
  sensitive = true
  ephemeral = true
}

provider "github" {
  token = var.github_token
  owner = "glitchedmob"
}
