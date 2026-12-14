# terraform-aws-s3-bucket

An AWS Terraform module for creating S3 general purpose buckets.

<!-- BEGIN_TF_DOCS -->
## Requirements

No requirements.

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | n/a |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [aws_s3_bucket.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket) | resource |
| [aws_s3_bucket_abac.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_abac) | resource |
| [aws_s3_bucket_accelerate_configuration.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_accelerate_configuration) | resource |
| [aws_s3_bucket_cors_configuration.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_cors_configuration) | resource |
| [aws_s3_bucket_lifecycle_configuration.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_lifecycle_configuration) | resource |
| [aws_s3_bucket_logging.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_logging) | resource |
| [aws_s3_bucket_ownership_controls.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_ownership_controls) | resource |
| [aws_s3_bucket_policy.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_policy) | resource |
| [aws_s3_bucket_public_access_block.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_public_access_block) | resource |
| [aws_s3_bucket_server_side_encryption_configuration.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_server_side_encryption_configuration) | resource |
| [aws_s3_bucket_versioning.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_versioning) | resource |
| [aws_caller_identity.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/caller_identity) | data source |
| [aws_iam_policy_document.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |
| [aws_region.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/region) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_abac"></a> [abac](#input\_abac) | Attribute-based access control (ABAC) is an authorization strategy that defines permissions based on attributes.<br>    ABAC is a flexible, scalable approach to access control that can help you manage permissions in dynamic environments.<br>    https://docs.aws.amazon.com/IAM/latest/UserGuide/access_iam-attributes.html | <pre>object({<br>    enabled = bool<br>    status  = string<br>  })</pre> | <pre>{<br>  "enabled": true,<br>  "status": "Enabled"<br>}</pre> | no |
| <a name="input_bucket_accelerate_configuration"></a> [bucket\_accelerate\_configuration](#input\_bucket\_accelerate\_configuration) | n/a | <pre>object({<br>    enabled = bool<br>    status  = string<br>  })</pre> | <pre>{<br>  "enabled": false,<br>  "status": "Suspended"<br>}</pre> | no |
| <a name="input_bucket_analytics"></a> [bucket\_analytics](#input\_bucket\_analytics) | https://docs.aws.amazon.com/AmazonS3/latest/userguide/analytics-storage-class.html | `bool` | `false` | no |
| <a name="input_bucket_name"></a> [bucket\_name](#input\_bucket\_name) | The name of the S3 bucket. | `string` | `null` | no |
| <a name="input_bucket_namespace"></a> [bucket\_namespace](#input\_bucket\_namespace) | The namespace to use for the S3 bucket name. | `string` | `"global"` | no |
| <a name="input_bucket_policy"></a> [bucket\_policy](#input\_bucket\_policy) | A valid bucket policy JSON document | `map(any)` | `{}` | no |
| <a name="input_bucket_prefix"></a> [bucket\_prefix](#input\_bucket\_prefix) | The prefix to use for the S3 bucket name. | `string` | `null` | no |
| <a name="input_cors_rules"></a> [cors\_rules](#input\_cors\_rules) | Rules in an S3 CORS configuration to tell S3 to allow cross-origin requests | `list(any)` | `[]` | no |
| <a name="input_force_destroy"></a> [force\_destroy](#input\_force\_destroy) | n/a | `bool` | `false` | no |
| <a name="input_kms_key_arn"></a> [kms\_key\_arn](#input\_kms\_key\_arn) | The ARN of the KMS key to use for server-side encryption of the S3 bucket. | `string` | `null` | no |
| <a name="input_lifecycle_configuration"></a> [lifecycle\_configuration](#input\_lifecycle\_configuration) | Rules in an S3 Lifecycle configuration to tell S3 to transition objects to another Amazon S3 storage class:<br>    https://docs.aws.amazon.com/AmazonS3/latest/userguide/lifecycle-transition-general-considerations.html<br>    https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage-class-intro.html | <pre>object({<br>    enabled                                = bool<br>    rules                                  = list(any)<br>    transition_default_minimum_object_size = string<br>  })</pre> | <pre>{<br>  "enabled": false,<br>  "rules": [<br>    {<br>      "abort_incomplete_multipart_upload": [],<br>      "expiration": [],<br>      "filter": [],<br>      "id": null,<br>      "noncurrent_version_expiration": [],<br>      "noncurrent_version_transition": [],<br>      "status": "Enabled",<br>      "transitions": []<br>    }<br>  ],<br>  "transition_default_minimum_object_size": "all_storage_classes_128K"<br>}</pre> | no |
| <a name="input_logging"></a> [logging](#input\_logging) | Configuration block for logging | <pre>object({<br>    enabled       = bool<br>    bucket_name   = string<br>    target_prefix = string<br>    target_object_key_format = list(object({<br>      partition_date_source = string<br>    }))<br>  })</pre> | <pre>{<br>  "bucket_name": null,<br>  "enabled": false,<br>  "target_object_key_format": [],<br>  "target_prefix": null<br>}</pre> | no |
| <a name="input_name_prefix"></a> [name\_prefix](#input\_name\_prefix) | The prefix for the S3 bucket name. Conflicts with the bucket\_name variable.<br>    Must be lowercase and less than or equal to 37 characters in length | `string` | `null` | no |
| <a name="input_object_lock_enabled"></a> [object\_lock\_enabled](#input\_object\_lock\_enabled) | Whether or not to enable object lock for the bucket. Defaults to false. This argument is not supported in all regions or partitions | `bool` | `false` | no |
| <a name="input_object_ownership"></a> [object\_ownership](#input\_object\_ownership) | n/a | `string` | `"BucketOwnerPreferred"` | no |
| <a name="input_public_access_block"></a> [public\_access\_block](#input\_public\_access\_block) | Configuration block to restrict public access | <pre>object({<br>    block_public_acls       = bool<br>    block_public_policy     = bool<br>    ignore_public_acls      = bool<br>    restrict_public_buckets = bool<br>  })</pre> | <pre>{<br>  "block_public_acls": true,<br>  "block_public_policy": true,<br>  "ignore_public_acls": true,<br>  "restrict_public_buckets": true<br>}</pre> | no |
| <a name="input_region"></a> [region](#input\_region) | The AWS region for the S3 bucket. | `string` | `null` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | A map of tags to assign to the bucket. | `map(string)` | `{}` | no |
| <a name="input_transfer_acceleration_status"></a> [transfer\_acceleration\_status](#input\_transfer\_acceleration\_status) | n/a | `string` | `"Suspended"` | no |
| <a name="input_versioning"></a> [versioning](#input\_versioning) | Versioning is a means of keeping multiple variants of an object in the same bucket.<br>    You can use versioning to preserve, retrieve, and restore every version of every<br>    object stored in your Amazon S3 bucket. With versioning, you can easily recover<br>    from both unintended user actions and application failures<br>    https://docs.aws.amazon.com/AmazonS3/latest/userguide/Versioning.html | <pre>object({<br>    enabled = bool<br>    status  = string<br>  })</pre> | <pre>{<br>  "enabled": true,<br>  "status": "Enabled"<br>}</pre> | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_bucket"></a> [bucket](#output\_bucket) | n/a |
<!-- END_TF_DOCS -->
