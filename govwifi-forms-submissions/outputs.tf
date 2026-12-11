output "bucket_name" {
  description = "Name of the S3 bucket for GOV.UK Forms submissions"
  value       = aws_s3_bucket.forms_submissions.bucket
}

output "bucket_arn" {
  description = "ARN of the S3 bucket for GOV.UK Forms submissions"
  value       = aws_s3_bucket.forms_submissions.arn
}

output "bucket_region" {
  description = "AWS region where the GOV.UK Forms submissions bucket is created"
  value       = aws_s3_bucket.forms_submissions.region
}
