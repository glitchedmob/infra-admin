variable "aws_region" {
  description = "AWS region for this unit."
  type        = string
}

variable "aws_profile" {
  type    = string
  default = null
}

provider "aws" {
  profile = var.aws_profile
  region  = var.aws_region
}
