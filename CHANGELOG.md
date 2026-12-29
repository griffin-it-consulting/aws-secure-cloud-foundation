# Changelog

## Unreleased

- Corrected three Checkov findings: old state versions expire, and both buckets send events to EventBridge. CI now fails on any finding outside the documented 11.
- GitHub roles accept the immutable OIDC subject. The previous trust policy would have rejected tokens from this repository.
- Prepared a temporary traffic generator and a watcher to prove that the alarm fires. It has not run in AWS.

## 1.0.0

- Added the shared regional foundation, three profile samples and separate S3/OIDC bootstrap.
- Added operator scripts, mock tests, static checks and a manually approved saved-plan workflow.
- Added architecture, operations, cost, security and commercial documentation.
