output "backend_bucket_name" {
  description = "S3 bucket name for OpenTofu state storage."
  value       = aws_s3_bucket.tfstate_infra.bucket
}

output "backend_table_name" {
  description = "DynamoDB table name for state locking."
  value       = aws_dynamodb_table.tflock.name
}

output "lz_k3s_oidc_provider_arn" {
  description = "IAM OIDC provider ARN for the LZ K3s cluster."
  value       = aws_iam_openid_connect_provider.lz_k3s.arn
}

output "lz_k3s_workload_boundary_arn" {
  description = "Permissions boundary ARN for LZ K3s Kubernetes workload roles."
  value       = aws_iam_policy.lz_k3s_kubernetes_workload_boundary.arn
}

output "sgfdevs_k3s_oidc_provider_arn" {
  description = "IAM OIDC provider ARN for the SGF Devs K3s cluster in LZ."
  value       = aws_iam_openid_connect_provider.sgfdevs_k3s.arn
}

output "sgfdevs_tailnet_parameter_reader_role_arn" {
  description = "IAM role ARN for SGF Devs ingress auth-key reads in LZ."
  value       = aws_iam_role.sgfdevs_tailnet_parameter_reader.arn
  sensitive   = true
}

output "github_actions_inputs" {
  description = "State and workload identifiers used by the GitHub Actions roles."
  value = {
    vm_workloads_parameter_reader_boundary_arn = aws_iam_policy.vm_workloads_parameter_reader_boundary.arn
    lz_k3s_oidc_provider_arn                   = aws_iam_openid_connect_provider.lz_k3s.arn
    lz_k3s_workload_boundary_arn               = aws_iam_policy.lz_k3s_kubernetes_workload_boundary.arn
    state_bucket_arn                           = aws_s3_bucket.tfstate_infra.arn
    state_bucket_name                          = aws_s3_bucket.tfstate_infra.bucket
    state_lock_table_arn                       = aws_dynamodb_table.tflock.arn
  }
}
