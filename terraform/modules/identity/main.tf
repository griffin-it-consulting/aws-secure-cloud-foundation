variable "name" { type = string }
variable "repository" { type = string }
variable "subject_prefix" {
  description = "OIDC subject prefix reported by GitHub. Empty uses repo:owner/name."
  type        = string
  default     = ""
}
variable "oidc_provider_arn" { type = string }
variable "state_bucket_arn" { type = string }
variable "state_key" { type = string }
variable "state_kms_key_arn" { type = string }
variable "state_region" { type = string }
variable "plan_environment" { type = string }
variable "deploy_environment" { type = string }
variable "plan_policy_arn" { type = string }
variable "deploy_policy_arn" { type = string }
locals {
  # Newer repositories get immutable owner and repository IDs in the OIDC subject.
  subject_prefix = var.subject_prefix == "" ? "repo:${var.repository}" : var.subject_prefix
  roles          = { plan = var.plan_environment, deploy = var.deploy_environment }
}
resource "aws_iam_role" "ci" {
  for_each             = local.roles
  name                 = "${var.name}-${each.key}"
  max_session_duration = 3600
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Federated = var.oidc_provider_arn }
      Action    = "sts:AssumeRoleWithWebIdentity"
      Condition = { StringEquals = {
        "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
        "token.actions.githubusercontent.com:sub" = "${local.subject_prefix}:environment:${each.value}"
      } }
    }]
  })
  lifecycle {
    precondition {
      condition     = replace(local.subject_prefix, "/@[0-9]+/", "") == "repo:${var.repository}"
      error_message = "The subject prefix must belong to the repository."
    }
  }
}
resource "aws_iam_role_policy" "state" {
  for_each = local.roles
  name     = "state-access"
  role     = aws_iam_role.ci[each.key].id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = concat([{
      Effect    = "Allow"
      Action    = "s3:ListBucket"
      Resource  = var.state_bucket_arn
      Condition = { StringLike = { "s3:prefix" = [var.state_key, "${var.state_key}.tflock"] } }
      }, {
      Effect   = "Allow"
      Action   = each.key == "plan" ? ["s3:GetObject"] : ["s3:GetObject", "s3:PutObject"]
      Resource = "${var.state_bucket_arn}/${var.state_key}"
      }, {
      Effect   = "Allow"
      Action   = ["s3:GetObject", "s3:PutObject", "s3:DeleteObject"]
      Resource = "${var.state_bucket_arn}/${var.state_key}.tflock"
      }], [for object_key in [var.state_key, "${var.state_key}.tflock"] : {
      Effect   = "Allow"
      Action   = each.key == "plan" && object_key == var.state_key ? ["kms:Decrypt"] : ["kms:Decrypt", "kms:Encrypt", "kms:GenerateDataKey"]
      Resource = var.state_kms_key_arn
      Condition = { StringEquals = {
        "kms:ViaService"                   = "s3.${var.state_region}.amazonaws.com"
        "kms:EncryptionContext:aws:s3:arn" = "${var.state_bucket_arn}/${object_key}"
      } }
    } if var.state_kms_key_arn != null])
  })
}
resource "aws_iam_role_policy_attachment" "workload" {
  for_each   = { plan = var.plan_policy_arn, deploy = var.deploy_policy_arn }
  role       = aws_iam_role.ci[each.key].name
  policy_arn = each.value
}
output "plan_role_arn" { value = aws_iam_role.ci["plan"].arn }
output "deploy_role_arn" { value = aws_iam_role.ci["deploy"].arn }
