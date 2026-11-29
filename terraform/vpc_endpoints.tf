# S3 Gateway Endpoint

resource "aws_vpc_endpoint" "s3" {
  vpc_id            = aws_vpc.main.id
  service_name      = "com.amazonaws.ap-northeast-3.s3"
  vpc_endpoint_type = "Gateway"

  route_table_ids = [
    aws_route_table.app.id
  ]

  tags = {
    Name = "shipyard-vpce-s3"
  }
}

# ECR API Endpoint

resource "aws_vpc_endpoint" "ecr_api" {
  vpc_id              = aws_vpc.main.id
  service_name        = "com.amazonaws.ap-northeast-3.ecr.api"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true

  subnet_ids = [
    aws_subnet.app_a.id
  ]

  security_group_ids = [
    aws_security_group.vpce.id
  ]

  tags = {
    Name = "shipyard-vpce-ecr-api"
  }
}

# ECR DKR Endpoint

resource "aws_vpc_endpoint" "ecr_dkr" {
  vpc_id              = aws_vpc.main.id
  service_name        = "com.amazonaws.ap-northeast-3.ecr.dkr"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true

  subnet_ids = [
    aws_subnet.app_a.id
  ]

  security_group_ids = [
    aws_security_group.vpce.id
  ]

  tags = {
    Name = "shipyard-vpce-ecr-dkr"
  }
}

# CloudWatch Logs Endpoint

resource "aws_vpc_endpoint" "logs" {
  vpc_id              = aws_vpc.main.id
  service_name        = "com.amazonaws.ap-northeast-3.logs"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true

  subnet_ids = [
    aws_subnet.app_a.id
  ]

  security_group_ids = [
    aws_security_group.vpce.id
  ]

  tags = {
    Name = "shipyard-vpce-logs"
  }
}

# Secrets Manager Endpoint

resource "aws_vpc_endpoint" "secretsmanager" {
  vpc_id              = aws_vpc.main.id
  service_name        = "com.amazonaws.ap-northeast-3.secretsmanager"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true

  subnet_ids = [
    aws_subnet.app_a.id
  ]

  security_group_ids = [
    aws_security_group.vpce.id
  ]

  tags = {
    Name = "shipyard-vpce-secretsmanager"
  }
}

