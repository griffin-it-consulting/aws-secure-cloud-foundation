mock_provider "aws" {
  mock_data "aws_ssm_parameter" {
    defaults = { insecure_value = "ami-00112233" }
  }
}
variables {
  account_id        = "000000000000"
  region            = "us-east-1"
  subnet_id         = "subnet-00112233"
  security_group_id = "sg-00112233"
}
run "isolated_and_temporary" {
  command = plan
  assert {
    condition     = !aws_instance.generator.associate_public_ip_address && toset(aws_instance.generator.vpc_security_group_ids) == toset(["sg-00112233"])
    error_message = "The generator must stay private, with only the default-deny group."
  }
  assert {
    condition     = aws_instance.generator.instance_initiated_shutdown_behavior == "terminate" && strcontains(aws_instance.generator.user_data, "shutdown -P +20")
    error_message = "The generator must remove itself."
  }
  assert {
    condition     = strcontains(aws_instance.generator.user_data, "seq 20001 20150") && strcontains(aws_instance.generator.user_data, "/dev/tcp/10.41.0.250/$port")
    error_message = "More distinct ports than the alarm threshold of 100 are required."
  }
}
run "public_target_is_rejected" {
  command = plan
  variables {
    target_ip = "8.8.8.8"
  }
  expect_failures = [var.target_ip]
}
