locals {
  state = read_terragrunt_config(find_in_parent_folders("aws.hcl")).locals
}

inputs = {
  foundation = {
    state_bucket_name                           = local.state.state_bucket_name
    state_lock_table_name                       = local.state.state_lock_table_name
    k3s_oidc_issuer                             = "k8s-oidc-lz.levizitting.com"
    k3s_policy_path                             = "/lz-k3s/"
    k3s_workload_boundary_name                  = "LZK3sKubernetesWorkloadBoundary"
    vm_workloads_parameter_path                 = "/vm-workloads/lz/infra-vm-workloads"
    vm_workloads_policy_path                    = "/vm-workloads/lz/"
    vm_workloads_parameter_reader_boundary_name = "VMWorkloadsParameterReaderBoundary"
  }
}
