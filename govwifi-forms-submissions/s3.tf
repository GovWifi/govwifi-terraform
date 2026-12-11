resource "aws_s3_bucket" "forms_submissions" {
  bucket = "govwifi-${var.env_name}-forms-submissions"

  tags = {
    Name   = "${title(var.env_name)} GOV.UK Forms submissions"
    Region = title(var.aws_region_name)
  }
}

resource "aws_s3_bucket_public_access_block" "forms_submissions" {
  bucket = aws_s3_bucket.forms_submissions.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_ownership_controls" "forms_submissions" {
  bucket = aws_s3_bucket.forms_submissions.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

resource "aws_s3_bucket_versioning" "forms_submissions" {
  bucket = aws_s3_bucket.forms_submissions.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "forms_submissions" {
  bucket = aws_s3_bucket.forms_submissions.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "forms_submissions" {
  depends_on = [aws_s3_bucket_versioning.forms_submissions]

  bucket = aws_s3_bucket.forms_submissions.id

  rule {
    id     = "abort-incomplete-multipart-uploads"
    status = "Enabled"

    filter {}

    abort_incomplete_multipart_upload {
      days_after_initiation = 7
    }
  }
}

data "aws_iam_policy_document" "forms_submissions_bucket_policy" {
  statement {
    sid    = "DenyInsecureConnections"
    effect = "Deny"

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    actions = ["s3:*"]

    resources = [
      aws_s3_bucket.forms_submissions.arn,
      "${aws_s3_bucket.forms_submissions.arn}/*",
    ]

    condition {
      test     = "Bool"
      variable = "aws:SecureTransport"
      values   = ["false"]
    }
  }

  statement {
    sid    = "AllowGOVUKFormsAccess"
    effect = "Allow"

    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::${var.govuk_forms_account_id}:root"]
    }

    actions = ["s3:PutObject"]

    resources = [
      "${aws_s3_bucket.forms_submissions.arn}/*",
    ]

    condition {
      test     = "ArnLike"
      variable = "aws:PrincipalArn"
      values   = [var.govuk_forms_role_arn]
    }
  }
}

resource "aws_s3_bucket_policy" "forms_submissions" {
  depends_on = [aws_s3_bucket_public_access_block.forms_submissions]

  bucket = aws_s3_bucket.forms_submissions.id
  policy = data.aws_iam_policy_document.forms_submissions_bucket_policy.json
}
