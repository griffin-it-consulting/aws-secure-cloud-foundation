variable "name" { type = string }
variable "bucket_name" { type = string }
variable "account" { type = string }
variable "partition" { type = string }
variable "region" { type = string }
variable "vpc_id" { type = string }
variable "trail_arn" { type = string }
variable "flow_log_arn" { type = string }
variable "kms_arn" { type = string }
variable "enable_trail" { type = bool }
variable "enable_config" { type = bool }
variable "enable_flow" { type = bool }
variable "retention" { type = number }
variable "archive_days" { type = number }
variable "service_role_boundary_arn" { type = string }
locals {
  archive    = var.enable_trail || var.enable_config
  bucket_arn = "arn:${var.partition}:s3:::${var.bucket_name}"
  config_condition = {
    StringEquals = { "AWS:SourceAccount" = var.account }
    ArnLike      = { "AWS:SourceArn" = "arn:${var.partition}:config:${var.region}:${var.account}:*" }
  }
}
resource "aws_s3_bucket" "audit" {
  count         = local.archive ? 1 : 0
  bucket        = var.bucket_name
  force_destroy = false
}
resource "aws_s3_bucket_ownership_controls" "audit" {
  count  = local.archive ? 1 : 0
  bucket = aws_s3_bucket.audit[0].id
  rule { object_ownership = "BucketOwnerEnforced" }
}
resource "aws_s3_bucket_public_access_block" "audit" {
  count                   = local.archive ? 1 : 0
  bucket                  = aws_s3_bucket.audit[0].id
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}
resource "aws_s3_bucket_versioning" "audit" {
  count  = local.archive ? 1 : 0
  bucket = aws_s3_bucket.audit[0].id
  versioning_configuration { status = "Enabled" }
}
resource "aws_s3_bucket_server_side_encryption_configuration" "audit" {
  count  = local.archive ? 1 : 0
  bucket = aws_s3_bucket.audit[0].id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = var.kms_arn == null ? "AES256" : "aws:kms"
      kms_master_key_id = var.kms_arn
    }
    blocked_encryption_types = ["SSE-C"]
  }
}
resource "aws_s3_bucket_lifecycle_configuration" "audit" {
  count      = local.archive ? 1 : 0
  bucket     = aws_s3_bucket.audit[0].id
  depends_on = [aws_s3_bucket_versioning.audit]
  rule {
    id     = "retention"
    status = "Enabled"
    filter {}
    expiration { days = var.archive_days }
    noncurrent_version_expiration { noncurrent_days = var.archive_days }
    abort_incomplete_multipart_upload { days_after_initiation = 7 }
  }
}
resource "aws_s3_bucket_notification" "audit" {
  count       = local.archive ? 1 : 0
  bucket      = aws_s3_bucket.audit[0].id
  eventbridge = true
}
resource "aws_s3_bucket_policy" "audit" {
  count      = local.archive ? 1 : 0
  bucket     = aws_s3_bucket.audit[0].id
  depends_on = [aws_s3_bucket_public_access_block.audit, aws_s3_bucket_ownership_controls.audit]
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = concat([{
      Sid       = "DenyInsecureTransport"
      Effect    = "Deny"
      Principal = "*"
      Action    = "s3:*"
      Resource  = [local.bucket_arn, "${local.bucket_arn}/*"]
      Condition = { Bool = { "aws:SecureTransport" = "false", "aws:PrincipalIsAWSService" = "false" } }
      }], [for statement in [{
        Sid       = "TrailAcl"
        Effect    = "Allow"
        Principal = { Service = "cloudtrail.amazonaws.com" }
        Action    = "s3:GetBucketAcl"
        Resource  = local.bucket_arn
        Condition = { StringEquals = { "aws:SourceArn" = var.trail_arn } }
        }, {
        Sid       = "TrailWrite"
        Effect    = "Allow"
        Principal = { Service = "cloudtrail.amazonaws.com" }
        Action    = "s3:PutObject"
        Resource  = "${local.bucket_arn}/trail/AWSLogs/${var.account}/*"
        Condition = { StringEquals = { "aws:SourceArn" = var.trail_arn, "s3:x-amz-acl" = "bucket-owner-full-control" } }
        }] : statement if var.enable_trail], [for statement in [{
        Sid       = "ConfigBucketChecks"
        Effect    = "Allow"
        Principal = { Service = "config.amazonaws.com" }
        Action    = ["s3:GetBucketAcl", "s3:ListBucket"]
        Resource  = local.bucket_arn
        Condition = local.config_condition
        }, {
        Sid       = "ConfigWrite"
        Effect    = "Allow"
        Principal = { Service = "config.amazonaws.com" }
        Action    = "s3:PutObject"
        Resource  = "${local.bucket_arn}/config/AWSLogs/${var.account}/Config/*"
        Condition = merge(local.config_condition, { StringEquals = merge(local.config_condition.StringEquals, { "s3:x-amz-acl" = "bucket-owner-full-control" }) })
    }] : statement if var.enable_config])
  })
}
resource "aws_cloudtrail" "this" {
  count                         = var.enable_trail ? 1 : 0
  name                          = "${var.name}-trail"
  s3_bucket_name                = aws_s3_bucket.audit[0].id
  s3_key_prefix                 = "trail"
  enable_logging                = true
  enable_log_file_validation    = true
  is_multi_region_trail         = true
  include_global_service_events = true
  kms_key_id                    = var.kms_arn
  depends_on                    = [aws_s3_bucket_policy.audit, aws_s3_bucket_server_side_encryption_configuration.audit]
}
resource "aws_cloudwatch_log_group" "flow" {
  count             = var.enable_flow ? 1 : 0
  name              = "/foundation/${var.name}/flow"
  retention_in_days = var.retention
  kms_key_id        = var.kms_arn
}
resource "aws_iam_role" "flow" {
  count                = var.enable_flow ? 1 : 0
  name                 = "${var.name}-flow"
  permissions_boundary = var.service_role_boundary_arn
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow", Action = "sts:AssumeRole"
      Principal = { Service = "vpc-flow-logs.amazonaws.com" }
      Condition = {
        StringEquals = { "aws:SourceAccount" = var.account }
        ArnLike      = { "aws:SourceArn" = "arn:${var.partition}:ec2:${var.region}:${var.account}:vpc-flow-log/*" }
      }
    }]
  })
}
resource "aws_iam_role_policy" "flow" {
  count = var.enable_flow ? 1 : 0
  name  = "publish-flow-records"
  role  = aws_iam_role.flow[0].id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["logs:CreateLogStream", "logs:PutLogEvents", "logs:DescribeLogStreams"]
      Resource = [var.flow_log_arn, "${var.flow_log_arn}:*"]
      }, {
      Effect   = "Allow"
      Action   = "logs:DescribeLogGroups"
      Resource = "*"
    }]
  })
}
resource "aws_flow_log" "this" {
  count                    = var.enable_flow ? 1 : 0
  vpc_id                   = var.vpc_id
  traffic_type             = "ALL"
  iam_role_arn             = aws_iam_role.flow[0].arn
  log_destination          = aws_cloudwatch_log_group.flow[0].arn
  max_aggregation_interval = 60
  depends_on               = [aws_iam_role_policy.flow]
}
output "archive_bucket" {
  value      = one(aws_s3_bucket.audit[*].id)
  depends_on = [aws_s3_bucket_policy.audit, aws_s3_bucket_server_side_encryption_configuration.audit]
}
output "flow_group" { value = one(aws_cloudwatch_log_group.flow[*].name) }
