<img src="assets/banner.png" alt="Griffin IT Consulting™ · AWS SERIES 01 / 07 · Secure Cloud Foundation · Network auditing · VPC · CloudTrail · KMS · Emanuel G. Michea" width="100%">

# Audited AWS network: VPC, CloudTrail and KMS with Terraform

[Español](README.es.md) · [![Checks](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml)

**Problem.** Before running an application on AWS you need an organized network and a record of who did what.<br>
**What I built.** A VPC with separate subnets, encrypted auditing, a rejected-traffic alarm and a check that stops dangerous plans.<br>
**Technologies.** Terraform, VPC, CloudTrail, KMS, S3, CloudWatch, Python and GitHub Actions.<br>
**Result.** Deployed on AWS with 42 resources: auditing delivered its files and public access was blocked.<br>
**Limit.** It had no servers or traffic, so the alarm never went off.

<a id="tested-in-aws"></a>

## Deployment evidence

[![CloudShell shows 42 resources created, auditing active and public access blocked](assets/evidence-1920/01-cloudshell-controles.png)](assets/evidence-full-hd/01-cloudshell-controles.png)

*Edited CloudShell view* · [Full HD · 1920 × 1080](assets/evidence-full-hd/01-cloudshell-controles.png) · [No margins](assets/evidence-1920/01-cloudshell-controles.png) · [Original](assets/aws-test/01-despliegue-y-controles.png) · [4K](assets/aws-test-4k/01-cloudshell-controles.png)

<details>
<summary>View all 11 screenshots and resolutions</summary>

The first preview is an edited version of the CloudShell screenshot. Use the **Original** column to verify each test. The Full HD version adds margins to avoid cropping.

| Screenshot | Full HD | No margins | Original | 4K |
| --- | --- | --- | --- | --- |
| 01 · Audit bucket protection | [Full HD](assets/evidence-full-hd/01-cloudshell-controles.png) | [1920 × 1024](assets/evidence-1920/01-cloudshell-controles.png) | [Original](assets/aws-test/01-despliegue-y-controles.png) | [4K](assets/aws-test-4k/01-cloudshell-controles.png) |
| 02 · CloudTrail log delivery | [Full HD](assets/evidence-full-hd/05-registros-entregados.png) | [1920 × 767](assets/evidence-1920/05-registros-entregados.png) | [Original](assets/aws-test/05-registros-entregados.png) | [4K](assets/aws-test-4k/05-registros-entregados.png) |
| 03 · Infrastructure cleanup | [Full HD](assets/evidence-full-hd/10-eliminado.png) | [1920 × 767](assets/evidence-1920/10-eliminado.png) | [Original](assets/aws-test/10-eliminado.png) | [4K](assets/aws-test-4k/10-eliminado.png) |
| 04 · Isolated network | [Full HD](assets/evidence-full-hd/02-red-vpc.png) | [1920 × 1111](assets/evidence-1920/02-red-vpc.png) | [Original](assets/aws-test/02-red-vpc.png) | [4K](assets/aws-test-4k/02-red-vpc.png) |
| 05 · Subnets | [Full HD](assets/evidence-full-hd/03-subredes.png) | [1920 × 767](assets/evidence-1920/03-subredes.png) | [Original](assets/aws-test/03-subredes.png) | [4K](assets/aws-test-4k/03-subredes.png) |
| 06 · Activity logging | [Full HD](assets/evidence-full-hd/04-auditoria-cloudtrail.png) | [1920 × 1111](assets/evidence-1920/04-auditoria-cloudtrail.png) | [Original](assets/aws-test/04-auditoria-cloudtrail.png) | [4K](assets/aws-test-4k/04-auditoria-cloudtrail.png) |
| 07 · Audit bucket | [Full HD](assets/evidence-full-hd/06-bucket-auditoria.png) | [1920 × 1111](assets/evidence-1920/06-bucket-auditoria.png) | [Original](assets/aws-test/06-bucket-auditoria.png) | [4K](assets/aws-test-4k/06-bucket-auditoria.png) |
| 08 · Block Public Access | [Full HD](assets/evidence-full-hd/07-acceso-publico-bloqueado.png) | [1920 × 1111](assets/evidence-1920/07-acceso-publico-bloqueado.png) | [Original](assets/aws-test/07-acceso-publico-bloqueado.png) | [4K](assets/aws-test-4k/07-acceso-publico-bloqueado.png) |
| 09 · Encryption key | [Full HD](assets/evidence-full-hd/08-clave-cifrado.png) | [1920 × 1111](assets/evidence-1920/08-clave-cifrado.png) | [Original](assets/aws-test/08-clave-cifrado.png) | [4K](assets/aws-test-4k/08-clave-cifrado.png) |
| 10 · Rejected traffic alarm | [Full HD](assets/evidence-full-hd/09-alarma.png) | [1920 × 1111](assets/evidence-1920/09-alarma.png) | [Original](assets/aws-test/09-alarma.png) | [4K](assets/aws-test-4k/09-alarma.png) |
| 11 · Post-cleanup check | [Full HD](assets/evidence-full-hd/11-sin-buckets.png) | [1920 × 1111](assets/evidence-1920/11-sin-buckets.png) | [Original](assets/aws-test/11-sin-buckets.png) | [4K](assets/aws-test-4k/11-sin-buckets.png) |

[Test archive](docs/DETAILS.md#aws-4k)

</details>

Tested on December 26, 2026 and deleted the same day. The alarm shows `INSUFFICIENT_DATA`: it existed, but received no data. You can also see a pending change in the bucket encryption. It is now fixed in the code and has not been deployed again. [Record](VALIDATION.md#aws-test--2026-12-26)

<a id="architecture"></a>

## Architecture

![Two Availability Zones contain public, application and isolated data subnets. CloudTrail archives events in S3. Flow Logs feed a separate CloudWatch alarm.](assets/architecture-en.svg)

Each public subnet routes to the same internet gateway. The audit bucket received events, but the traffic alarm had no data to evaluate.

[Open full size](assets/architecture-en.svg) · [Detailed views](architecture/ARCHITECTURE.md) · [Implementation](terraform/modules/networking/main.tf) · [AWS Architecture Icons](https://aws.amazon.com/architecture/icons/)

## Try the plan check

This is the part you can run without an AWS account. It only needs Python 3.10 or later.

```bash
git clone https://github.com/griffin-it-consulting/aws-secure-cloud-foundation.git
cd aws-secure-cloud-foundation
python3 -B -m unittest discover -s tests/unit -v
```

You will see that a plan that replaces a resource is stopped, and that a deletion request cannot create anything.

## Why it is built this way

- **The data network has no Internet route.** Databases do not need one. That way, a configuration mistake there does not expose them directly.
- **NAT was off for the test.** It charges by the hour even if nobody uses it. Turn it on when a private application needs to reach the Internet.
- **A script reviews the plan, not only a person.** In a plan with hundreds of lines it is easy to miss a `replace`. The check always looks for it.

## Status and next steps

Checkov went from 14 findings to 11, each one [explained](docs/SCAN-FINDINGS.md). A new finding now blocks changes on GitHub.

The next test is ready: it creates a temporary machine, causes rejected connections and waits for the alarm to change to `ALARM`. [How to run it](docs/ALARM-TEST.md). After that come the GitHub connection with OIDC, NAT and state recovery.

**Do not run the deployment scripts to try it.** They create infrastructure that costs money. Read the [guide](docs/DEPLOYMENT.md) first.

More: [detail and 11 screenshots](docs/DETAILS.md) · [permissions](docs/IAM-POLICIES.md) · [threat model](docs/THREAT-MODEL.md)

Code [for evaluation only](LICENSE)

---

<a name="credentials"></a>
<p>
  <strong>Emanuel G. Michea</strong> &nbsp;·&nbsp; <sub>Cloud Engineer</sub><br>
  <sub>
    <a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543"><img src="assets/credentials/aws-developer-associate.png" height="30" width="30" align="middle" alt="">&nbsp;AWS Certified Developer – Associate</a><br>
    <a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce"><img src="assets/credentials/comptia-security-plus.png" height="30" width="30" align="middle" alt="">&nbsp;CompTIA Security+ ce</a><br>
    <a href="https://www.credly.com/badges/f972389d-ac86-4ac6-8838-763461348dc6"><img src="assets/credentials/amd-rocm-associate.png" height="30" width="30" align="middle" alt="">&nbsp;AMD ROCm Certified Associate</a>
  </sub>
</p>
<p>
  <sub><a href="https://www.linkedin.com/in/emanuel-g-michea-b6b202449/"><img src="assets/credentials/linkedin.svg" height="22" width="22" align="middle" alt="">&nbsp;LinkedIn</a>&nbsp;&nbsp;&nbsp;<a href="mailto:emanuelgm1998@gmail.com"><img src="assets/credentials/email.svg" height="19" width="19" align="middle" alt="">&nbsp;Email</a></sub>
</p>
