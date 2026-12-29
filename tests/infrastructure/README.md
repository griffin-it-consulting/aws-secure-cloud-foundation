# Infrastructure tests

The executable [Terraform mock suite](../../terraform/environments/tests/profiles.tftest.hcl) resides inside its Terraform root to satisfy Terraform test discovery. It runs plan-only commands with a mock AWS provider. The [alarm test](../../docs/ALARM-TEST.md) has its own root and mock tests in `tests/alarm`. Run both through either validation script.
