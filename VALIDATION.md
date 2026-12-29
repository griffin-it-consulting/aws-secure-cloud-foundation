# Engineering validation

**Checkov reports 11 open findings. The Professional profile was deployed once in AWS, for a short test.** The release remains conditional on security acceptance and the customer IAM and GitHub setup.

## Local checks — 2026-12-29

Windows, Terraform 1.17.1, Python 3.10. No AWS session was used.

| Check | Result |
| --- | --- |
| Python tests | 12 passed: 8 for the plan guard and 4 for the alarm filter and watcher |
| Terraform with a simulated provider | 10 passed in three roots, including the alarm generator and the OIDC subject |
| Checkov 3.2.495 | 102 passed and 11 failed. Three findings corrected. [Reasons for the rest](docs/SCAN-FINDINGS.md) |

The [alarm test](docs/ALARM-TEST.md), the new bucket settings and the OIDC change have not run in AWS.

## AWS test — 2026-12-26

Commit `956248a` was deployed with Terraform from AWS CloudShell in the author's own account, in us-east-1, then tested and deleted the same day. The test covered the Professional profile, with NAT turned off. 42 resources were created and 42 deleted.

**Differences from the published code.** The test copy used local state and turned off the deletion protections so that everything could be removed.

| What was tested | Result |
| --- | --- |
| Network | A VPC with six subnets in two Availability Zones |
| Audit | CloudTrail was active and delivered log files to the audit bucket |
| Protection | Bucket encrypted with its own key, public access blocked and key rotation on |
| Alarm | Created and active for rejected traffic |
| Removal | 42 resources created and 42 deleted |

The test showed that Terraform always reported a pending change in the bucket encryption. This version declares the missing setting. That correction passes the simulated tests, but has not been applied in AWS.

**Not tested in AWS**

- The state bootstrap, the Starter and Enterprise profiles, or NAT.
- Traffic logs with content: there were no machines generating traffic.
- GitHub access to AWS (OIDC). The plan and deployment workflows have no recorded runs.
- Recovering the state and the logs.

Customer-managed KMS keys stayed scheduled for deletion for seven days, the minimum AWS allows. The cost of the test was not measured. [Screenshots](README.md#tested-in-aws)

## Hosted checks — 2026-12-25

On Ubuntu, [Terraform CI](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/runs/51781387539) passed 8 plan guard tests and five Terraform mock tests, plus formatting, linting and documentation checks. The [security scan](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation/actions/runs/51781387571) reported no Trivy findings at HIGH/CRITICAL, no Gitleaks leaks, and 103 passed and 14 failed Checkov checks. The plan and deployment workflows have no recorded runs.

## Local checks — 2026-12-03

The [validation transcript](evidence/validation.txt) contains exact commands, integer exit codes and actual output. The final suite ran on Windows x64 on December 3, 2026, with Terraform 1.17.1 and AWS provider 6.28.0. AWS credential paths were redirected and instance metadata access was disabled. No AWS resources, OIDC sessions or deployment operations were used.

## Passed

| Validation | Recorded result |
| --- | --- |
| Terraform fmt | Exit 0. |
| Terraform init with backend disabled | Exit 0 in both roots, using the locked provider. |
| Terraform validate | Exit 0 in both roots. |
| Terraform mock tests | Five passed across bootstrap and the shared profile root, zero failed. All runs were plan-only. |
| TFLint | Exit 0. |
| Trivy | Exit 0 at HIGH/CRITICAL threshold. |
| Gitleaks | Exit 0. No leaks found in scanned worktree files. |
| ShellCheck and Bash parsing | Exit 0. |
| PSScriptAnalyzer | Exit 0 with no diagnostics. |
| YAML lint and actionlint | Exit 0, including ShellCheck of embedded workflow scripts. |
| OpenSSL CMS synthetic fixture | Both independent recipients recovered plaintext matching SHA-256. |
| Plan guard unit tests | Five ran with exit 0. |
| terraform-docs freshness | All nine generated references passed. |
| Links, SVG and profiles | Exit 0. Relative file targets, SVG XML, embedded icon references and sampled profile feature flags were checked. |

## Failed

Checkov exited 1 with 103 passed, 14 failed and zero skipped. The remaining rules cover audit completeness, same-Region retention, optional CloudWatch/notification paths and workload-owned group attachments. At that time CI published this result without blocking. Since December 29 it blocks on any finding outside the baseline. [Rule-by-rule dispositions](docs/SCAN-FINDINGS.md)

## Not executed

- In this local run: AWS API plans and live AWS integration (see the AWS test above). In any run: GitHub OIDC, hosted GitHub environment approval and deployment scripts. These require authorized customer infrastructure.
- Gitleaks history mode. The delivered directory has no Git history.
- Failure drills, AWS service delivery, policy simulation for customer roles and workload verification. These belong to a future authorized engagement.

## Architecture and reliability review

Reviewed route tables, VPC tiers, egress defaults, state separation and recovery against all profiles. Route key assertions cover Starter and Enterprise. The lightweight account profile keeps NAT off, and Professional and Enterprise samples add explicit audit features. Use separate customer accounts for competing account-level service owners. The implementation leaves regional state and audit recovery to the owner.

## Security and infrastructure review

Reviewed S3 public access flags, versioning, TLS policy and scoped identities. Added selectable CMK enforcement for state writes and extended audit CMK support to the archive and Config delivery. Corrected two HCL policy composition type errors and placed mock tests under their Terraform roots. Corrected the bootstrap test assertion to compare profile names by value. Fixed TFLint requirement and interpolation warnings and PowerShell automatic-variable and information-stream warnings.

Reviewed the saved-plan path from repository/environment-bound OIDC to protected deployment. The workflow stores CMS ciphertext for one day, checks the target and plaintext hash, and uses an independent deployment recipient key. The OpenSSL fixture tested the primitive locally. Customer environment approval protection, key provisioning and AWS grants must be verified before live use.

## Commercial and documentation review

Checked profile sample flags and backend keys against the published profile matrix, generated Terraform references and diagram labels. The repository includes an English README, Spanish onboarding, editable diagrams, cost model, security and operating runbooks, and a commercial brief. Publication, redistribution and a definitive license remain owner decisions.

The modeled monthly subtotals for us-east-1 are **$0.03 Starter**, **$6.64 Professional** and **$13.44 Enterprise**, using stated low-usage assumptions. Quotes should be recalculated with customer volumes. [Cost sources and assumptions](COST-ESTIMATION.md)

## Inventory and next authorized deployment

- Terraform roots and provider locks under `terraform/bootstrap` and `terraform/environments`. Shared modules are networking, identity, encryption, logging, security, monitoring and budgets. All three profiles have separate backend and variable samples.
- GitHub workflows, review templates, Bash/PowerShell validation/deployment/decommission entry points, Terraform mock and Python plan-guard tests, and credential-free scanner tooling.
- Five editable diagrams, a product banner, decision and threat records, examples for six optional workload integrations, and customer documentation and evidence.

Before enabling deployment, approve the scanner deviations or remediate the affected controls, confirm account-level ownership, provision restricted customer policies and artifact recipient keys, and verify GitHub branch and environment protections. Follow the [deployment runbook](docs/DEPLOYMENT.md) in an authorized session and judge first-run service delivery against the [operations runbook](docs/OPERATIONS.md).
