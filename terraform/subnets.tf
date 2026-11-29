data "aws_availability_zones" "available" {
  state = "available"

  filter {
    name   = "zone-type"
    values = ["availability-zone"]
  }
}

# AZ-A：App
resource "aws_subnet" "app_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.0.0/23"
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = false

  tags = {
    Name = "shipyard-app-a"
  }
}

# AZ-A：Connection
resource "aws_subnet" "connection_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.2.0/25"
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = false

  tags = {
    Name = "shipyard-connection-a"
  }
}

# AZ-A：DB
resource "aws_subnet" "db_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.2.128/26"
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = false

  tags = {
    Name = "shipyard-db-a"
  }
}

# AZ-B：App
resource "aws_subnet" "app_b" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.4.0/23"
  availability_zone       = data.aws_availability_zones.available.names[1]
  map_public_ip_on_launch = false

  tags = {
    Name = "shipyard-app-b"
  }
}

# AZ-B：Connection
resource "aws_subnet" "connection_b" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.6.0/25"
  availability_zone       = data.aws_availability_zones.available.names[1]
  map_public_ip_on_launch = false

  tags = {
    Name = "shipyard-connection-b"
  }
}

# AZ-B：DB
resource "aws_subnet" "db_b" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.6.128/26"
  availability_zone       = data.aws_availability_zones.available.names[1]
  map_public_ip_on_launch = false

  tags = {
    Name = "shipyard-db-b"
  }
}
