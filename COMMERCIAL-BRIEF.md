# AWS Secure Cloud Foundation — proposed pilot

[Español](COMMERCIAL-BRIEF.es.md) · [See the demonstration](README.md) · [Compare the AWS demonstrations](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/SOLUTIONS.md)

For teams that will run applications in an AWS account and want to organize the network, permissions and logs first.

## What the pilot helps you decide

**What foundation does this account need before the first application?**

1. We choose one account, one Region and a starting level.
2. We review which security services already exist, to avoid duplicates.
3. We define the network, permissions, logs and monthly cost.
4. We decide which findings to fix and which to accept.

## What you receive

| Deliverable | It is complete when |
| --- | --- |
| Proposed configuration | It includes network, permissions, logs and estimated monthly cost |
| Map of owners | Every resource has an owner, including the ones that already existed |
| List of open items | Each finding is fixed or has a written decision |

These are proposed deliverables. Final scope, price and dates are agreed in writing before work starts.

## What I need from you

- The Region and the type of application you will run.
- The logs your audit requires.
- A monthly spending limit.

Do not send passwords, access keys or customer data. You keep control of your accounts and authorize every change.

## What is tested and what is not

In GitHub Actions, eight plan guard tests and five Terraform mock tests pass. The Professional profile was deployed once in the author's AWS account, tested and deleted the same day. Checkov keeps [14 documented findings](docs/SCAN-FINDINGS.md). [Validation record](VALIDATION.md)

## What is not included

Organizing several accounts, hosting applications and the policies specific to each one. Deployment to your account is agreed separately.

The pilot does not guarantee savings or compliance with a standard, and it does not include ongoing support or a service-level agreement (SLA). Charges from AWS and other providers belong to the account owner. Commercial use of the code requires a separate agreement.

## Next step

[Contact Emanuel González Michea](mailto:emanuelgm1998@gmail.com) and include which application you will run, what audit you need and your monthly budget.
