# VPN Security Group
resource "aws_security_group" "vpn" {
  name        = "shipyard-sg-vpn"
  description = "Security group for Client VPN"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "shipyard-sg-vpn"
  }
}

# ALB Security Group
resource "aws_security_group" "alb" {
  name        = "shipyard-sg-alb"
  description = "Security group for internal ALB"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "shipyard-sg-alb"
  }
}

# ECS Security Group
resource "aws_security_group" "ecs" {
  name        = "shipyard-sg-ecs"
  description = "Security group for ECS Fargate"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "shipyard-sg-ecs"
  }
}

# Database Security Group
resource "aws_security_group" "db" {
  name        = "shipyard-sg-db"
  description = "Security group for RDS PostgreSQL"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "shipyard-sg-db"
  }
}

# VPC Endpoint Security Group
resource "aws_security_group" "vpce" {
  name        = "shipyard-sg-vpce"
  description = "Security group for VPC Endpoints"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "shipyard-sg-vpce"
  }
}

# VPN -> ALB

resource "aws_vpc_security_group_egress_rule" "vpn_to_alb" {
  security_group_id            = aws_security_group.vpn.id
  referenced_security_group_id = aws_security_group.alb.id
  ip_protocol                  = "tcp"
  from_port                    = 443
  to_port                      = 443
}

resource "aws_vpc_security_group_ingress_rule" "alb_from_vpn" {
  security_group_id            = aws_security_group.alb.id
  referenced_security_group_id = aws_security_group.vpn.id
  ip_protocol                  = "tcp"
  from_port                    = 443
  to_port                      = 443
}

# ALB -> ECS

resource "aws_vpc_security_group_egress_rule" "alb_to_ecs" {
  security_group_id            = aws_security_group.alb.id
  referenced_security_group_id = aws_security_group.ecs.id
  ip_protocol                  = "tcp"
  from_port                    = 8080
  to_port                      = 8080
}

resource "aws_vpc_security_group_ingress_rule" "ecs_from_alb" {
  security_group_id            = aws_security_group.ecs.id
  referenced_security_group_id = aws_security_group.alb.id
  ip_protocol                  = "tcp"
  from_port                    = 8080
  to_port                      = 8080
}

# ECS -> DB

resource "aws_vpc_security_group_egress_rule" "ecs_to_db" {
  security_group_id            = aws_security_group.ecs.id
  referenced_security_group_id = aws_security_group.db.id
  ip_protocol                  = "tcp"
  from_port                    = 5432
  to_port                      = 5432
}

resource "aws_vpc_security_group_ingress_rule" "db_from_ecs" {
  security_group_id            = aws_security_group.db.id
  referenced_security_group_id = aws_security_group.ecs.id
  ip_protocol                  = "tcp"
  from_port                    = 5432
  to_port                      = 5432
}

# ECS -> VPC Endpoint

resource "aws_vpc_security_group_egress_rule" "ecs_to_vpce" {
  security_group_id            = aws_security_group.ecs.id
  referenced_security_group_id = aws_security_group.vpce.id
  ip_protocol                  = "tcp"
  from_port                    = 443
  to_port                      = 443
}

resource "aws_vpc_security_group_ingress_rule" "vpce_from_ecs" {
  security_group_id            = aws_security_group.vpce.id
  referenced_security_group_id = aws_security_group.ecs.id
  ip_protocol                  = "tcp"
  from_port                    = 443
  to_port                      = 443
}

# S3 Prefix List

data "aws_prefix_list" "s3" {
  name = "com.amazonaws.ap-northeast-3.s3"
}

# ECS -> S3

resource "aws_vpc_security_group_egress_rule" "ecs_to_s3" {
  security_group_id = aws_security_group.ecs.id
  prefix_list_id    = data.aws_prefix_list.s3.id
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
}
