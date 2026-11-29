# Application Database Secret

resource "aws_secretsmanager_secret" "app_db" {
  name                    = "shipyard-dev/app/db"
  kms_key_id              = aws_kms_key.app.arn
  recovery_window_in_days = 7

  tags = {
    Name = "shipyard-dev-app-db-secret"
  }
}