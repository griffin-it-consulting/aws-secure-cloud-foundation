# Troubleshooting

| Symptom | Checks |
| --- | --- |
| Provider initialization fails | Check Registry access, provider binary availability for your platform, exact lockfile and filesystem capacity. Keep the lockfile under version control. |
| State 403 or timeout | Verify state bucket and prefix, AWS identity, region, lock permissions, S3 policy and TLS. Do not disable locking. |
| AWS/GitHub OIDC denied | Compare the exact trust subject with `gh api repos/OWNER/REPO/actions/oidc/customization/sub`. Newer repositories include permanent IDs: set that value as `subject_prefix` in the `github` input. Confirm issuer, audience, GitHub ref restrictions and account variables. |
| GitHub job stays pending | Check configured environment reviewers, approval and artifact expiry. Dispatch a new run if the plan expired. |
| Plan mismatch or deletion blocked | Compare profile variable and state key. Review replacement causes with the operator. Use the break-glass path for approved destructive plans. |
| Audit delivery fails | Check trailing prefixes, source ARN and account conditions, caller service role, resource ordering, and KMS policy. Review service delivery status before changing policies. |
| CSPM controls show insufficient data | Verify Config recorder and relevant resource types, existing organization policy, enrollment and evaluation latency. |
| Private app cannot reach a service | Verify NAT choice or a supported endpoint and add workload-specific egress rules. Data subnets deliberately have no default Internet path. |
