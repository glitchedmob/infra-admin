variable "aws_region" {
  description = "AWS region for this unit."
  type        = string
}

provider "aws" {
  region = var.aws_region
}
