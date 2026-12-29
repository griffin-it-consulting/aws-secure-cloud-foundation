terraform {
  required_version = ">= 1.10.0, < 2.0.0"
  required_providers {
    aws = { source = "hashicorp/aws", version = "6.28.0" }
  }
}
variable "region" { type = string }
variable "state_kms_key_arn" {
  description = "Existing same-account regional KMS key ARN for state and locks."
  type        = string
  default     = null
  validation {
    condition     = var.state_kms_key_arn == null ? true : startswith(var.state_kms_key_arn, "arn:aws:kms:${var.region}:${var.account_id}:key/")
    error_message = "Supply a KMS key ARN in the state account and Region."
  }
}
variable "account_id" {
  type = string
  validation {
    condition     = can(regex("^[0-9]{12}$", var.account_id))
    error_message = "Use a twelve-digit AWS account ID."
  }
}
variable "bucket_name" {
  type = string
  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{1,61}[a-z0-9]$", var.bucket_name))
    error_message = "Use a lowercase S3 bucket name with hyphens and 3–63 characters."
  }
}
variable "github" {
  type = map(object({
    repository        = string
    plan_policy_arn   = string
    deploy_policy_arn = string
    subject_prefix    = optional(string, "")
  }))
  default = {}
  validation {
    condition     = alltrue([for k, v in var.github : contains(["starter", "professional", "enterprise"], k) && can(regex("^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$", v.repository)) && v.plan_policy_arn != v.deploy_policy_arn])
    error_message = "Supply a valid profile, owner/repository and distinct role policy ARNs."
  }
}
variable "existing_oidc_provider_arn" {
  type    = string
  default = null
}
provider "aws" {
  region              = var.region
  allowed_account_ids = [var.account_id]
  default_tags {
    tags = { Project = "aws-secure-cloud-foundation", ManagedBy = "Terraform", Component = "bootstrap" }
  }
}

resource "aws_s3_bucket" "state" {
  bucket        = var.bucket_name
  force_destroy = false
  lifecycle { prevent_destroy = true }
}
resource "aws_s3_bucket_public_access_block" "state" {
  bucket                  = aws_s3_bucket.state.id
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}
resource "aws_s3_bucket_ownership_controls" "state" {
  bucket = aws_s3_bucket.state.id
  rule { object_ownership = "BucketOwnerEnforced" }
}
resource "aws_s3_bucket_server_side_encryption_configuration" "state" {
  bucket = aws_s3_bucket.state.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = var.state_kms_key_arn == null ? "AES256" : "aws:kms"
      kms_master_key_id = var.state_kms_key_arn
    }
    blocked_encryption_types = ["SSE-C"]
  }
}
resource "aws_s3_bucket_versioning" "state" {
  bucket = aws_s3_bucket.state.id
  versioning_configuration { status = "Enabled" }
}
resource "aws_s3_bucket_lifecycle_configuration" "state" {
  bucket     = aws_s3_bucket.state.id
  depends_on = [aws_s3_bucket_versioning.state]
  # The current state never expires. Only versions beyond the newest 20 are removed, after a year.
  rule {
    id     = "old-state-versions"
    status = "Enabled"
    filter {}
    noncurrent_version_expiration {
      noncurrent_days           = 365
      newer_noncurrent_versions = 20
    }
    abort_incomplete_multipart_upload { days_after_initiation = 7 }
  }
}
resource "aws_s3_bucket_notification" "state" {
  bucket      = aws_s3_bucket.state.id
  eventbridge = true
}
resource "aws_s3_bucket_policy" "state" {
  bucket = aws_s3_bucket.state.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = concat([{
      Effect    = "Deny", Principal = "*", Action = "s3:*"
      Resource  = [aws_s3_bucket.state.arn, "${aws_s3_bucket.state.arn}/*"]
      Condition = { Bool = { "aws:SecureTransport" = "false" } }
      }], [for header, expected in {
      "s3:x-amz-server-side-encryption"                = "aws:kms"
      "s3:x-amz-server-side-encryption-aws-kms-key-id" = var.state_kms_key_arn
      } : {
      Effect    = "Deny"
      Principal = "*"
      Action    = "s3:PutObject"
      Resource  = "${aws_s3_bucket.state.arn}/foundation/*"
      Condition = { StringNotEquals = { (header) = expected } }
    } if var.state_kms_key_arn != null])
  })
}
resource "aws_iam_openid_connect_provider" "github" {
  count          = length(var.github) > 0 && var.existing_oidc_provider_arn == null ? 1 : 0
  url            = "https://token.actions.githubusercontent.com"
  client_id_list = ["sts.amazonaws.com"]
}
module "identity" {
  for_each           = var.github
  source             = "../modules/identity"
  name               = "foundation-${each.key}"
  repository         = each.value.repository
  subject_prefix     = each.value.subject_prefix
  state_bucket_arn   = aws_s3_bucket.state.arn
  state_key          = "foundation/${each.key}/terraform.tfstate"
  state_kms_key_arn  = var.state_kms_key_arn
  state_region       = var.region
  oidc_provider_arn  = var.existing_oidc_provider_arn != null ? var.existing_oidc_provider_arn : one(aws_iam_openid_connect_provider.github[*].arn)
  plan_environment   = "plan-${each.key}"
  deploy_environment = "deploy-${each.key}"
  plan_policy_arn    = each.value.plan_policy_arn
  deploy_policy_arn  = each.value.deploy_policy_arn
}
output "state_bucket" {
  description = "Versioned S3 bucket for remote state."
  value       = aws_s3_bucket.state.id
}
output "github_roles" {
  description = "OIDC roles per profile."
  value       = { for k, v in module.identity : k => { plan = v.plan_role_arn, deploy = v.deploy_role_arn } }
}
