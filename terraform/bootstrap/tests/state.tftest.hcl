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
run "state_history_and_events" {
  command = plan
  assert {
    condition     = length(one(aws_s3_bucket_lifecycle_configuration.state.rule).expiration) == 0 && one(one(aws_s3_bucket_lifecycle_configuration.state.rule).noncurrent_version_expiration).newer_noncurrent_versions == 20
    error_message = "The current state must never expire and recent versions must remain."
  }
  assert {
    condition     = aws_s3_bucket_notification.state.eventbridge
    error_message = "State changes must reach EventBridge."
  }
}
run "github_subject" {
  command = plan
  module { source = "../modules/identity" }
  variables {
    name               = "foundation-starter"
    repository         = "example/foundation"
    subject_prefix     = "repo:example@1234/foundation@5678"
    oidc_provider_arn  = "arn:aws:iam::000000000000:oidc-provider/token.actions.githubusercontent.com"
    state_bucket_arn   = "arn:aws:s3:::mock-foundation-state"
    state_key          = "foundation/starter/terraform.tfstate"
    state_region       = "us-east-1"
    plan_environment   = "plan-starter"
    deploy_environment = "deploy-starter"
    plan_policy_arn    = "arn:aws:iam::000000000000:policy/Plan"
    deploy_policy_arn  = "arn:aws:iam::000000000000:policy/Deploy"
  }
  assert {
    condition     = strcontains(aws_iam_role.ci["deploy"].assume_role_policy, "\"repo:example@1234/foundation@5678:environment:deploy-starter\"")
    error_message = "Roles must trust the immutable subject that GitHub issues."
  }
}
run "subject_from_another_repository_is_rejected" {
  command = plan
  module { source = "../modules/identity" }
  variables {
    name               = "foundation-starter"
    repository         = "example/foundation"
    subject_prefix     = "repo:intruder@1234/foundation@5678"
    oidc_provider_arn  = "arn:aws:iam::000000000000:oidc-provider/token.actions.githubusercontent.com"
    state_bucket_arn   = "arn:aws:s3:::mock-foundation-state"
    state_key          = "foundation/starter/terraform.tfstate"
    state_region       = "us-east-1"
    plan_environment   = "plan-starter"
    deploy_environment = "deploy-starter"
    plan_policy_arn    = "arn:aws:iam::000000000000:policy/Plan"
    deploy_policy_arn  = "arn:aws:iam::000000000000:policy/Deploy"
  }
  expect_failures = [aws_iam_role.ci]
}
