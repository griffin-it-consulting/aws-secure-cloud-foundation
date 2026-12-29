<img src="assets/banner.png" alt="Audited AWS network. Emanuel G. Michea, Cloud Engineer" width="100%">

# Audited AWS network: VPC, CloudTrail and KMS with Terraform

[Español](README.es.md) · [![Checks](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/workflows/terraform-ci.yml)

**Problem.** Before running an application on AWS you need an organized network and a record of who did what.<br>
**What I built.** A VPC with separate subnets, encrypted auditing, a rejected-traffic alarm and a check that stops dangerous plans.<br>
**Technologies.** Terraform, VPC, CloudTrail, KMS, S3, CloudWatch, Python and GitHub Actions.<br>
**Result.** Deployed on AWS with 42 resources: auditing delivered its files and public access was blocked.<br>
**Limit.** It had no servers or traffic, so the alarm never went off.

<a id="tested-in-aws"></a>

## Deployment evidence

[![CloudShell shows 42 resources created, auditing active and public access blocked](assets/aws-test/01-despliegue-y-controles.png)](assets/aws-test/01-despliegue-y-controles.png)

Tested on December 26, 2026 and deleted the same day. The alarm shows `INSUFFICIENT_DATA`: it existed, but received no data. You can also see a pending change in the bucket encryption. It is now fixed in the code and has not been deployed again. [Record](VALIDATION.md#aws-test--2026-12-26)

<a id="architecture"></a>

## Architecture

```mermaid
flowchart TB
    subgraph VPC[VPC in two zones]
        direction LR
        A["2 public<br/>subnets"] ~~~ B["2 private<br/>subnets"] ~~~ C["2 data subnets"]
    end
    CT["CloudTrail"] --> S3[("Audit bucket")]
    K["KMS key with<br/>rotation"] --> S3
    VPC --> F["Traffic log"]
    F -.-> AL["Rejected-<br/>traffic alarm"]
    T["Temporary test<br/>that causes<br/>rejections"] -.-> VPC
    N["NAT"] -.-> VPC
    G["GitHub Actions<br/>with OIDC"] -.-> P["Reviewed plan"]
    classDef proposed stroke-dasharray: 5 5
    class T,N,G,P proposed
```

Solid: checked in AWS. Dashed: ready in the code, not checked in AWS. The alarm was created, but has not yet been seen changing state.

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

---

**Emanuel G. Michea**, Cloud Engineer · [LinkedIn](https://www.linkedin.com/in/emanuel-g-michea-b6b202449/) · [Email](mailto:emanuelgm1998@gmail.com) · Code [for evaluation only](LICENSE)
