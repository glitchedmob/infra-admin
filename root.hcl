terraform_binary = "tofu"

locals {
  aws = read_terragrunt_config("${get_repo_root()}/aws/aws.hcl")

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
    bucket         = local.aws.locals.state_bucket_name
    key            = local.state_keys[path_relative_to_include()]
    region         = local.aws.inputs.aws_region
    dynamodb_table = local.aws.locals.state_lock_table_name
    encrypt        = true
  }
}

# The original aws-global state still owns all AWS resources until the split.
exclude {
  if      = true
  actions = ["apply", "destroy"]
  no_run  = true
}
