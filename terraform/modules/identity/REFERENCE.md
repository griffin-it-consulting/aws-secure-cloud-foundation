<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.10.0, < 2.0.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | ~> 6.28.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_aws"></a> [aws](#provider\_aws) | ~> 6.28.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [aws_iam_role.ci](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role) | resource |
| [aws_iam_role_policy.state](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy) | resource |
| [aws_iam_role_policy_attachment.workload](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_deploy_environment"></a> [deploy\_environment](#input\_deploy\_environment) | n/a | `string` | n/a | yes |
| <a name="input_deploy_policy_arn"></a> [deploy\_policy\_arn](#input\_deploy\_policy\_arn) | n/a | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | n/a | `string` | n/a | yes |
| <a name="input_oidc_provider_arn"></a> [oidc\_provider\_arn](#input\_oidc\_provider\_arn) | n/a | `string` | n/a | yes |
| <a name="input_plan_environment"></a> [plan\_environment](#input\_plan\_environment) | n/a | `string` | n/a | yes |
| <a name="input_plan_policy_arn"></a> [plan\_policy\_arn](#input\_plan\_policy\_arn) | n/a | `string` | n/a | yes |
| <a name="input_repository"></a> [repository](#input\_repository) | n/a | `string` | n/a | yes |
| <a name="input_state_bucket_arn"></a> [state\_bucket\_arn](#input\_state\_bucket\_arn) | n/a | `string` | n/a | yes |
| <a name="input_state_key"></a> [state\_key](#input\_state\_key) | n/a | `string` | n/a | yes |
| <a name="input_state_kms_key_arn"></a> [state\_kms\_key\_arn](#input\_state\_kms\_key\_arn) | n/a | `string` | n/a | yes |
| <a name="input_state_region"></a> [state\_region](#input\_state\_region) | n/a | `string` | n/a | yes |
| <a name="input_subject_prefix"></a> [subject\_prefix](#input\_subject\_prefix) | OIDC subject prefix reported by GitHub. Empty uses repo:owner/name. | `string` | `""` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_deploy_role_arn"></a> [deploy\_role\_arn](#output\_deploy\_role\_arn) | n/a |
| <a name="output_plan_role_arn"></a> [plan\_role\_arn](#output\_plan\_role\_arn) | n/a |
<!-- END_TF_DOCS -->