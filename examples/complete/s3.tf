# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  buckets = {
    jalgraves-s3-module-test-bucket = {
      bucket_namespace = "global"
      bucket_prefix    = "test-"
      object_ownership = "BucketOwnerEnforced"
      versioning = {
        enabled = true
        status  = "Enabled"
      }
      policy = {
        statements = [
          {
            sid     = "AllowCloudFrontServicePrincipal"
            effect  = "Allow"
            actions = ["s3:GetObject"]
            principals = [{
              type = "Service"
              identifiers = [
                "cloudfront.amazonaws.com"
              ]
            }]
            resources = ["arn:aws:s3:::jalgraves-use1-static-site-qufitpog/*"]
            conditions = [
              {
                test     = "StringEquals"
                variable = "AWS:SourceArn"
                values   = ["arn:aws:cloudfront::1234567912:distribution/EXCBLQG4814NF"]
              }
            ]
          }
        ]
      }
      lifecycle_configuration = {
        enabled                                = true
        transition_default_minimum_object_size = "all_storage_classes_128K"
        rules = [
          {
            id     = "test-rule"
            status = "Enabled"
            filter = [{
              and = { prefix = "*/" }
            }]
            abort_incomplete_multipart_upload = [{ days_after_initiation = 1 }]
            expiration                        = [{ days = 365 }]
            noncurrent_version_expiration     = [{ noncurrent_days = 120 }]
            noncurrent_version_transition = [{
              noncurrent_days = 30
              storage_class   = "STANDARD_IA"
            }]
            transitions = [{
              days          = 90
              storage_class = "GLACIER"
            }]
          }
        ]
      }
    }
  }

}

module "s3_bucket" {
  source = "../.."
  for_each = {
    for bucket_name, bucket in local.buckets : bucket_name => bucket
  }

  bucket_name             = each.value.bucket_prefix != null ? null : each.key
  bucket_namespace        = each.value.bucket_namespace
  bucket_prefix           = try(each.value.bucket_prefix, null)
  bucket_policy           = each.value.policy
  cors_rules              = try(each.value.cors_rules, [])
  object_ownership        = each.value.object_ownership
  versioning              = each.value.versioning
  lifecycle_configuration = each.value.lifecycle_configuration
}

output "buckets" {
  value = {
    for bucket_name, bucket in local.buckets : bucket_name => module.s3_bucket[bucket_name].bucket
  }
}
