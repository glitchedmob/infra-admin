terraform_binary = "tofu"

locals {
  state_keys = {
    "aws/foundation"     = "aws-global/terraform.tfstate"
    "aws/github-actions" = "admin/aws/github-actions/terraform.tfstate"
    "aws/ses"            = "admin/aws/ses/terraform.tfstate"
    "gcp/tip-calculator" = "gcp-core/terraform.tfstate"
    "github"             = "admin/github/terraform.tfstate"
  }
}

remote_state {
  backend = "s3"

  config = {
    bucket         = "levizitting-infra-tf-state"
    key            = local.state_keys[path_relative_to_include()]
    region         = "us-east-2"
    dynamodb_table = "terraform-locks"
    encrypt        = true
    use_lockfile   = true
  }
}

# The original aws-global state still owns all AWS resources until the split.
exclude {
  if      = true
  actions = ["apply", "destroy"]
  no_run  = true
}
