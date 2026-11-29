# Data KMS Key

resource "aws_kms_key" "data" {
  description             = "KMS key for RDS and S3 data"
  enable_key_rotation     = true
  deletion_window_in_days = 7

  tags = {
    Name = "shipyard-kms-data"
  }
}

# Application KMS Key

resource "aws_kms_key" "app" {
  description             = "KMS key for ECR and Secrets Manager"
  enable_key_rotation     = true
  deletion_window_in_days = 7

  tags = {
    Name = "shipyard-kms-app"
  }
}

# Logs KMS Key

resource "aws_kms_key" "logs" {
  description             = "KMS key for logs"
  enable_key_rotation     = true
  deletion_window_in_days = 7

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "EnableIAMPermissions"
        Effect = "Allow"

        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
        }

        Action   = "kms:*"
        Resource = "*"
      },
      {
        Sid    = "AllowCloudWatchLogs"
        Effect = "Allow"

        Principal = {
          Service = "logs.ap-northeast-3.amazonaws.com"
        }

        Action = [
          "kms:Encrypt",
          "kms:Decrypt",
          "kms:ReEncrypt*",
          "kms:GenerateDataKey*",
          "kms:Describe*"
        ]

        Resource = "*"

        Condition = {
          ArnEquals = {
            "kms:EncryptionContext:aws:logs:arn" = [
              "arn:aws:logs:ap-northeast-3:${data.aws_caller_identity.current.account_id}:log-group:/ecs/shipyard-dev-app",
              "arn:aws:logs:ap-northeast-3:${data.aws_caller_identity.current.account_id}:log-group:/vpn/shipyard-dev"
            ]
          }
        }
      },
      {
        Sid    = "AllowCloudTrailEncryption"
        Effect = "Allow"

        Principal = {
          Service = "cloudtrail.amazonaws.com"
        }

        Action   = "kms:GenerateDataKey*"
        Resource = "*"

        Condition = {
          StringEquals = {
            "aws:SourceArn" = "arn:aws:cloudtrail:ap-northeast-3:${data.aws_caller_identity.current.account_id}:trail/shipyard-dev-trail"
          }

          StringLike = {
            "kms:EncryptionContext:aws:cloudtrail:arn" = "arn:aws:cloudtrail:*:${data.aws_caller_identity.current.account_id}:trail/*"
          }
        }
      },
      {
        Sid    = "AllowCloudTrailDescribeKey"
        Effect = "Allow"

        Principal = {
          Service = "cloudtrail.amazonaws.com"
        }

        Action   = "kms:DescribeKey"
        Resource = "*"

        Condition = {
          StringEquals = {
            "aws:SourceArn" = "arn:aws:cloudtrail:ap-northeast-3:${data.aws_caller_identity.current.account_id}:trail/shipyard-dev-trail"
          }
        }
      }
    ]
  })

  tags = {
    Name = "shipyard-kms-logs"
  }
}


# Data KMS Alias

resource "aws_kms_alias" "data" {
  name          = "alias/shipyard-data"
  target_key_id = aws_kms_key.data.key_id
}

# Application KMS Alias

resource "aws_kms_alias" "app" {
  name          = "alias/shipyard-app"
  target_key_id = aws_kms_key.app.key_id
}

# Logs KMS Alias

resource "aws_kms_alias" "logs" {
  name          = "alias/shipyard-logs"
  target_key_id = aws_kms_key.logs.key_id
}

