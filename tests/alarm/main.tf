# Temporary generator of rejected traffic. It is not part of the foundation and keeps its own local state.
terraform {
  required_version = ">= 1.10.0, < 2.0.0"
  required_providers {
    aws = { source = "hashicorp/aws", version = "6.28.0" }
  }
}
variable "account_id" {
  type = string
  validation {
    condition     = can(regex("^[0-9]{12}$", var.account_id))
    error_message = "Use a twelve-digit AWS account ID."
  }
}
variable "region" { type = string }
variable "subnet_id" {
  description = "Private application subnet from the foundation network output."
  type        = string
}
variable "security_group_id" {
  description = "Default-deny application security group from the foundation network output."
  type        = string
}
variable "target_ip" {
  description = "Private address inside the VPC. Nothing has to listen there."
  type        = string
  default     = "10.41.0.250"
  validation {
    condition     = can(cidrnetmask("${var.target_ip}/32")) && can(regex("^(10\\.|192\\.168\\.|172\\.(1[6-9]|2[0-9]|3[01])\\.)", var.target_ip))
    error_message = "Use a private IPv4 address."
  }
}
variable "ports" {
  description = "Distinct ports tried on every pass. Each one produces a separate flow record."
  type        = number
  default     = 150
  validation {
    condition     = var.ports >= 100 && var.ports <= 500
    error_message = "Use 100 to 500 ports."
  }
}
provider "aws" {
  region              = var.region
  allowed_account_ids = [var.account_id]
  default_tags {
    tags = { Project = "aws-secure-cloud-foundation", ManagedBy = "Terraform", Component = "alarm-test" }
  }
}
data "aws_ssm_parameter" "ami" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-arm64"
}
resource "aws_instance" "generator" {
  ami                                  = data.aws_ssm_parameter.ami.insecure_value
  instance_type                        = "t4g.nano"
  subnet_id                            = var.subnet_id
  vpc_security_group_ids               = [var.security_group_id]
  associate_public_ip_address          = false
  instance_initiated_shutdown_behavior = "terminate"
  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }
  root_block_device { encrypted = true }
  # Ten passes of about one minute. Then the instance terminates itself.
  user_data = <<-SCRIPT
    #!/bin/bash
    shutdown -P +20
    for pass in $(seq 10); do
      for port in $(seq 20001 ${20000 + var.ports}); do
        timeout 1 bash -c "exec 3<>/dev/tcp/${var.target_ip}/$port" 2>/dev/null &
      done
      wait
      sleep 55
    done
    shutdown -P now
  SCRIPT
  tags      = { Name = "foundation-alarm-test" }
}
output "instance_id" {
  description = "Confirm that it is terminated when the test ends."
  value       = aws_instance.generator.id
}
