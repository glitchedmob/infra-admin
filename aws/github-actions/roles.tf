module "github_actions" {
  source = "./modules/github-actions"

  vm_workloads_parameter_reader_boundary_arn = var.foundation.vm_workloads_parameter_reader_boundary_arn

  aws_region                   = var.aws_region
  lz_k3s_oidc_provider_arn     = var.foundation.lz_k3s_oidc_provider_arn
  lz_k3s_workload_boundary_arn = var.foundation.lz_k3s_workload_boundary_arn
  oidc_provider_arn            = aws_iam_openid_connect_provider.github_actions.arn
  state_bucket_arn             = var.foundation.state_bucket_arn
  state_bucket_name            = var.foundation.state_bucket_name
  state_lock_table_arn         = var.foundation.state_lock_table_arn
}
