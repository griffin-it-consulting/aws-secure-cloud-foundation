<img src="assets/banner.png" alt="Griffin IT Consulting™ · AWS SERIES 01 / 07 · Secure Cloud Foundation · Network auditing · VPC · CloudTrail · KMS · Emanuel G. Michea" width="100%">

# Audited AWS network: VPC, CloudTrail and KMS with Terraform

**English** · [Español](README.es.md) · [AWS portfolio](https://griffin-it-consulting.github.io/?lang=en#projects) · [![Checks](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml)

**Problem.** Before running an application on AWS you need an organized network and a record of who did what.<br>
**What I built.** A VPC with separate subnets, encrypted auditing, a rejected-traffic alarm and a check that stops dangerous plans.<br>
**Technologies.** Terraform, VPC, CloudTrail, KMS, S3, CloudWatch, Python and GitHub Actions.<br>
**Result.** Deployed on AWS with 42 resources: auditing delivered its files and public access was blocked.<br>
**Limit.** It had no servers or traffic, so the alarm never went off.

<a id="tested-in-aws"></a>

## Deployment evidence

[![CloudShell shows 42 resources created, auditing active and public access blocked (edited image)](assets/aws-test-4k/01-cloudshell-controles.png)](assets/aws-test-4k/01-cloudshell-controles.png)

<details>
<summary>View all 11 screenshots · 4K</summary>

1. [Audit bucket protection](assets/aws-test-4k/01-cloudshell-controles.png)
2. [CloudTrail log delivery](assets/aws-test-4k/05-registros-entregados.png)
3. [Infrastructure cleanup](assets/aws-test-4k/10-eliminado.png)
4. [Isolated network](assets/aws-test-4k/02-red-vpc.png)
5. [Subnets](assets/aws-test-4k/03-subredes.png)
6. [Activity logging](assets/aws-test-4k/04-auditoria-cloudtrail.png)
7. [Audit bucket](assets/aws-test-4k/06-bucket-auditoria.png)
8. [Block Public Access](assets/aws-test-4k/07-acceso-publico-bloqueado.png)
9. [Encryption key](assets/aws-test-4k/08-clave-cifrado.png)
10. [Rejected traffic alarm](assets/aws-test-4k/09-alarma.png)
11. [Post-cleanup check](assets/aws-test-4k/11-sin-buckets.png)

[Test archive](docs/DETAILS.md#aws-4k)

</details>

Tested on December 26, 2026 and deleted the same day. The alarm shows `INSUFFICIENT_DATA`: it existed, but received no data. You can also see a pending change in the bucket encryption. It is now fixed in the code and has not been deployed again. [Record](VALIDATION.md#aws-test--2026-12-26)

<a id="architecture"></a>

## Architecture

![Two Availability Zones contain public, application and isolated data subnets. CloudTrail archives events in S3. Flow Logs feed a separate CloudWatch alarm.](assets/architecture-en.svg)

**Audit and detection.** CloudTrail records account activity in S3. VPC Flow Logs feed a separate CloudWatch alarm. Keeping the two paths independent lets operators check for rejected traffic without querying the audit archive.

**What the test established.** Events reached S3. The alarm stayed in `INSUFFICIENT_DATA`. The [acceptance test](docs/ALARM-TEST.md) still needs to show that 100 rejected flows in five minutes trigger `ALARM` and that the alarm returns to `OK` once the traffic stops.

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
<p align="center"><strong>Emanuel G. Michea</strong> &nbsp;·&nbsp; Cloud Engineer</p>

<p align="center">
  <a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543" title="AWS Certified Developer – Associate"><img src="assets/credentials/aws-developer-associate.png" width="46" align="middle" alt="AWS Certified Developer – Associate"></a>
  &nbsp;&nbsp;
  <a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce" title="CompTIA Security+ ce"><img src="assets/credentials/comptia-security-plus.png" width="51" align="middle" alt="CompTIA Security+ ce"></a>
  &nbsp;&nbsp;
  <a href="https://www.credly.com/badges/f972389d-ac86-4ac6-8838-763461348dc6" title="AMD ROCm Certified Associate"><img src="assets/credentials/amd-rocm-associate.png" width="44" align="middle" alt="AMD ROCm Certified Associate"></a>
</p>

<p align="center">
  <a href="https://www.linkedin.com/in/emanuel-g-michea-b6b202449/" title="LinkedIn"><img src="assets/credentials/linkedin.svg" width="20" align="absmiddle" alt="">&nbsp;LinkedIn</a>
  &nbsp;&nbsp;&nbsp;
  <a href="mailto:emanuelgm1998@gmail.com" title="Email"><img src="assets/credentials/email.svg" width="20" align="absmiddle" alt="">&nbsp;Email</a>
</p>
