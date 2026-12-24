<div align="center">

<a href="https://github.com/griffin-it-consulting"><img src="assets/banner.png" alt="AWS Secure Cloud Foundation" width="100%"></a>

# AWS Secure Cloud Foundation

**Decide how traffic, access and audit records should be managed before onboarding a workload.**

[![Check status](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml)

AWS Architecture Series 01/07 &nbsp;·&nbsp; [Español](README.es.md)

[Architecture](#architecture) &nbsp;·&nbsp; [Local review](#quick-start) &nbsp;·&nbsp; [Evidence](#security-and-assurance) &nbsp;·&nbsp; [Pilot scope](COMMERCIAL-BRIEF.md)

</div>

This Terraform reference covers one AWS account and Region per state. A platform team can compare network isolation, logging coverage and recurring costs before selecting a profile.

> **Engineering candidate.** Live AWS deployment and console evidence are pending. The [current license](LICENSE) grants no commercial use or redistribution.

| Decision | Inspect | Acceptance question |
|---|---|---|
| Network exposure | [Routing and subnets](architecture/diagrams/network.svg) | Which tiers need outbound access? |
| Release authority | [Identity policies](docs/IAM-POLICIES.md) | Who can review, deploy and retire resources? |
| Audit and recovery | [Operations](docs/OPERATIONS.md) | Who can restore state and verify log delivery? |
| Spend | [Cost assumptions](COST-ESTIMATION.md) | Which controls require a recurring budget? |

## Architecture

Every profile has its own S3 state key. The bootstrap root owns the state bucket and optional OIDC roles. The environment root owns the VPC and regional controls. This separation lets operators retire a workload environment while preserving the state store and its recovery history.

![Regional foundation architecture](architecture/diagrams/high-level.svg)

Trace application egress, audit delivery and the approved-plan handoff through the five diagrams in the [architecture guide](architecture/ARCHITECTURE.md).

## Quick start

Review the [plan guard](scripts/check_plan.py) and run its synthetic cases from the repository root with Python 3.10+. The test needs no cloud credentials.

~~~powershell
python -B -m unittest discover -s tests/unit -p test_plan_guard.py -v
~~~

A replacement must stop a routine deployment. A destroy review must reject plans containing creations or updates. For any live use, review [configuration](docs/CONFIGURATION.md) and agree on [deployment controls](docs/DEPLOYMENT.md) first. The repository contains operational scripts capable of changing infrastructure.

## Capabilities

- Two-AZ IPv4 VPC with public, private application and isolated data tiers. Includes six route tables, default-deny attachment groups and optional single-AZ or per-AZ NAT.
- Optional S3 gateway endpoint, validated CloudTrail management logs, CloudWatch Flow Logs, customer-managed KMS encryption, Config, GuardDuty and Security Hub CSPM.
- Versioned TLS-only S3 remote state with native locking, and separate GitHub OIDC roles scoped to the profile and repository.
- Offline Terraform mock tests, static scanners, manual GitHub dispatch and reviewed saved-plan deployment.

The automation references Terraform 1.17.1 and AWS provider 6.28.0. Windows x64 is the initial validation target. Linux compatibility is unverified.

## Profiles

| Profile | Sample selections | Intended use |
| --- | --- | --- |
| Starter | Network baseline. Budget and audit opt-in. | Early platform or low-volume account. |
| Professional | CloudTrail, KMS, Flow Logs, CloudWatch alarm and S3 gateway endpoint. | SaaS and production platform accounts requiring audit and monitoring. |
| Enterprise | Professional features, plus GuardDuty, Config and Security Hub CSPM. | Accounts requiring continuous posture and threat visibility. |

Each profile has separate inputs and state. All sample profiles leave NAT off. Optional workload entry points cover ALB, EC2, ECS Fargate, RDS, CloudFront and WAF. [Workload integration guide](examples/README.md)

## Security and assurance

**On every change:** GitHub Actions runs 8 plan guard tests, Terraform mock tests, TFLint, Trivy and Gitleaks. [See the results](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml)

| Evidence scope | Recorded result |
|---|---|
| [Public source baseline](VALIDATION.md) | 5 historical Terraform mock cases. A separate Windows run passed all 8 current plan guard tests. Checkov recorded 103 passes and [14 findings](docs/SCAN-FINDINGS.md). |
| Separate internal RC.5, Windows x64 | 20 Python tests, 14 simulated Terraform cases and 21 cryptographic checks. Checkov recorded 115 passes, 4 failures and zero skips. |
| Outstanding validation | Regional GuardDuty coverage, workload security group attachments and Starter flow logging require review before the relevant integration. No live AWS acceptance or production sign-off. |

The internal candidate has separate tooling and temporary exceptions. Its results do not certify this public tree. [Threat model](docs/THREAT-MODEL.md) · [Operations](docs/OPERATIONS.md) · [Architecture decisions](architecture/decisions/README.md)

## Delivery and commercial enquiries

[Review the proposed pilot](COMMERCIAL-BRIEF.md) for one account and Region. Include your intended workload, audit objectives and budget range. Keep credentials, account IDs, plans and state files private.

[Discuss an architecture review](mailto:emanuelgm1998@gmail.com) · [License status](LICENSE)

## Author and credentials

**Emanuel González Michea** &nbsp;·&nbsp; [GitHub](https://github.com/griffin-it-consulting) &nbsp;·&nbsp; [LinkedIn](https://www.linkedin.com/in/emanuel-gonzalez-michea/)

<a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543"><img src="assets/aws-developer.png" height="40" alt="AWS Certified Developer – Associate" title="AWS Certified Developer – Associate"></a> &nbsp; <a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce"><img src="assets/security-plus.png" height="40" alt="CompTIA Security+ ce" title="CompTIA Security+ ce"></a>

<div align="center">

[Full series](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/README.en.md#aws-architecture-series) &nbsp;·&nbsp; [02 DevSecOps Platform](https://github.com/griffin-it-consulting/aws-devsecops-platform) →

</div>
