data "aws_caller_identity" "current" {}

locals {
  account_id = data.aws_caller_identity.current.account_id
}

module "github_actions" {
  source = "./modules/github-actions"

  workload_paths = var.foundation
  ses_sender     = var.ses_sender

  aws_region        = var.aws_region
  oidc_provider_arn = aws_iam_openid_connect_provider.github_actions.arn

  lz_k3s_oidc_provider_arn                   = "arn:aws:iam::${local.account_id}:oidc-provider/${var.foundation.k3s_oidc_issuer}"
  lz_k3s_workload_boundary_arn               = "arn:aws:iam::${local.account_id}:policy${var.foundation.k3s_policy_path}${var.foundation.k3s_workload_boundary_name}"
  vm_workloads_parameter_reader_boundary_arn = "arn:aws:iam::${local.account_id}:policy${var.foundation.vm_workloads_policy_path}${var.foundation.vm_workloads_parameter_reader_boundary_name}"

  state_bucket_name    = var.foundation.state_bucket_name
  state_bucket_arn     = "arn:aws:s3:::${var.foundation.state_bucket_name}"
  state_lock_table_arn = "arn:aws:dynamodb:${var.aws_region}:${local.account_id}:table/${var.foundation.state_lock_table_name}"
}
