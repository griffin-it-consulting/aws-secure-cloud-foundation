# AWS Secure Cloud Foundation — commercial brief

[Español](COMMERCIAL-BRIEF.es.md) · [Technical documentation](README.md) · [Compare solutions](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/SOLUTIONS.md)

## Business decision

**Standardize one AWS account and Region before application teams add workloads.**

Platform leads and cloud consultants who need a reviewable network, identity and audit baseline.

## Proposed pilot

Select one account, one Region and one profile. Map existing security services before deciding which controls this stack should own.

The buyer supplies the target account and Region, existing network/security ownership, audit requirements and a monthly operating-cost ceiling. Agree scope and deliverables before changing the buyer's environment.

| Pilot deliverable | Content to agree |
| --- | --- |
| Environment configuration | Profile inputs, CIDRs, zones, state keys and explicit cost selections |
| Ownership map | Resources created by the foundation versus services retained by the buyer |
| Acceptance record | Local validation, findings disposition and an authorized deployment/recovery plan |

## Available evidence and remaining acceptance

Implemented bootstrap/environment Terraform, reusable modules, three profiles and operating runbooks. The historical suite passed five Terraform mock cases. All eight current plan guard tests passed on Windows. Checkov recorded 14 unresolved findings. Live AWS deployment remains untested. [Review the technical record](README.md#security-and-assurance).

**Proposed criteria for the buyer's environment:** The selected profile validates; ownership conflicts are resolved; recorded findings are remediated or explicitly accepted by the buyer; authorized deployment confirms network, log delivery and state recovery behavior.

## Scope boundaries

One commercial AWS account and Region per state. Multi-account landing-zone orchestration, application hosting and workload-specific policies require separate implementation.

The buyer controls accounts, data, credentials and authorizations. Agree operational ownership, AWS and third-party costs, recovery and defect handling. The repository's existing license governs current rights; professional services, hosting and support require separate terms. This brief sets no price or SLA and guarantees no savings or compliance outcome.

## Scope a review

[Contact Griffin](mailto:emanuelgm1998@gmail.com) with the workload type, operating constraints and desired acceptance evidence. Do not include private infrastructure data.
