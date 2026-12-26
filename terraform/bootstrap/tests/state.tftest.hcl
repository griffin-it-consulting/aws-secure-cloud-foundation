mock_provider "aws" {}
variables {
  region            = "us-east-1"
  account_id        = "000000000000"
  bucket_name       = "mock-foundation-state"
  state_kms_key_arn = "arn:aws:kms:us-east-1:000000000000:key/00000000-0000-0000-0000-000000000000"
  github = {
    starter = {
      repository        = "example/foundation"
      plan_policy_arn   = "arn:aws:iam::000000000000:policy/Plan"
      deploy_policy_arn = "arn:aws:iam::000000000000:policy/Deploy"
    }
  }
}
run "state_baseline" {
  command = plan
  assert {
    condition     = aws_s3_bucket_public_access_block.state.block_public_acls && aws_s3_bucket_public_access_block.state.ignore_public_acls && aws_s3_bucket_public_access_block.state.block_public_policy && aws_s3_bucket_public_access_block.state.restrict_public_buckets
    error_message = "All S3 public-access flags must be enabled."
  }
  assert {
    condition     = join(",", one(aws_s3_bucket_server_side_encryption_configuration.state.rule).blocked_encryption_types) == "SSE-C"
    error_message = "The state bucket must declare the blocked encryption type, or every plan shows a change."
  }
  assert {
    condition     = one(one(aws_s3_bucket_server_side_encryption_configuration.state.rule).apply_server_side_encryption_by_default).sse_algorithm == "aws:kms" && join(",", keys(output.github_roles)) == "starter"
    error_message = "Bootstrap must support an explicit state KMS key and scoped role pair."
  }
}
