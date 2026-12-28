<div align="center">

<a href="https://github.com/griffin-it-consulting"><img src="assets/banner.png" alt="AWS 01/07 · AWS Secure Cloud Foundation" width="100%"></a>

# AWS Secure Cloud Foundation

**How do you verify that audit logs reach a protected S3 bucket?**

[![Check status](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml)

[Español](README.es.md) · [Test evidence (11)](#tested-in-aws) · [Architecture](#architecture) · [Try it](#try-it) · [Scope](#scope) · [Contact](#contact)

</div>

## Tested in AWS

CloudTrail delivered logs to S3. The audit bucket had **all four public access blocks** enabled and used KMS encryption.

26 Dec 2026 · AWS CloudShell · `us-east-1` · Base revision [`956248a`](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/commit/956248aadd006e6f8d151929c8a79a0f6517d538)

<p><a href="assets/aws-test/01-despliegue-y-controles.png">
  <picture>
    <source media="(max-width: 700px)" srcset="assets/evidence-mobile-en.svg">
    <img src="assets/evidence-en.svg" width="100%" alt="Test summary · AMAZON S3 · 4 / 4 blocks enabled. Bucket encryption AWS KMS. Key rotation Enabled. Flow logs Active.">
  </picture>
</a></p>

[Original screenshot · 1280 × 511](https://raw.githubusercontent.com/griffin-it-consulting/aws-secure-cloud-foundation/main/assets/aws-test/01-despliegue-y-controles.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-secure-cloud-foundation) · [Validation record](VALIDATION.md#aws-test--2026-12-26)

<details>
<summary><b>View all 11 original screenshots</b></summary>

**01 · Audit bucket controls**

[![CloudShell lists four true public access block settings, key rotation enabled and zero NAT gateways.](assets/aws-test/01-despliegue-y-controles.png)](https://raw.githubusercontent.com/griffin-it-consulting/aws-secure-cloud-foundation/main/assets/aws-test/01-despliegue-y-controles.png)

[PNG · 1280 × 511](assets/aws-test/01-despliegue-y-controles.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-secure-cloud-foundation)

**02 · CloudTrail log files in S3**

[![CloudTrail log files in S3](assets/aws-test/05-registros-entregados.png)](https://raw.githubusercontent.com/griffin-it-consulting/aws-secure-cloud-foundation/main/assets/aws-test/05-registros-entregados.png)

[PNG · 1568 × 626](assets/aws-test/05-registros-entregados.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-secure-cloud-foundation/2)

**03 · Terraform resource cleanup**

[![Terraform resource cleanup](assets/aws-test/10-eliminado.png)](https://raw.githubusercontent.com/griffin-it-consulting/aws-secure-cloud-foundation/main/assets/aws-test/10-eliminado.png)

[PNG · 1568 × 626](assets/aws-test/10-eliminado.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-secure-cloud-foundation/3)

**More screenshots**

- [VPC](assets/aws-test/02-red-vpc.png) · 1305 × 755
- [Six subnets in two zones](assets/aws-test/03-subredes.png) · 1568 × 626
- [CloudTrail trail](assets/aws-test/04-auditoria-cloudtrail.png) · 1305 × 755
- [Audit bucket](assets/aws-test/06-bucket-auditoria.png) · 1305 × 755
- [Public access blocked](assets/aws-test/07-acceso-publico-bloqueado.png) · 1305 × 755
- [Encryption key](assets/aws-test/08-clave-cifrado.png) · 1305 × 755
- [CloudWatch alarm](assets/aws-test/09-alarma.png) · 1305 × 755
- [No buckets left](assets/aws-test/11-sin-buckets.png) · 1305 × 755

</details>

- **Network** · Six subnets across two Availability Zones. [Record](VALIDATION.md#aws-test--2026-12-26)
- **Cleanup** · 42 resources created and 42 removed with Terraform. [Screenshot](assets/aws-test/10-eliminado.png)
- **Security** · Checkov, Trivy and Gitleaks. The reference report documents 14 failed Checkov checks. [Scan](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/runs/52077180464) · [Findings](docs/SCAN-FINDINGS.md)

> **Test boundary.** The alarm remained in `INSUFFICIENT_DATA`. Its trigger is unverified. [Scope](#scope)

<details>
<summary><b>Results and test conditions</b></summary>

**All four public access blocks were enabled on the audit bucket.** CloudShell also confirmed AWS KMS encryption and key rotation. The Professional profile ran without NAT. The alarm still showed `INSUFFICIENT_DATA`, so this check did not establish that it could trigger.

| What was tested | Result |
| --- | --- |
| Network | A VPC with six subnets in two Availability Zones |
| Audit | CloudTrail was active and delivered log files to the audit bucket |
| Protection | Bucket encrypted with its own key, public access blocked and key rotation on |
| Alarm | Configured for rejected traffic. Initial screenshot shows `INSUFFICIENT_DATA` |
| Removal | 42 resources created and 42 deleted |

The test used demo data in the author’s AWS account. The environment was taken down the same day. The validation record lists test-specific settings and cleanup details.

The post-deployment plan showed a pending S3 encryption change. The fix passed mock tests and still needs verification in AWS.

</details>

### GitHub Actions verification

[Automated checks](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/runs/52077180489) · [Security](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/runs/52077180464) · [19edde5](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/commit/19edde5303553c16a87dc88ff28548278013e4a6)

<details>
<summary><b>Reference run and methodology</b></summary>

**GitHub Actions** · [Terraform validation and plan guard tests](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/runs/51960453831) · [35b7171](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/commit/35b71711e0166163e64e057175743d5c18b9a395)

These checks deploy no resources. The CloudShell screenshot records a separate test.

</details>

## Architecture

![Audit trail. AWS account → CloudTrail → Amazon S3. Telemetry configured · no test traffic. VPC Flow Logs → CloudWatch Logs → CloudWatch.](assets/architecture-en.svg)

**Were the logs delivered?** CloudTrail delivered log objects to S3. The traffic alarm uses a separate path and initially reported `INSUFFICIENT_DATA`.

**Next validation.** Generate authorized test traffic and verify the log entry, metric and alarm transition in the same window.

[Architecture view](assets/architecture-en.svg) · [Source](terraform/modules/logging/main.tf) · [Monitoring](terraform/modules/monitoring/main.tf) · [Related screenshot](assets/aws-test/05-registros-entregados.png)

The network uses two Availability Zones and three tiers. The data tier's routes include no default route to the Internet. Terraform's history is stored separately, so it survives if the environment is retired.

[Architecture and five diagrams](architecture/ARCHITECTURE.md) · [Design decisions](architecture/decisions/README.md) · [Threat model](docs/THREAT-MODEL.md) · [Overview](architecture/diagrams/high-level.svg)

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

<details>
<summary><b>Problem, decisions and deliverables</b></summary>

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

</details>

## Try it

Run the Terraform plan guard tests locally to check how the guard handles deletions and replacements.

<details>
<summary><b>Run the local test step by step</b></summary>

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

</details>

## Scope

[Full validation record](VALIDATION.md) · Coverage, risks and open checks

<details>
<summary><b>Coverage, previous checks and limitations</b></summary>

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

</details>

## Contact

Choose an account, a Region and the logs your team needs to retain.

**[Request a review](https://griffin-it-consulting.github.io/?lang=en#contacto)** · [Email](mailto:emanuelgm1998@gmail.com)

[Proposed pilot](COMMERCIAL-BRIEF.md) · [Compare solutions](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/SOLUTIONS.md) · [Version 1.0.0 (pre-release)](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/releases/tag/v1.0.0-candidate)

**License.** [Evaluation only](LICENSE). You may read the code and try it in order to evaluate it. Commercial use, production use and redistribution require a written agreement with the author. This is not an open source license.

Scope, price and support are agreed separately. This repository does not include a managed service or a service-level agreement (SLA). The project is independent and is not affiliated with or endorsed by AWS.

## Author

**Emanuel G.Michea** · [GitHub](https://github.com/griffin-it-consulting) · [LinkedIn](https://www.linkedin.com/in/emanuel-g-michea-b6b202449/) · [Griffin IT Consulting](https://griffin-it-consulting.github.io/?lang=en)

<p>
<a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543"><img src="assets/aws-developer.png" alt="" height="30" align="middle">&nbsp; AWS Certified Developer – Associate</a><br>
<a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce"><img src="assets/security-plus.png" alt="" height="30" align="middle">&nbsp; CompTIA Security+ ce</a><br>
<a href="https://www.credly.com/badges/f972389d-ac86-4ac6-8838-763461348dc6"><img src="assets/amd-rocm-associate.png" alt="" height="30" align="middle">&nbsp; AMD ROCm Certified Associate</a>
</p>

<p>
<a href="https://www.credly.com/users/emanuel-gonzalez-michea/badges/credly"><img src="assets/credly.png" alt="Credly by Pearson" height="17" align="middle"></a>
</p>

---

<div align="center">

**01 / 07** &nbsp; → &nbsp; [02 · DevSecOps Platform](https://github.com/griffin-it-consulting/aws-devsecops-platform)

</div>
