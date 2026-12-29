# Audited AWS network with Terraform

[Español](DETALLES.es.md)

> This page keeps the detail of the version tested on December 26, 2026. Later changes are in the [validation record](../VALIDATION.md). Start with the [README](../README.md) for a summary.

## Tested in AWS

CloudTrail delivered logs to S3. The audit bucket had **all four public access blocks** enabled and used KMS encryption.

26 Dec 2026 · AWS CloudShell · `us-east-1` · Base revision [`956248a`](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/commit/956248aadd006e6f8d151929c8a79a0f6517d538)

<p><a href="../assets/aws-test-4k/01-despliegue-y-controles.png">
  <picture>
    <source media="(max-width: 700px)" srcset="../assets/evidence-mobile-en.svg">
    <img src="../assets/evidence-en.svg" width="100%" alt="Test summary · AMAZON S3 · 4 / 4 blocks enabled. Bucket encryption AWS KMS. Key rotation Enabled. Flow logs Active.">
  </picture>
</a></p>

[Original screenshot · 1280 × 511](https://raw.githubusercontent.com/griffin-it-consulting/aws-secure-cloud-foundation/main/assets/aws-test/01-despliegue-y-controles.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-secure-cloud-foundation) · [Validation record](../VALIDATION.md#aws-test--2026-12-26)

<a id="aws-4k"></a>

### AWS screenshots in 4K

Enlarged to 3840 pixels wide using Lanczos interpolation. The original proportions and full frame are preserved. No generative AI was used. For source verification, use the original PNG.

| Screenshot | Original PNG | 4K enlargement |
| --- | --- | --- |
| Audit bucket controls | [1280 × 511](../assets/aws-test/01-despliegue-y-controles.png) | [3840 × 1533](../assets/aws-test-4k/01-despliegue-y-controles.png) |
| VPC | [1305 × 755](../assets/aws-test/02-red-vpc.png) | [3840 × 2222](../assets/aws-test-4k/02-red-vpc.png) |
| Six subnets in two zones | [1568 × 626](../assets/aws-test/03-subredes.png) | [3840 × 1533](../assets/aws-test-4k/03-subredes.png) |
| CloudTrail trail | [1305 × 755](../assets/aws-test/04-auditoria-cloudtrail.png) | [3840 × 2222](../assets/aws-test-4k/04-auditoria-cloudtrail.png) |
| CloudTrail log files in S3 | [1568 × 626](../assets/aws-test/05-registros-entregados.png) | [3840 × 1533](../assets/aws-test-4k/05-registros-entregados.png) |
| Audit bucket | [1305 × 755](../assets/aws-test/06-bucket-auditoria.png) | [3840 × 2222](../assets/aws-test-4k/06-bucket-auditoria.png) |
| Public access blocked | [1305 × 755](../assets/aws-test/07-acceso-publico-bloqueado.png) | [3840 × 2222](../assets/aws-test-4k/07-acceso-publico-bloqueado.png) |
| Encryption key | [1305 × 755](../assets/aws-test/08-clave-cifrado.png) | [3840 × 2222](../assets/aws-test-4k/08-clave-cifrado.png) |
| CloudWatch alarm | [1305 × 755](../assets/aws-test/09-alarma.png) | [3840 × 2222](../assets/aws-test-4k/09-alarma.png) |
| Terraform resource cleanup | [1568 × 626](../assets/aws-test/10-eliminado.png) | [3840 × 1533](../assets/aws-test-4k/10-eliminado.png) |
| No buckets left | [1305 × 755](../assets/aws-test/11-sin-buckets.png) | [3840 × 2222](../assets/aws-test-4k/11-sin-buckets.png) |

<details>
<summary><b>View all 11 original screenshots</b></summary>

**01 · Audit bucket controls**

[![CloudShell lists four true public access block settings, key rotation enabled and zero NAT gateways.](../assets/aws-test/01-despliegue-y-controles.png)](../assets/aws-test-4k/01-despliegue-y-controles.png)

[PNG · 1280 × 511](../assets/aws-test/01-despliegue-y-controles.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-secure-cloud-foundation)

**02 · CloudTrail log files in S3**

[![CloudTrail log files in S3](../assets/aws-test/05-registros-entregados.png)](../assets/aws-test-4k/05-registros-entregados.png)

[PNG · 1568 × 626](../assets/aws-test/05-registros-entregados.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-secure-cloud-foundation/2)

**03 · Terraform resource cleanup**

[![Terraform resource cleanup](../assets/aws-test/10-eliminado.png)](../assets/aws-test-4k/10-eliminado.png)

[PNG · 1568 × 626](../assets/aws-test/10-eliminado.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-secure-cloud-foundation/3)

**More screenshots**

- [VPC](../assets/aws-test/02-red-vpc.png) · 1305 × 755
- [Six subnets in two zones](../assets/aws-test/03-subredes.png) · 1568 × 626
- [CloudTrail trail](../assets/aws-test/04-auditoria-cloudtrail.png) · 1305 × 755
- [Audit bucket](../assets/aws-test/06-bucket-auditoria.png) · 1305 × 755
- [Public access blocked](../assets/aws-test/07-acceso-publico-bloqueado.png) · 1305 × 755
- [Encryption key](../assets/aws-test/08-clave-cifrado.png) · 1305 × 755
- [CloudWatch alarm](../assets/aws-test/09-alarma.png) · 1305 × 755
- [No buckets left](../assets/aws-test/11-sin-buckets.png) · 1305 × 755

</details>

- **Network** · Six subnets across two Availability Zones. [Record](../VALIDATION.md#aws-test--2026-12-26)
- **Cleanup** · 42 resources created and 42 removed with Terraform. [Screenshot](../assets/aws-test/10-eliminado.png)
- **Security** · Checkov, Trivy and Gitleaks. The reference report documents 14 failed Checkov checks. [Scan](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/runs/52077180464) · [Findings](SCAN-FINDINGS.md)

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

![Two Availability Zones contain public, application and isolated data subnets. CloudTrail archives events in S3. Flow Logs feed a separate CloudWatch alarm.](../assets/architecture-en.svg)

**Were the logs delivered?** CloudTrail delivered log objects to S3. The traffic alarm uses a separate path and initially reported `INSUFFICIENT_DATA`.

**Next validation.** Generate authorized test traffic and verify the log entry, metric and alarm transition in the same window.

[Architecture view](../assets/architecture-en.svg) · [Source](../terraform/modules/logging/main.tf) · [Monitoring](../terraform/modules/monitoring/main.tf) · [Related screenshot](../assets/aws-test/05-registros-entregados.png)

The network uses two Availability Zones and three tiers. The data tier's routes include no default route to the Internet. Terraform's history is stored separately, so it survives if the environment is retired.

[Architecture and five diagrams](../architecture/ARCHITECTURE.md) · [Design decisions](../architecture/decisions/README.md) · [Threat model](THREAT-MODEL.md) · [Overview](../architecture/diagrams/high-level.svg)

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

These are subtotals for us-east-1 at low usage, without NAT, using prices reviewed on 3 December 2026. They are not a quote. One NAT adds about USD 36.50 per month per zone, before traffic. [Assumptions and exclusions](../COST-ESTIMATION.md)

[Configuration](CONFIGURATION.md) · [Operations](OPERATIONS.md) · [Connecting applications](../examples/README.md)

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
| What is exposed? | A [network diagram](../architecture/diagrams/network.svg) with public, private and isolated data tiers |
| Who can change it? | [Separate permissions](IAM-POLICIES.md) for planning and for deploying |
| Can something be deleted by mistake? | A guard that rejects deletions and replacements in a normal deployment |
| What will it cost? | A [monthly estimate](../COST-ESTIMATION.md) per profile, with its assumptions |
| What is still open? | [14 security findings](SCAN-FINDINGS.md), explained one by one |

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

**Do not run the deployment scripts to try it.** The repository contains scripts that can change real infrastructure. Read the [deployment guide](DEPLOYMENT.md) first.

</details>

## Scope

[Full validation record](../VALIDATION.md) · Coverage, risks and open checks

<details>
<summary><b>Coverage, previous checks and limitations</b></summary>

**This is a demonstration with fictitious data.** The accounts, plans and configurations are examples. They do not come from a client, and this repository reports no client results.

**What was checked.** On 25 December 2026, GitHub Actions passed [eight plan guard tests and five Terraform tests](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/runs/51781387539) with a simulated AWS provider. In the [security scan](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/runs/51781387571), Trivy found no high or critical problems and Gitleaks found no secrets. The same checks run on every change.

**What is still open.** Checkov, a security scanner for Terraform, records 103 passed and 14 failed checks, now [11](SCAN-FINDINGS.md). GitHub Actions blocks any new finding. Before using this foundation, each finding must be fixed or accepted.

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

**Costs and safety.** The tests on your computer create no AWS charges. Deploying this foundation would create charges for the account owner, and a budget alert warns but does not stop spending. Keep credentials, account identifiers, plans and state files private. [Security](../SECURITY.md)

</details>
