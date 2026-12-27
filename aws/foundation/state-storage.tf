resource "aws_s3_bucket" "tfstate_infra" {
  bucket = var.foundation.state_bucket_name

  tags = {
    ManagedBy = "OpenTofu"
  }
}

resource "aws_s3_bucket_versioning" "tfstate_infra" {
  bucket = aws_s3_bucket.tfstate_infra.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "tfstate_infra" {
  bucket = aws_s3_bucket.tfstate_infra.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "tfstate_infra" {
  bucket = aws_s3_bucket.tfstate_infra.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_ownership_controls" "tfstate_infra" {
  bucket = aws_s3_bucket.tfstate_infra.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

resource "aws_dynamodb_table" "tflock" {
  name         = var.foundation.state_lock_table_name
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    ManagedBy = "OpenTofu"
  }
}
