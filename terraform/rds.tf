# RDS DB Subnet Group

resource "aws_db_subnet_group" "main" {
  name = "shipyard-db-subnet-group"

  subnet_ids = [
    aws_subnet.db_a.id,
    aws_subnet.db_b.id
  ]

  tags = {
    Name = "shipyard-db-subnet-group"
  }
}

# RDS PostgreSQL

resource "aws_db_instance" "main" {
  identifier           = "shipyard-dev-db"
  engine               = "postgres"
  engine_version       = "16"
  instance_class       = "db.t4g.micro"
  parameter_group_name = aws_db_parameter_group.main.name

  allocated_storage     = 20
  max_allocated_storage = 100
  storage_type          = "gp3"

  db_name  = "shipyard"
  username = "dbadmin"
  port     = 5432

  manage_master_user_password   = true
  master_user_secret_kms_key_id = aws_kms_key.app.arn

  db_subnet_group_name = aws_db_subnet_group.main.name

  vpc_security_group_ids = [
    aws_security_group.db.id
  ]

  multi_az            = false
  publicly_accessible = false

  storage_encrypted = true
  kms_key_id        = aws_kms_key.data.arn

  backup_retention_period = 1
  deletion_protection     = false
  skip_final_snapshot     = true

  tags = {
    Name = "shipyard-dev-db"
  }
}

# RDS Parameter Group

resource "aws_db_parameter_group" "main" {
  name   = "shipyard-dev-db-params"
  family = "postgres16"

  parameter {
    name  = "rds.force_ssl"
    value = "1"
  }

  tags = {
    Name = "shipyard-dev-db-params"
  }
}