# CloudTrail

resource "aws_cloudtrail" "main" {
  name           = "shipyard-dev-trail"
  s3_bucket_name = aws_s3_bucket.cloudtrail.id

  enable_logging                = true
  is_multi_region_trail         = true
  include_global_service_events = true
  enable_log_file_validation    = true

  kms_key_id = aws_kms_key.logs.arn

  event_selector {
    read_write_type           = "All"
    include_management_events = true
  }

  depends_on = [
    aws_s3_bucket_policy.cloudtrail,
    aws_s3_bucket_server_side_encryption_configuration.cloudtrail
  ]

  tags = {
    Name = "shipyard-dev-trail"
  }
}

