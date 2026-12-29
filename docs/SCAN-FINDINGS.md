# Static scan findings

Reviewed December 29, 2026: **102 checks pass and 11 stay open** with Checkov 3.2.495. The previous count was 103 and 14. CI accepts only these 11, listed in [a baseline](../tests/security/checkov-baseline.json). Any new finding fails. Paths are relative to the repository. The December 3 scan [evidence](../evidence/validation.txt) records commands, exit codes and tool output. No Checkov or Trivy findings are suppressed.

| Tool | Rule | File | Classification | Residual risk or disposition |
| --- | --- | --- | --- | --- |
| Checkov | CKV_AWS_145 | terraform/bootstrap/main.tf | Corrected defect / control gap | State supports an existing customer-managed key, exact object context grants and required KMS request headers under that option. SSE-S3 remains the Starter default. Customers requiring independent key controls must select the CMK and test key/lock access. |
| Checkov | CKV_AWS_145 | terraform/modules/logging/main.tf | Corrected defect / control gap | Audit bucket uses the audit CMK when `kms` is enabled, and Config receives the key explicitly. Existing S3 object versions retain their original encryption. |
| Trivy | AWS-0132, HIGH | terraform/bootstrap/main.tf | Corrected defect / control gap | Conditional SSE-KMS is available. The scanner's passing result checks the Terraform source and does not prove the customer selected a CMK. |
| Trivy | AWS-0132, HIGH | terraform/modules/logging/main.tf | Corrected defect / control gap | CMK is selected in Professional and Enterprise samples. A Starter audit bucket without `kms` uses SSE-S3 to avoid a recurring key charge. |
| Checkov | CKV_AWS_144 | terraform/bootstrap/main.tf | Justified design decision | Regional state keeps native locking and versioning simpler. Region-wide loss requires an owner-run backup and recovery procedure. |
| Checkov | CKV_AWS_144 | terraform/modules/logging/main.tf | Justified design decision | Regional audit archive is the baseline. Customers requiring independent or cross-Region custody must add replication and retention in a separate account. |
| Checkov | CKV_AWS_18 | terraform/bootstrap/main.tf | Justified design decision | No second S3 access-log bucket is created. Add centralized S3 data events or a separate access-log destination if state access events are required. |
| Checkov | CKV_AWS_18 | terraform/modules/logging/main.tf | Justified design decision | Trail and Config record service and control-plane activity. Reads of audit objects need separate data-event or access-log coverage. |
| Checkov | CKV_AWS_252 | terraform/modules/logging/main.tf | Justified design decision | CloudTrail delivery notifications are outside the baseline. Operations must verify delivery or route events through the customer's incident system. |
| Checkov | CKV2_AWS_10 | terraform/modules/logging/main.tf | Justified design decision | CloudTrail management logs go to S3. CloudWatch receives VPC Flow Logs. Environments with real-time CloudTrail detection requirements need a separate integration. |
| Checkov | CKV2_AWS_11 | terraform/modules/networking/main.tf | Justified design decision | Flow Logs are opt-in and enabled in Professional and Enterprise. Starter acceptance must explicitly decide whether ingest charges justify flow visibility. |
| Checkov | CKV2_AWS_3 | terraform/modules/security/main.tf | Justified design decision | The standalone regional detector is enabled in the Enterprise sample. AWS Organizations enrollment, delegated administration and wider Region coverage are out of scope. |
| Checkov | CKV2_AWS_48 | terraform/modules/security/main.tf | Justified design decision | Enterprise records supported regional resources by default. A customer can narrow resource types, and global IAM resource coverage requires a designated recorder. Audit impact must be reviewed. |
| Checkov | CKV2_AWS_5 | terraform/modules/networking/main.tf | Justified design decision | The flagged application and data security groups are intentional default-deny integration points. No workloads are created by the foundation. Owners attach groups or define scoped workload groups separately. |
| Checkov | CKV2_AWS_61 | terraform/bootstrap/main.tf | Corrected | Old state versions beyond the newest 20 are removed after 365 days. The current state never expires. |
| Checkov | CKV2_AWS_62 | terraform/bootstrap/main.tf | Corrected | The bucket sends object events to EventBridge. No rule consumes them yet: the owner decides which changes need an alert. |
| Checkov | CKV2_AWS_62 | terraform/modules/logging/main.tf | Corrected | The archive sends object events to EventBridge, which can be used to detect missing deliveries. No rule consumes them yet. |
| PSScriptAnalyzer | PSAvoidAssignmentToAutomaticVariable | scripts/change.ps1, scripts/deploy.ps1, scripts/destroy.ps1 | Corrected defect | The underlying parameter is `DeploymentProfile`. The public wrappers accept `Profile` as a parameter alias. |
| PSScriptAnalyzer | PSAvoidUsingWriteHost | scripts/change.ps1 | Corrected defect | Operator activity now uses the information stream and can be captured by the invoking host. |
| TFLint | terraform_required_version, terraform_required_providers | terraform/modules/*/versions.tf | Corrected defect | All seven modules declare Terraform and AWS provider requirements. The two roots use exact provider locking. |
| TFLint | terraform_unused_declarations | terraform/bootstrap/main.tf | Corrected defect | Removed the unused partition lookup. |
| TFLint | terraform_deprecated_interpolation | terraform/modules/logging/main.tf | Corrected defect | Log stream IAM resource uses a direct value where interpolation added no information. |

The checks run without AWS credentials. Confirm bucket policies, KMS operation for each AWS service, SCPs, IAM policy boundaries and protected GitHub environments before granting live access. Review [security assumptions](THREAT-MODEL.md) and [estimated costs](../COST-ESTIMATION.md).
