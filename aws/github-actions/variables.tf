variable "foundation" {
  description = "State and workload identifiers from aws/foundation."
  type = object({
    vm_workloads_parameter_reader_boundary_arn = string
    lz_k3s_oidc_provider_arn                   = string
    lz_k3s_workload_boundary_arn               = string
    state_bucket_arn                           = string
    state_bucket_name                          = string
    state_lock_table_arn                       = string
  })
}
