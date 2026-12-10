output "aws_account_id" {
  description = "AWS account ID for the development environment"
  value       = local.aws_account_id
}

output "forms_submissions_bucket_name" {
  description = "S3 bucket name for GOV.UK Forms submissions"
  value       = module.london_forms_submissions.bucket_name
}

output "forms_submissions_bucket_region" {
  description = "AWS region of the S3 bucket for GOV.UK Forms submissions"
  value       = module.london_forms_submissions.bucket_region
}
