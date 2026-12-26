<div align="center">

<a href="https://github.com/griffin-it-consulting"><img src="assets/banner.png" alt="AWS Secure Cloud Foundation" width="100%"></a>

# AWS Secure Cloud Foundation

**Agree on the network, permissions, logs and cost of your AWS account before you add the first application.**

[![Check status](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml)

[Try it](#try-it) &nbsp;·&nbsp; [Architecture](#architecture) &nbsp;·&nbsp; [Scope](#scope) &nbsp;·&nbsp; [Contact](#contact) &nbsp;·&nbsp; [Español](README.es.md)

</div>

## The problem

You are about to run applications in an AWS account. Before the first one, someone has to decide:

- What will be reachable from the Internet, and what stays isolated?
- Who can review, apply or delete infrastructure?
- Which records will exist if there is an incident?
- What will each security control cost per month?

Changing these decisions once applications are running is usually harder than agreeing on them first.

## What this demonstration delivers

It is a network, permissions and logging foundation for one AWS account and one Region, written in Terraform so it can be reviewed before it is created.

| Question | What you can look at |
| --- | --- |
| What is exposed? | A [network diagram](architecture/diagrams/network.svg) with public, private and isolated data tiers |
| Who can change it? | [Separate permissions](docs/IAM-POLICIES.md) for planning and for deploying |
| Can something be deleted by mistake? | A guard that rejects deletions and replacements in a normal deployment |
| What will it cost? | A [monthly estimate](COST-ESTIMATION.md) per profile, with its assumptions |
| What is still open? | [14 security findings](docs/SCAN-FINDINGS.md), explained one by one |

## Try it

Try the guard that protects against accidental deletions. It runs on your computer with Git and Python 3.10 or later. No AWS account is needed and nothing is created in AWS.

**Windows (PowerShell)**

```powershell
git clone -c core.longpaths=true https://github.com/griffin-it-consulting/aws-secure-cloud-foundation.git
cd aws-secure-cloud-foundation
python -B -m unittest discover -s tests/unit -p test_plan_guard.py -v
```

**Linux (Bash)**

```bash
git clone https://github.com/griffin-it-consulting/aws-secure-cloud-foundation.git
cd aws-secure-cloud-foundation
python3 -B -m unittest discover -s tests/unit -p test_plan_guard.py -v
```

You will see eight tests with fictitious plans. A normal creation passes. A plan that replaces a resource is stopped. A deletion request cannot create or modify anything.

**Do not run the deployment scripts to try it.** The repository contains scripts that can change real infrastructure. Read the [deployment guide](docs/DEPLOYMENT.md) first.

## Architecture

![Regional AWS foundation: network, permissions, logs and state](architecture/diagrams/high-level.svg)

The network uses two Availability Zones and three tiers. The data tier's routes include no default route to the Internet. Terraform's history is stored separately, so it survives if the environment is retired.

[Architecture and five diagrams](architecture/ARCHITECTURE.md) · [Design decisions](architecture/decisions/README.md) · [Threat model](docs/THREAT-MODEL.md)

<details>
<summary><b>Technical details</b></summary>

- **Network.** IPv4 VPC, six route tables, default-deny security groups and optional NAT, shared or per zone.
- **State.** Versioned S3, TLS only, with native locking.
- **Permissions.** Separate GitHub (OIDC) roles, limited to the profile and the repository.
- **Logs and detection.** CloudTrail, Flow Logs, KMS, Config, GuardDuty and Security Hub CSPM, depending on the profile.
- **Delivery.** Approval of a saved, encrypted plan.
- **Versions.** Terraform 1.17.1 and AWS provider 6.28.0.

| Profile | What the sample includes | Modeled monthly cost |
| --- | --- | ---: |
| Starter | Network. Budget and audit are optional | USD 0.03 |
| Professional | CloudTrail, KMS, Flow Logs, an alarm and an S3 endpoint | USD 6.64 |
| Enterprise | Professional plus GuardDuty, Config and Security Hub CSPM | USD 13.44 |

These are subtotals for us-east-1 at low usage, without NAT, using prices reviewed on 3 December 2026. They are not a quote. One NAT adds about USD 36.50 per month per zone, before traffic. [Assumptions and exclusions](COST-ESTIMATION.md)

[Configuration](docs/CONFIGURATION.md) · [Operations](docs/OPERATIONS.md) · [Connecting applications](examples/README.md)

</details>

## Tested in AWS

On 26 December 2026 this code was deployed in the author's own AWS account, tested and deleted the same day. The test covered the Professional profile, with NAT turned off. It used fictitious data and is not a client project.

| What was tested | Result |
| --- | --- |
| Network | A VPC with six subnets in two Availability Zones |
| Audit | CloudTrail was active and delivered log files to the audit bucket |
| Protection | Bucket encrypted with its own key, public access blocked and key rotation on |
| Alarm | Created and active for rejected traffic |
| Removal | 42 resources created and 42 deleted |

**What the test corrected.** The test showed that Terraform always reported a pending change in the bucket encryption. This version declares the missing setting. That correction passes the simulated tests, but has not been applied in AWS.

![Deployment and control checks](assets/aws-test/01-despliegue-y-controles.png)

<div align="center"><sub>Deployment and control checks</sub></div>

<details>
<summary><b>All the console screenshots (11)</b></summary>

The console is in Spanish. Grey boxes hide the account number and user.

![VPC](assets/aws-test/02-red-vpc.png)

<div align="center"><sub>VPC</sub></div>

![Six subnets in two zones](assets/aws-test/03-subredes.png)

<div align="center"><sub>Six subnets in two zones</sub></div>

![CloudTrail trail](assets/aws-test/04-auditoria-cloudtrail.png)

<div align="center"><sub>CloudTrail trail</sub></div>

![Delivered log files](assets/aws-test/05-registros-entregados.png)

<div align="center"><sub>Delivered log files</sub></div>

![Audit bucket](assets/aws-test/06-bucket-auditoria.png)

<div align="center"><sub>Audit bucket</sub></div>

![Public access blocked](assets/aws-test/07-acceso-publico-bloqueado.png)

<div align="center"><sub>Public access blocked</sub></div>

![Encryption key](assets/aws-test/08-clave-cifrado.png)

<div align="center"><sub>Encryption key</sub></div>

![CloudWatch alarm](assets/aws-test/09-alarma.png)

<div align="center"><sub>CloudWatch alarm</sub></div>

![Everything deleted. The two remaining log groups existed before the test](assets/aws-test/10-eliminado.png)

<div align="center"><sub>Everything deleted. The two remaining log groups existed before the test</sub></div>

![No buckets left](assets/aws-test/11-sin-buckets.png)

<div align="center"><sub>No buckets left</sub></div>

</details>

It worked during a short test. That does not make it ready for production. [Conditions and full record](VALIDATION.md#aws-test--2026-12-26)

## Scope

**This is a demonstration with fictitious data.** The accounts, plans and configurations are examples. They do not come from a client, and this repository reports no client results.

**What was checked.** On 25 December 2026, GitHub Actions passed [eight plan guard tests and five Terraform tests](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/runs/51781387539) with a simulated AWS provider. In the [security scan](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/runs/51781387571), Trivy found no high or critical problems and Gitleaks found no secrets. The same checks run on every change.

**What is still open.** Checkov, a security scanner for Terraform, records 103 passed and [14 failed](docs/SCAN-FINDINGS.md) checks. GitHub Actions shows that result but does not block changes because of it. Before using this foundation, each finding must be fixed or accepted.

**What has not been tested in AWS**

- The state bootstrap, the Starter and Enterprise profiles, or NAT.
- Traffic logs with content: there were no machines generating traffic.
- GitHub access to AWS (OIDC). The plan and deployment workflows have no recorded runs.
- Recovering the state and the logs.

**Other limits**

- It covers one account and one Region per state. It does not organize several accounts.
- GuardDuty's regional coverage, each application's security groups and whether Starter needs traffic logs must be reviewed.
- The deployment scripts have not been run on Windows or Linux.
- It does not guarantee compliance with any standard.

**Costs and safety.** The tests on your computer create no AWS charges. Deploying this foundation would create charges for the account owner, and a budget alert warns but does not stop spending. Keep credentials, account identifiers, plans and state files private. [Security](SECURITY.md)

[Full validation record](VALIDATION.md)

## Contact

**Next step: a review of your AWS account foundation.** It can start with one account and one Region. The result can be a proposed configuration, a map of owners and a list of what is left to resolve. [Write to ask for a review](mailto:emanuelgm1998@gmail.com) and say which application you will add, what audit records you need and your monthly budget.

Scope, price and support are agreed separately. This repository does not include a managed service or a service-level agreement (SLA). The project is independent and is not affiliated with or endorsed by AWS.

[Proposed pilot](COMMERCIAL-BRIEF.md) · [Compare the AWS demonstrations](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/SOLUTIONS.md) · [Version 1.0.0 (pre-release)](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/releases/tag/v1.0.0-candidate)

**License.** [Evaluation only](LICENSE). You may read the code and try it in order to evaluate it. Commercial use, production use and redistribution require a written agreement with the author. This is not an open source license.

## Author

**Emanuel González Michea** &nbsp;·&nbsp; [GitHub](https://github.com/griffin-it-consulting) &nbsp;·&nbsp; [LinkedIn](https://www.linkedin.com/in/emanuel-gonzalez-michea/)

<a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543"><img src="assets/aws-developer.png" height="40" alt="AWS Certified Developer – Associate" title="AWS Certified Developer – Associate"></a> &nbsp; <a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce"><img src="assets/security-plus.png" height="40" alt="CompTIA Security+ ce" title="CompTIA Security+ ce"></a>

<div align="center">

More demonstrations: [DevSecOps Platform](https://github.com/griffin-it-consulting/aws-devsecops-platform) &nbsp;·&nbsp; [Container Platform](https://github.com/griffin-it-consulting/aws-container-platform) &nbsp;·&nbsp; [View all](https://github.com/griffin-it-consulting)

</div>
