# Security policy

Version 1.0.0 has open security findings and was deployed to AWS only once, for a [short test](VALIDATION.md#aws-test--2026-12-26). For a suspected vulnerability, contact the repository owner privately or use GitHub private vulnerability reporting after the owner enables it. Include affected version and profile, impact and a minimal redacted reproduction.

Treat state, saved plans and audit data as restricted. Use IAM Identity Center or OIDC sessions for AWS access and review scoped role policies periodically. See the [threat model](docs/THREAT-MODEL.md) and [validation report](VALIDATION.md) for open findings.
