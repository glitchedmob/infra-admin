locals {
  state_bucket_name     = "levizitting-infra-tf-state"
  state_lock_table_name = "terraform-locks"
}

inputs = {
  aws_region = "us-east-2"
}
