variable "ses_sender" {
  type = object({
    domain      = string
    path        = string
    policy_name = string
  })
}
