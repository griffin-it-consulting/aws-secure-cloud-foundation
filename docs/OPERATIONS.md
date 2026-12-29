# Operations

## Establish ownership

Assign a platform owner for change and state, an audit owner for logs and findings, and a billing owner for budget routing. Tag ownership through configuration. Limit state readers and use a role separate from Terraform for audit review.

## Audit and monitoring

After a future authorized deployment, verify CloudTrail delivery and digest files, Config recorder and delivery status, sampled VPC Flow Logs, CloudWatch alarm routing, and Security Hub CSPM standards status. Prove that the alarm fires with the [alarm test](ALARM-TEST.md). Configure incident routing to approved team systems. Test budget delivery and agree ownership of alerts. Budgets notify and do not cap spend.

Review drift with the authorized plan role. Use a regular review cadence for route changes, log retention, findings triage and budget variance. Check AWS Config coverage for the actual Security Hub standards and resource types. Review the [threat model](THREAT-MODEL.md).

## State and secrets

Keep one versioned state object per profile. Allow normal Terraform locking to resolve concurrency and use force-unlock only after confirming the owner run ended. For recovery, stop writers, preserve both copies, review the last known valid S3 object version, restore under two-person control and run a fresh plan. Treat plan artifacts and state backups as sensitive.

## Decommissioning

1. Open a decommission change, confirm account/profile, detach workload dependencies and verify retention and legal hold requirements. Export audit records and verify recoverability before deletion.
2. A separate break-glass principal reviews and explicitly authorizes a destroy plan with `bash scripts/destroy.sh PROFILE ACCOUNT_ID` or `pwsh -File scripts/destroy.ps1 -Profile PROFILE -AccountId ACCOUNT_ID`. A nonempty audit bucket will intentionally block its deletion. Stop log ingestion and address retained versions under an approved retention process before rerunning with a fresh plan.
3. Inspect outstanding AWS resources, log destinations and KMS scheduled deletion. KMS uses a 30-day pending window. Revoke unused GitHub environment access. Keep bootstrap state and the state bucket under the retention policy. The bootstrap bucket has Terraform deletion protection.
4. If a normal release requires replacing resources, use a reviewed break-glass plan in a controlled local session with exact target and explicit human approval. Review workload downtime, dependencies, recovery and data migration separately.
