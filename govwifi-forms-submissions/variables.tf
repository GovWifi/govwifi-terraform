variable "env_name" {
  type        = string
  description = "Environment name (e.g. development, staging, production)"
}

variable "aws_region_name" {
  type        = string
  description = "Human-readable AWS region name (e.g. London)"
}

variable "govuk_forms_account_id" {
  type        = string
  description = "AWS account ID for the GOV.UK Forms service"
  default     = "443944947292"
}

variable "govuk_forms_role_arn" {
  type        = string
  description = "IAM role ARN used by GOV.UK Forms to write form submissions to S3"
  default     = "arn:aws:iam::443944947292:role/govuk-forms-submissions-to-s3-production"
}
